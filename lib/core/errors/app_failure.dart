import 'package:dio/dio.dart';

/// Ошибки приложения, в которые превращаются исключения сети и данных.
/// Презентационный слой показывает пользователю только их.
sealed class AppFailure implements Exception {
  const AppFailure();

  /// Приводит любое исключение к [AppFailure].
  factory AppFailure.from(Object error) => switch (error) {
    AppFailure() => error,
    DioException() => _fromDio(error),
    _ => UnknownFailure(error),
  };

  /// Можно ли в этой ситуации показать данные из офлайн-кэша.
  bool get canUseCache => switch (this) {
    NetworkFailure() => true,
    ServerFailure(:final statusCode) => statusCode >= 500,
    _ => false,
  };

  static AppFailure _fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode ?? 0;
        // Прокси помечает известные ошибки полем `code`
        final data = e.response?.data;
        final kind = data is Map ? data['code'] : null;
        switch (kind) {
          case 'invalid_captcha':
            return const InvalidCaptchaFailure();
          case 'invalid_credentials':
            return const InvalidCredentialsFailure();
          case 'invalid_old_password':
            return const InvalidOldPasswordFailure();
        }
        if (code == 401) return const UnauthorizedFailure();
        return ServerFailure(code, _extractMessage(e.response?.data));
      case DioExceptionType.unknown:
        // SocketException и подобные приходят как unknown
        final text = e.error?.toString() ?? '';
        if (text.contains('SocketException') ||
            text.contains('HandshakeException')) {
          return const NetworkFailure();
        }
        return UnknownFailure(e);
      case DioExceptionType.transformTimeout:
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
        return UnknownFailure(e);
    }
  }

  static String? _extractMessage(Object? data) {
    if (data is Map) {
      final msg =
          data['message'] ?? data['Msg'] ?? data['error'] ?? data['detail'];
      if (msg is String && msg.isNotEmpty) return msg;
    }
    return null;
  }
}

/// Нет сети или сервер недоступен.
final class NetworkFailure extends AppFailure {
  const NetworkFailure();
}

/// Сессия недействительна (401 после неудачного refresh).
final class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure();
}

/// Неверный логин или пароль.
final class InvalidCredentialsFailure extends AppFailure {
  const InvalidCredentialsFailure();
}

/// Неверный код с картинки.
final class InvalidCaptchaFailure extends AppFailure {
  const InvalidCaptchaFailure();
}

/// Неверный текущий пароль при смене пароля.
final class InvalidOldPasswordFailure extends AppFailure {
  const InvalidOldPasswordFailure();
}

/// Сервер ответил ошибкой.
final class ServerFailure extends AppFailure {
  const ServerFailure(this.statusCode, [this.message]);
  final int statusCode;
  final String? message;
}

/// Всё остальное (ошибка парсинга, баг и т.п.).
final class UnknownFailure extends AppFailure {
  const UnknownFailure([this.cause]);
  final Object? cause;

  @override
  String toString() => 'UnknownFailure($cause)';
}
