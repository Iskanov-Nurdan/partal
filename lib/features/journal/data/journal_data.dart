import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/network/mock_utils.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/json.dart';
import '../../grades/data/grades_data.dart';
import '../../grades/domain/grades.dart';

part 'journal_data.freezed.dart';
part 'journal_data.g.dart';

// ============================ DTO ============================

@freezed
abstract class JournalGroupDto with _$JournalGroupDto {
  const factory JournalGroupDto({
    required String groupId,
    required String groupName,
    int? studentsCount,
  }) = _JournalGroupDto;

  factory JournalGroupDto.fromJson(Map<String, dynamic> json) =>
      _$JournalGroupDtoFromJson(json);
}

/// Предмет преподавателя в семестре и группы, где он его ведёт.
@freezed
abstract class JournalSubjectDto with _$JournalSubjectDto {
  const factory JournalSubjectDto({
    required String subjectId,
    required String subjectName,
    @Default(<JournalGroupDto>[]) List<JournalGroupDto> groups,
  }) = _JournalSubjectDto;

  factory JournalSubjectDto.fromJson(Map<String, dynamic> json) =>
      _$JournalSubjectDtoFromJson(json);
}

/// Отметка в журнале: нет отметки, оценка, пропуск (НБ) или отработанный
/// пропуск (с оценкой за отработку, если она есть).
@immutable
class JournalMark {
  const JournalMark.none() : kind = JournalMarkKind.none, value = null;
  const JournalMark.grade(String this.value) : kind = JournalMarkKind.grade;
  const JournalMark.absent() : kind = JournalMarkKind.absent, value = null;

  /// [value] — оценка за отработку (null — отработано без оценки).
  const JournalMark.workedOff(this.value) : kind = JournalMarkKind.workedOff;

  final JournalMarkKind kind;
  final String? value;

  /// Пропуск, который ещё не отработан.
  bool get isAbsent => kind == JournalMarkKind.absent;
  bool get isWorkedOff => kind == JournalMarkKind.workedOff;
}

enum JournalMarkKind { none, grade, absent, workedOff }

/// Занятие по рабочему плану (get-el-journal-work-plan-by-date).
@freezed
abstract class JournalLessonDto with _$JournalLessonDto {
  const factory JournalLessonDto({
    required String id,
    required DateTime date,
    String? topic,
    String? lessonType,
  }) = _JournalLessonDto;

  factory JournalLessonDto.fromJson(Map<String, dynamic> json) =>
      _$JournalLessonDtoFromJson(json);
}

/// Студент и его отметки по занятиям
/// (get-el-journal-work-plan-student-list-and-mark).
///
/// * [marks]: id занятия → отметка, как на портале («5», «+», «нб» …).
/// * [workedOff]: id занятия → оценка за отработку — только для занятий,
///   где «нб» отработана (get-el-journal-otrabotka-nb-list). Пустая строка —
///   отработано без оценки. Отметка в [marks] при этом остаётся «нб».
///
/// Приложение отметки не меняет: выставляет и отрабатывает их портал.
@freezed
abstract class JournalStudentDto with _$JournalStudentDto {
  const JournalStudentDto._();

  const factory JournalStudentDto({
    required String id,
    required String fio,
    @Default(<String, String>{}) Map<String, String> marks,
    @Default(<String, String>{}) Map<String, String> workedOff,
  }) = _JournalStudentDto;

  /// Отметка студента на занятии в разобранном виде.
  JournalMark markOn(String lessonId) {
    final raw = marks[lessonId]?.trim();
    if (raw == null || raw.isEmpty) return const JournalMark.none();
    if (raw.toLowerCase() != 'нб') return JournalMark.grade(raw);
    final w = workedOff[lessonId];
    if (w == null) return const JournalMark.absent();
    return JournalMark.workedOff(w.trim().isEmpty ? null : w.trim());
  }

  factory JournalStudentDto.fromJson(Map<String, dynamic> json) =>
      _$JournalStudentDtoFromJson(json);
}

@freezed
abstract class JournalDto with _$JournalDto {
  const factory JournalDto({
    @Default(<JournalLessonDto>[]) List<JournalLessonDto> lessons,
    @Default(<JournalStudentDto>[]) List<JournalStudentDto> students,
  }) = _JournalDto;

  factory JournalDto.fromJson(Map<String, dynamic> json) =>
      _$JournalDtoFromJson(json);
}

