import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../errors/app_failure.dart';

/// Результат загрузки данных с признаком «из кэша».
class DataResult<T> {
  const DataResult(
    this.data, {
    required this.updatedAt,
    this.fromCache = false,
  });

  final T data;

  /// Когда данные были получены с сервера.
  final DateTime updatedAt;

  /// true — сеть недоступна, показаны последние сохранённые данные.
  final bool fromCache;
}

/// Офлайн-кэш последних ответов сервера (Hive, JSON-строки).
///
/// Храним сырые DTO в JSON, а не доменные объекты — так не нужны
/// TypeAdapter'ы и кэш переживает изменения доменного слоя.
class LocalCache {
  LocalCache(this._box);

  static const boxName = 'avn_cache';

  final Box<String> _box;

  Future<void> write(String key, Object? json) => _box.put(
    key,
    jsonEncode({'savedAt': DateTime.now().toIso8601String(), 'data': json}),
  );

  ({Object? data, DateTime savedAt})? read(String key) {
    final raw = _box.get(key);
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return (
        data: map['data'],
        savedAt: DateTime.parse(map['savedAt'] as String),
      );
    } catch (_) {
      return null; // повреждённая запись — считаем, что кэша нет
    }
  }

  Future<void> clear() => _box.clear();

  /// [networkFirst] для данных, у которых DTO и есть модель экрана.
  Future<DataResult<T>> cached<T>({
    required String key,
    required Future<T> Function() fetch,
    required Object? Function(T data) toJson,
    required T Function(Object? json) fromJson,
  }) => networkFirst<T, T>(
    key: key,
    fetch: fetch,
    toJson: toJson,
    fromJson: fromJson,
    map: (d) => d,
  );

  /// Стратегия «сначала сеть»: при успехе обновляет кэш, при сетевой
  /// ошибке возвращает последние сохранённые данные. Любая ошибка
  /// пробрасывается наружу как [AppFailure].
  Future<DataResult<T>> networkFirst<D, T>({
    required String key,
    required Future<D> Function() fetch,
    required Object? Function(D dto) toJson,
    required D Function(Object? json) fromJson,
    required T Function(D dto) map,
  }) async {
    try {
      final dto = await fetch();
      await write(key, toJson(dto));
      return DataResult(map(dto), updatedAt: DateTime.now());
    } catch (e) {
      final failure = AppFailure.from(e);
      if (failure.canUseCache) {
        final entry = read(key);
        if (entry != null) {
          try {
            return DataResult(
              map(fromJson(entry.data)),
              updatedAt: entry.savedAt,
              fromCache: true,
            );
          } catch (_) {
            // формат кэша устарел — отдаём исходную ошибку
          }
        }
      }
      throw failure;
    }
  }
}

/// Box открывается в main() и подставляется через override.
final cacheBoxProvider = Provider<Box<String>>(
  (ref) =>
      throw UnimplementedError('cacheBoxProvider не переопределён в main()'),
);

final localCacheProvider = Provider<LocalCache>(
  (ref) => LocalCache(ref.watch(cacheBoxProvider)),
);
