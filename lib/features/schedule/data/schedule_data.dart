import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/network/mock_utils.dart';
import '../../../core/storage/local_cache.dart';
import '../../auth/domain/app_user.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../domain/schedule.dart';
import 'schedule_dto.dart';

part 'schedule_data.g.dart';

/// Расписание текущего пользователя: прокси сам подставляет текущий
/// semesterId и groupId (студент) или employeeId (преподаватель).
@RestApi()
abstract class ScheduleApi {
  factory ScheduleApi(Dio dio, {String? baseUrl}) = _ScheduleApi;

  @GET(ApiEndpoints.schedule)
  Future<ScheduleDto> getSchedule();
}

/// Демо-сетка: лекции, практики, лабораторные по подгруппам,
/// сдвоенные пары и пары по числителю / знаменателю.
class MockScheduleApi implements ScheduleApi {
  MockScheduleApi({required this.forTeacher});

  final bool forTeacher;

  /// Звонки: номер пары → (начало, конец).
  static const bells = {
    1: ('08:00', '09:20'),
    2: ('09:30', '10:50'),
    3: ('11:00', '12:20'),
    4: ('13:00', '14:20'),
    5: ('14:30', '15:50'),
    6: ('16:00', '17:20'),
  };

  // (день, пара, дисциплина, тип, аудитория, кто, подгруппа, чётность)
  static const _student = <_Row>[
    (1, 1, 'Веб-программирование', 'lecture', '305', 'Кадырова Н. С.', null, null),
    (1, 2, 'Мобильная разработка', 'lab', '412', 'Асанов Б. К.', 1, null),
    (1, 2, 'Технический английский', 'practice', '210', 'Осмонов Т. Ж.', 2, null),
    (1, 3, 'Мобильная разработка', 'lab', '412', 'Асанов Б. К.', 1, null),
    (1, 4, 'Философия', 'lecture', 'Акт. зал', 'Сулайманов Р. А.', null, 'odd'),
    (2, 2, 'Программная инженерия', 'lecture', '301', 'Мамытова Г. А.', null, null),
    (2, 3, 'Информационная безопасность', 'practice', '407', 'Токтосунов Э. Р.', null, null),
    (2, 4, 'Информационная безопасность', 'lecture', '301', 'Токтосунов Э. Р.', null, 'even'),
    (3, 1, 'Машинное обучение', 'lecture', '305', 'Жээнбекова А. М.', null, null),
    (3, 2, 'Веб-программирование', 'lab', '414', 'Кадырова Н. С.', null, null),
    (3, 3, 'Веб-программирование', 'lab', '414', 'Кадырова Н. С.', null, null),
    (3, 4, 'Программная инженерия', 'practice', '210', 'Мамытова Г. А.', null, null),
    (4, 2, 'Информационная безопасность', 'lecture', '301', 'Токтосунов Э. Р.', null, null),
    (4, 3, 'Машинное обучение', 'lab', '414', 'Жээнбекова А. М.', 1, null),
    (4, 3, 'Машинное обучение', 'lab', '412', 'Жээнбекова А. М.', 2, null),
    (5, 1, 'Технический английский', 'practice', '210', 'Осмонов Т. Ж.', null, null),
    (5, 2, 'Мобильная разработка', 'lecture', '301', 'Асанов Б. К.', null, null),
    (5, 3, 'Веб-программирование', 'practice', '407', 'Кадырова Н. С.', null, 'odd'),
    (6, 2, 'Программная инженерия', 'lab', '414', 'Мамытова Г. А.', null, null),
  ];

  static const _teacher = <_Row>[
    (1, 2, 'Программная инженерия', 'lecture', '301', 'ПИ-1-23', null, null),
    (1, 3, 'Базы данных', 'lab', '414', 'ИВТ-1-24', 1, null),
    (1, 4, 'Базы данных', 'lab', '414', 'ИВТ-1-24', 2, null),
    (2, 1, 'Базы данных', 'lecture', '305', 'ИВТ-1-24, ИВТ-2-24', null, null),
    (2, 2, 'Программная инженерия', 'practice', '210', 'ПИ-1-23', null, null),
    (2, 4, 'Базы данных', 'lab', '414', 'ИВТ-2-24', null, null),
    (2, 5, 'Базы данных', 'lab', '414', 'ИВТ-2-24', null, null),
    (3, 3, 'Проектирование ПО', 'lecture', '301', 'ПИ-1-22', null, null),
    (3, 4, 'Программная инженерия', 'practice', '210', 'ПИ-2-23', null, 'odd'),
    (4, 1, 'Базы данных', 'practice', '407', 'ИВТ-2-24', null, null),
    (4, 2, 'Проектирование ПО', 'lab', '412', 'ПИ-1-22', null, null),
    (5, 2, 'Программная инженерия', 'lab', '414', 'ПИ-2-23', null, null),
    (5, 3, 'Программная инженерия', 'lab', '414', 'ПИ-1-23', null, 'even'),
  ];

  @override
  Future<ScheduleDto> getSchedule() async {
    await mockDelay();
    final rows = forTeacher ? _teacher : _student;
    return ScheduleDto(
      semesterStart: DateTime(2026, 9, 1),
      lessons: [
        for (final (i, r) in rows.indexed)
          LessonDto(
            id: 'l$i',
            weekday: r.$1,
            pairNumber: r.$2,
            start: bells[r.$2]!.$1,
            end: bells[r.$2]!.$2,
            discipline: r.$3,
            type: r.$4,
            room: r.$5,
            teacher: forTeacher ? null : r.$6,
            group: forTeacher ? r.$6 : null,
            subgroup: r.$7,
            parity: r.$8,
          ),
      ],
    );
  }
}

typedef _Row = (int, int, String, String, String, String, int?, String?);

class ScheduleRepository {
  ScheduleRepository(this._api, this._cache);

  final ScheduleApi _api;
  final LocalCache _cache;

  Future<DataResult<Schedule>> get() => _cache.networkFirst(
    key: 'schedule',
    fetch: _api.getSchedule,
    toJson: (d) => d.toJson(),
    fromJson: (j) => ScheduleDto.fromJson(Map<String, dynamic>.from(j! as Map)),
    map: (d) => d.toDomain(),
  );
}

final scheduleApiProvider = Provider<ScheduleApi>((ref) {
  if (AppConfig.useMock) {
    final role = ref.watch(currentUserProvider)?.role;
    return MockScheduleApi(forTeacher: role == UserRole.teacher);
  }
  return ScheduleApi(ref.watch(dioProvider));
});

final scheduleProvider = FutureProvider<DataResult<Schedule>>(
  (ref) => ScheduleRepository(
    ref.watch(scheduleApiProvider),
    ref.watch(localCacheProvider),
  ).get(),
);
