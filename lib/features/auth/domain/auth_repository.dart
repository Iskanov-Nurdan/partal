import 'app_user.dart';

/// Контракт авторизации. Все методы бросают только AppFailure.
abstract interface class AuthRepository {
  /// Новая капча портала (captcha.ashx).
  Future<Captcha> getCaptcha();

  /// Вход: логин, пароль и код с картинки (authorize.ashx, user-auth).
  Future<AppUser> login({
    required String login,
    required String password,
    required String captchaId,
    required String captchaCode,
  });

  /// Восстановление сессии при запуске. null — сессии нет.
  Future<AppUser?> restoreSession();

  /// Смена пароля на портале.
  Future<void> changePassword(String oldPassword, String newPassword);

  /// Выход: user-logout, очистка токенов и кэша.
  Future<void> logout();
}
