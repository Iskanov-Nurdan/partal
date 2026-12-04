import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Пара токенов авторизации.
class TokenPair {
  const TokenPair({required this.accessToken, required this.refreshToken});

  /// Разбор ответа эндпоинта refresh. Поддерживает camelCase и snake_case,
  /// т.к. формат AVN заранее неизвестен.
  factory TokenPair.fromJson(Map<String, dynamic> json) => TokenPair(
    accessToken: (json['accessToken'] ?? json['access_token']) as String,
    refreshToken: (json['refreshToken'] ?? json['refresh_token']) as String,
  );

  final String accessToken;
  final String refreshToken;
}

/// Хранение токенов в защищённом хранилище (Keychain / Keystore).
/// Access-токен дополнительно кэшируется в памяти, чтобы не читать
/// хранилище на каждый запрос.
class TokenStorage {
  TokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _accessKey = 'auth.access_token';
  static const _refreshKey = 'auth.refresh_token';

  String? _accessCache;
  bool _loaded = false;

  Future<String?> readAccessToken() async {
    if (!_loaded) {
      _accessCache = await _storage.read(key: _accessKey);
      _loaded = true;
    }
    return _accessCache;
  }

  Future<String?> readRefreshToken() => _storage.read(key: _refreshKey);

  Future<bool> hasSession() async => (await readAccessToken()) != null;

  Future<void> save(TokenPair pair) async {
    _accessCache = pair.accessToken;
    _loaded = true;
    await _storage.write(key: _accessKey, value: pair.accessToken);
    await _storage.write(key: _refreshKey, value: pair.refreshToken);
  }

  Future<void> clear() async {
    _accessCache = null;
    _loaded = true;
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => TokenStorage(const FlutterSecureStorage()),
);