/// Строка ведомости (get-vedomost-form-data).
@freezed
abstract class VedomostRowDto with _$VedomostRowDto {
  const factory VedomostRowDto({
    required String studentId,
    required String studentFio,
    double? mark1,
    double? mark2,
    double? rExam,
    double? ball,
    String? estimationName,
    @Default(true) bool nbDopusk,
  }) = _VedomostRowDto;

  factory VedomostRowDto.fromJson(Map<String, dynamic> json) =>
      _$VedomostRowDtoFromJson(json);
}

@freezed
abstract class VedomostDto with _$VedomostDto {
  const factory VedomostDto({
    String? examTypeName,
    @Default(<VedomostRowDto>[]) List<VedomostRowDto> rows,
  }) = _VedomostDto;

  factory VedomostDto.fromJson(Map<String, dynamic> json) =>
      _$VedomostDtoFromJson(json);
}

/// Отработка пропуска (get-el-journal-otrabotka-nb-list).
@freezed
abstract class OtrabotkaDto with _$OtrabotkaDto {
  const factory OtrabotkaDto({
    required String id,
    required String studentFio,
    required String groupName,
    required String subjectName,
    required DateTime missedDate,
    String? lessonType,

    /// pending / done.
    @Default('pending') String status,
    String? mark,
    DateTime? doneDate,
  }) = _OtrabotkaDto;

  factory OtrabotkaDto.fromJson(Map<String, dynamic> json) =>
      _$OtrabotkaDtoFromJson(json);
}

extension VedomostRowMapper on VedomostRowDto {
  /// Строка ведомости в виде записи зачётки — для общей карточки.
  GradeEntry toEntry() => GradeEntry(
    subjectName: studentFio,
    mark1: mark1,
    mark2: mark2,
    exam: rExam,
    total: ball,
    estimationName: estimationName,
    admitted: nbDopusk,
  );
}

/// Ключ журнала / ведомости.
typedef JournalKey = ({String semesterId, String subjectId, String groupId});

// ============================ API ============================

@RestApi()
abstract class JournalApi {
  factory JournalApi(Dio dio, {String? baseUrl}) = _JournalApi;

  @GET(ApiEndpoints.teacherSemesters)
  Future<List<SemesterDto>> semesters();

  @GET(ApiEndpoints.journalSubjects)
  Future<List<JournalSubjectDto>> subjects(@Query('semesterId') String semesterId);

  @GET(ApiEndpoints.journal)
  Future<JournalDto> journal(
    @Query('semesterId') String semesterId,
    @Query('subjectId') String subjectId,
    @Query('groupId') String groupId,
  );

  @GET(ApiEndpoints.vedomost)
  Future<VedomostDto> vedomost(
    @Query('semesterId') String semesterId,
    @Query('subjectId') String subjectId,
    @Query('groupId') String groupId,
  );

  @GET(ApiEndpoints.otrabotki)
  Future<List<OtrabotkaDto>> otrabotki();
}

class MockJournalApi implements JournalApi {
  static const _students = [
    'Абдыкадыров Нурбек Т.',
    'Асанова Айпери К.',
    'Бекмуратов Эрлан Б.',
    'Жумабаева Гульнара А.',
    'Исаков Азамат С.',
    'Кадыров Бакыт М.',
    'Маматова Жылдыз Э.',
    'Нурланов Тимур Р.',
    'Осмонова Айгерим Н.',
    'Рысбеков Мирлан Ж.',
    'Сыдыкова Динара У.',
    'Токтогулов Канат О.',
  ];

  static const _subjects = [
    JournalSubjectDto(
      subjectId: 'd1',
      subjectName: 'Программная инженерия',
      groups: [
        JournalGroupDto(groupId: 'g1', groupName: 'ПИ-1-23', studentsCount: 12),
        JournalGroupDto(groupId: 'g2', groupName: 'ПИ-2-23', studentsCount: 10),
      ],
    ),
    JournalSubjectDto(
      subjectId: 'd2',
      subjectName: 'Базы данных',
      groups: [
        JournalGroupDto(groupId: 'g3', groupName: 'ИВТ-1-24', studentsCount: 11),
        JournalGroupDto(groupId: 'g4', groupName: 'ИВТ-2-24', studentsCount: 9),
      ],
    ),
    JournalSubjectDto(
      subjectId: 'd3',
      subjectName: 'Проектирование ПО',
      groups: [
        JournalGroupDto(groupId: 'g5', groupName: 'ПИ-1-22', studentsCount: 8),
      ],
    ),
  ];

