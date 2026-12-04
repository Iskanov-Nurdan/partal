import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Шина событий сессии. Сетевой слой сообщает сюда об истечении сессии,
/// контроллер авторизации подписан и переводит приложение на экран входа.
/// Нужна, чтобы не было циклической зависимости dio ↔ auth.
class SessionEvents {
  final _expired = StreamController<void>.broadcast();

  Stream<void> get expired => _expired.stream;

  void emitExpired() => _expired.add(null);

  void dispose() => _expired.close();
}

final sessionEventsProvider = Provider<SessionEvents>((ref) {
  final events = SessionEvents();
  ref.onDispose(events.dispose);
  return events;
});
