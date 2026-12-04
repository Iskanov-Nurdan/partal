/// Конфигурация сборки. Значения задаются через `--dart-define`
/// или `--dart-define-from-file=config/dev.json`.
abstract final class AppConfig {
  /// Адрес прокси-сервера приложения (Django), который работает с порталом.
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.kg',
  );

  /// Работать на демо-данных без сервера. По умолчанию включено,
  /// пока прокси-сервер не развёрнут.
  static const useMock = bool.fromEnvironment('USE_MOCK', defaultValue: true);

  /// Логировать HTTP-запросы в консоль (только debug; личные данные
  /// в релизе не логируются).
  static const httpLogs = bool.fromEnvironment('HTTP_LOGS');

  static const connectTimeout = Duration(
    milliseconds: int.fromEnvironment(
      'CONNECT_TIMEOUT_MS',
      defaultValue: 15000,
    ),
  );
}