  int _count(String groupId) => _subjects
      .expand((s) => s.groups)
      .firstWhere((g) => g.groupId == groupId, orElse: () => _subjects.first.groups.first)
      .studentsCount!;

  @override
  Future<List<SemesterDto>> semesters() async {
    await mockDelay(400);
    return const [
      SemesterDto(id: 'ts1', name: '2026–2027, осенний', isCurrent: true),
      SemesterDto(id: 'ts0', name: '2025–2026, весенний'),
    ];
  }

  @override
  Future<List<JournalSubjectDto>> subjects(String semesterId) async {
    await mockDelay();
    return semesterId == 'ts1' ? _subjects : _subjects.take(2).toList();
  }

  @override
  Future<JournalDto> journal(String semesterId, String subjectId, String groupId) async {
    await mockDelay();
    final rnd = Random('$semesterId$subjectId$groupId'.hashCode);
    final topics = [
      'Введение. Жизненный цикл ПО',
      'Требования к ПО',
      'UML: диаграммы вариантов использования',
      'Архитектура приложений',
      'Паттерны проектирования',
      'Тестирование ПО',
      'Управление версиями',
      'Непрерывная интеграция',
    ];
    final start = DateTime(2026, 9, 3);
    final lessons = [
      for (var i = 0; i < topics.length; i++)
        JournalLessonDto(
          id: 'jl$i',
          date: start.add(Duration(days: i * 7 + (i.isEven ? 0 : 2))),
          topic: topics[i],
          lessonType: i.isEven ? 'lecture' : 'practice',
        ),
    ];
    final marks = [
      for (var s = 0; s < _count(groupId); s++)
        {
          for (final l in lessons)
            if (rnd.nextInt(10) < 8)
              l.id: switch (rnd.nextInt(12)) {
                0 || 1 => 'нб',
                2 => '3',
                3 || 4 || 5 => '4',
                6 || 7 || 8 => '5',
                _ => '+',
              },
        },
    ];
    return JournalDto(
      lessons: lessons,
      students: [
        for (var s = 0; s < _count(groupId); s++)
          JournalStudentDto(
            id: '$groupId-s$s',
            fio: _students[s % _students.length],
            marks: marks[s],
            workedOff: {
              // Часть пропусков уже отработана — с оценкой или без
              for (final e in marks[s].entries)
                if (e.value == 'нб' && rnd.nextInt(3) == 0)
                  e.key: rnd.nextBool() ? '${3 + rnd.nextInt(3)}' : '',
            },
          ),
      ],
    );
  }

  @override
  Future<VedomostDto> vedomost(String semesterId, String subjectId, String groupId) async {
    await mockDelay();
    final rnd = Random('v$semesterId$subjectId$groupId'.hashCode);
    final finished = semesterId != 'ts1';
    return VedomostDto(
      examTypeName: 'Экзамен',
      rows: [
        for (var s = 0; s < _count(groupId); s++)
          () {
            final m1 = 15.0 + rnd.nextInt(16);
            final m2 = 14.0 + rnd.nextInt(17);
            final ex = finished ? 20.0 + rnd.nextInt(21) : null;
            final ball = ex == null ? null : m1 + m2 + ex;
            return VedomostRowDto(
              studentId: '$groupId-s$s',
              studentFio: _students[s % _students.length],
              mark1: m1,
              mark2: finished || rnd.nextBool() ? m2 : null,
              rExam: ex,
              ball: ball,
              estimationName: ball == null
                  ? null
                  : switch (ball) {
                      >= 87 => 'Отлично',
                      >= 74 => 'Хорошо',
                      >= 61 => 'Удовлетворительно',
                      _ => 'Неудовлетворительно',
                    },
              nbDopusk: s != 4,
            );
          }(),
      ],
    );
  }

