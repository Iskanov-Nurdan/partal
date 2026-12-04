import 'package:dio/dio.dart';

import '../storage/token_storage.dart';
import 'api_endpoints.dart';

typedef TokenRefresher = Future<TokenPair> Function(String refreshToken);

/// Интерсептор авторизации:
/// * добавляет `Authorization: Bearer <token>` ко всем закрытым запросам;
/// * на 401 один раз обновляет токен и повторяет запрос;
/// * если обновить не удалось — очищает токены и сообщает об истечении
///   сессии (роутер перекинет на экран входа).
///
/// [QueuedInterceptor] гарантирует, что при пачке одновременных 401
/// refresh выполнится один раз, а остальные запросы подхватят новый токен.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required TokenStorage storage,
    required TokenRefresher refresher,
    required Dio retryDio,
    required void Function() onSessionExpired,
  }) : _storage = storage,
       _refresher = refresher,
       _retryDio = retryDio,
       _onSessionExpired = onSessionExpired;

  final TokenStorage _storage;
  final TokenRefresher _refresher;

  /// Отдельный Dio без этого интерсептора — иначе повтор запроса,
  /// упавший с ошибкой, заблокирует очередь ошибок (deadlock).
  final Dio _retryDio;
  final void Function() _onSessionExpired;

  static const _retriedKey = 'auth_retried';

  bool _isPublic(RequestOptions o) => ApiEndpoints.publicPaths.contains(o.path);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isPublic(options)) {
      final token = await _storage.readAccessToken();
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        _isPublic(options) ||
        options.extra[_retriedKey] == true) {
      return handler.next(err);
    }

    final refreshToken = await _storage.readRefreshToken();
    if (refreshToken == null) {
      await _expire();
      return handler.next(err);
    }

    // 1. Получаем актуальный access-токен
    final String newAccess;
    try {
      final current = await _storage.readAccessToken();
      final sent = options.headers['Authorization'];
      if (current != null && sent != 'Bearer $current') {
        // Пока запрос ждал в очереди, токен уже обновил другой запрос
        newAccess = current;
      } else {
        final pair = await _refresher(refreshToken);
        await _storage.save(pair);
        newAccess = pair.accessToken;
      }
    } on DioException catch (e) {
      final offline =
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout;
      // Без сети не разлогиниваем — обновим токен, когда сеть появится
      if (!offline) await _expire();
      return handler.next(err);
    } catch (_) {
      await _expire();
      return handler.next(err);
    }

    // 2. Повторяем исходный запрос с новым токеном
    try {
      final response = await _retryDio.fetch<dynamic>(
        options.copyWith(
          headers: {...options.headers, 'Authorization': 'Bearer $newAccess'},
          extra: {...options.extra, _retriedKey: true},
        ),
      );
      handler.resolve(response);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) await _expire();
      handler.next(e);
    }
  }

  Future<void> _expire() async {
    await _storage.clear();
    _onSessionExpired();
  }
}
