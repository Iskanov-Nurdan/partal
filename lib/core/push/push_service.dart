import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Типы push-уведомлений: оценки, объявления, сообщения.
enum PushKind { grade, announcement, message, unknown }

/// Абстракция push-уведомлений.
///
/// Реальная реализация — через firebase_messaging (нужны
/// google-services.json / GoogleService-Info.plist, см. README):
/// получить FCM-токен → отправить на [ApiEndpoints.pushToken] после входа,
/// по тапу на уведомление открыть нужный экран через go_router.
abstract interface class PushService {
  Future<void> init();
  Future<String?> getToken();
}

/// Заглушка, пока Firebase не настроен — чтобы проект собирался без ключей.
class NoopPushService implements PushService {
  @override
  Future<void> init() async {}

  @override
  Future<String?> getToken() async => null;
}

final pushServiceProvider = Provider<PushService>((ref) => NoopPushService());
