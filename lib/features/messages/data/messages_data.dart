import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/network/mock_utils.dart';
import '../../../core/settings/settings_providers.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/json.dart';
import '../../auth/presentation/providers/auth_controller.dart';

part 'messages_data.freezed.dart';
part 'messages_data.g.dart';

/// Сообщение (messages.ashx). Формат портала уточняется на этапе 1 —
/// приложение пока только показывает входящие, без отправки.
@freezed
abstract class MessageDto with _$MessageDto {
  const factory MessageDto({
    required String id,
    required String fromFio,
    required String text,
    required DateTime sentAt,
    String? subject,

    /// Должность или группа отправителя.
    String? fromInfo,
    @Default(false) bool isRead,
  }) = _MessageDto;

  factory MessageDto.fromJson(Map<String, dynamic> json) =>
      _$MessageDtoFromJson(json);
}

@RestApi()
abstract class MessagesApi {
  factory MessagesApi(Dio dio, {String? baseUrl}) = _MessagesApi;

  @GET(ApiEndpoints.messages)
  Future<List<MessageDto>> messages();
}

class MockMessagesApi implements MessagesApi {
  MockMessagesApi({required this.forTeacher});

  final bool forTeacher;

  @override
  Future<List<MessageDto>> messages() async {
    await mockDelay();
    final now = DateTime.now();
    if (forTeacher) {
      return [
        MessageDto(
          id: 'm1',
          fromFio: 'Учебный отдел',
          subject: 'Сроки закрытия ведомостей',
          text: 'Уважаемые преподаватели! Электронные ведомости зимней сессии необходимо закрыть до 25 января 2027 года.',
          sentAt: now.subtract(const Duration(hours: 3)),
        ),
        MessageDto(
          id: 'm2',
          fromFio: 'Асанова Айпери Кубатовна',
          fromInfo: 'ПИ-1-23',
          subject: 'Отработка пропуска',
          text: 'Здравствуйте, Гулзат Асановна! Можно ли отработать пропущенную лабораторную работу №4 в четверг после 3-й пары?',
          sentAt: now.subtract(const Duration(days: 1, hours: 2)),
        ),
        MessageDto(
          id: 'm3',
          fromFio: 'Заведующий кафедрой',
          subject: 'Заседание кафедры',
          text: 'Заседание кафедры состоится в пятницу в 14:00, ауд. 301. Повестка: подготовка к сессии, утверждение тем курсовых работ.',
          sentAt: now.subtract(const Duration(days: 3)),
          isRead: true,
        ),
      ];
    }
    return [
      MessageDto(
        id: 'm1',
        fromFio: 'Кадырова Назира Сагынбековна',
        fromInfo: 'Веб-программирование',
        subject: 'Лабораторная работа №6',
        text: 'Добрый день! Защита лабораторной работы №6 переносится на среду, 3-я пара, ауд. 414. Подготовьте отчёт и исходный код.',
        sentAt: now.subtract(const Duration(hours: 2)),
      ),
      MessageDto(
        id: 'm2',
        fromFio: 'Мамытова Гулзат Асановна',
        fromInfo: 'Программная инженерия',
        subject: 'Темы курсовых работ',
        text: 'Список тем курсовых работ размещён в разделе «Эл. обучение». Выберите тему до 15 декабря и сообщите старосте.',
        sentAt: now.subtract(const Duration(days: 1, hours: 4)),
      ),
      MessageDto(
        id: 'm3',
        fromFio: 'Куратор группы',
        subject: 'Собрание группы',
        text: 'В пятницу после 2-й пары — собрание группы в ауд. 210. Явка обязательна.',
        sentAt: now.subtract(const Duration(days: 4)),
        isRead: true,
      ),
    ];
  }
}

final messagesApiProvider = Provider<MessagesApi>((ref) {
  if (AppConfig.useMock) {
    return MockMessagesApi(
      forTeacher: ref.watch(currentUserProvider)?.isTeacher ?? false,
    );
  }
  return MessagesApi(ref.watch(dioProvider));
});

final messagesProvider = FutureProvider<DataResult<List<MessageDto>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'messages',
        fetch: ref.watch(messagesApiProvider).messages,
        toJson: (l) => [for (final m in l) m.toJson()],
        fromJson: (j) => asJsonList(j, MessageDto.fromJson),
        map: (l) => [...l]..sort((a, b) => b.sentAt.compareTo(a.sentAt)),
      ),
);

/// Сообщения, открытые на этом устройстве. Пока у портала не уточнена
/// операция «прочитано», отметка хранится только локально.
class SeenMessages extends Notifier<Set<String>> {
  static const _key = 'messages.seen';

  @override
  Set<String> build() =>
      (ref.watch(sharedPreferencesProvider).getStringList(_key) ?? const [])
          .toSet();

  void markSeen(String id) {
    if (state.contains(id)) return;
    state = {...state, id};
    ref.read(sharedPreferencesProvider).setStringList(_key, state.toList());
  }
}

final seenMessagesProvider = NotifierProvider<SeenMessages, Set<String>>(
  SeenMessages.new,
);

/// Число непрочитанных — для значка на главной.
final unreadMessagesProvider = Provider<int>((ref) {
  final list = ref.watch(messagesProvider).value?.data ?? const [];
  final seen = ref.watch(seenMessagesProvider);
  return list.where((m) => !m.isRead && !seen.contains(m.id)).length;
});
