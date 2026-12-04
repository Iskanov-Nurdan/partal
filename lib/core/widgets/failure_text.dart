import 'package:flutter/widgets.dart';

import '../errors/app_failure.dart';
import '../i18n/l10n.dart';

/// Локализованный текст для любой ошибки.
String failureText(BuildContext context, Object error) {
  final l10n = context.l10n;
  return switch (AppFailure.from(error)) {
    NetworkFailure() => l10n.errorNetwork,
    InvalidCredentialsFailure() => l10n.errorInvalidCredentials,
    InvalidCaptchaFailure() => l10n.errorInvalidCaptcha,
    InvalidOldPasswordFailure() => l10n.errorInvalidOldPassword,
    UnauthorizedFailure() => l10n.errorUnauthorized,
    // Текст ошибки портала (Msg) показываем как есть
    ServerFailure(:final message?) => message,
    ServerFailure(:final statusCode) when statusCode >= 502 && statusCode <= 504 =>
      l10n.errorPortal,
    ServerFailure(:final statusCode) => l10n.errorServer(statusCode),
    UnknownFailure() => l10n.errorUnknown,
  };
}