  @override
  Future<List<OtrabotkaDto>> otrabotki() async {
    await mockDelay();
    return [
      OtrabotkaDto(
        id: 'o1',
        studentFio: 'Асанова Айпери Кубатовна',
        groupName: 'ПИ-1-23',
        subjectName: 'Программная инженерия',
        missedDate: DateTime(2026, 11, 12),
        lessonType: 'lab',
      ),
      OtrabotkaDto(
        id: 'o2',
        studentFio: 'Исаков Азамат Сапарбекович',
        groupName: 'ИВТ-1-24',
        subjectName: 'Базы данных',
        missedDate: DateTime(2026, 11, 5),
        lessonType: 'practice',
      ),
      OtrabotkaDto(
        id: 'o3',
        studentFio: 'Нурланов Тимур Русланович',
        groupName: 'ПИ-2-23',
        subjectName: 'Программная инженерия',
        missedDate: DateTime(2026, 10, 22),
        lessonType: 'lecture',
        status: 'done',
        mark: '4',
        doneDate: DateTime(2026, 11, 2),
      ),
    ];
  }
}

// ============================ Провайдеры ============================

final journalApiProvider = Provider<JournalApi>(
  (ref) => AppConfig.useMock ? MockJournalApi() : JournalApi(ref.watch(dioProvider)),
);

final teacherSemestersProvider = FutureProvider<DataResult<List<Semester>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'teacher.semesters',
        fetch: ref.watch(journalApiProvider).semesters,
        toJson: (l) => [for (final s in l) s.toJson()],
        fromJson: (j) => asJsonList(j, SemesterDto.fromJson),
        map: (l) => [
          for (final s in l) Semester(id: s.id, name: s.name, isCurrent: s.isCurrent),
        ],
      ),
);

final selectedTeacherSemesterProvider =
    NotifierProvider<SelectedSemester, Semester?>(SelectedSemester.new);

final journalSubjectsProvider =
    FutureProvider.family<DataResult<List<JournalSubjectDto>>, String>(
      (ref, semesterId) => ref
          .watch(localCacheProvider)
          .cached(
            key: 'teacher.subjects.$semesterId',
            fetch: () => ref.read(journalApiProvider).subjects(semesterId),
            toJson: (l) => [for (final s in l) s.toJson()],
            fromJson: (j) => asJsonList(j, JournalSubjectDto.fromJson),
          ),
    );

final journalProvider = FutureProvider.family<DataResult<JournalDto>, JournalKey>(
  (ref, k) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'teacher.journal.${k.semesterId}.${k.subjectId}.${k.groupId}',
        fetch: () => ref.read(journalApiProvider).journal(k.semesterId, k.subjectId, k.groupId),
        toJson: (d) => d.toJson(),
        fromJson: (j) => JournalDto.fromJson(asJsonMap(j)),
        map: (d) => d.copyWith(
          lessons: [...d.lessons]..sort((a, b) => a.date.compareTo(b.date)),
        ),
      ),
);

/// Предметы и группы текущего семестра — для главной преподавателя.
final currentJournalSubjectsProvider =
    FutureProvider<DataResult<({Semester? semester, List<JournalSubjectDto> subjects})>>((
      ref,
    ) async {
      final result = await ref.watch(teacherSemestersProvider.future);
      final semesters = result.data;
      final current =
          semesters.where((s) => s.isCurrent).firstOrNull ?? semesters.firstOrNull;
      if (current == null) {
        return DataResult(
          (semester: null, subjects: const <JournalSubjectDto>[]),
          updatedAt: result.updatedAt,
          fromCache: result.fromCache,
        );
      }
      final subjects = await ref.watch(journalSubjectsProvider(current.id).future);
      return DataResult(
        (semester: current, subjects: subjects.data),
        updatedAt: subjects.updatedAt,
        fromCache: subjects.fromCache,
      );
    });

final vedomostProvider = FutureProvider.family<DataResult<VedomostDto>, JournalKey>(
  (ref, k) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'teacher.vedomost.${k.semesterId}.${k.subjectId}.${k.groupId}',
        fetch: () => ref.read(journalApiProvider).vedomost(k.semesterId, k.subjectId, k.groupId),
        toJson: (d) => d.toJson(),
        fromJson: (j) => VedomostDto.fromJson(asJsonMap(j)),
      ),
);

final otrabotkiProvider = FutureProvider<DataResult<List<OtrabotkaDto>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'teacher.otrabotki',
        fetch: ref.watch(journalApiProvider).otrabotki,
        toJson: (l) => [for (final s in l) s.toJson()],
        fromJson: (j) => asJsonList(j, OtrabotkaDto.fromJson),
      ),
);
