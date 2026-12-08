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
import '../domain/grades.dart';

part 'grades_data.freezed.dart';
part 'grades_data.g.dart';

// ============================ DTO ============================

@freezed
abstract class SemesterDto with _$SemesterDto {
  const factory SemesterDto({
    required String id,
    required String name,
    @Default(false) bool isCurrent,
  }) = _SemesterDto;

  factory SemesterDto.fromJson(Map<String, dynamic> json) =>
      _$SemesterDtoFromJson(json);
}

/// Строка MarkMagList: SubjectName, Mark1, Mark2, RExam, Ball,
/// EstimationName, NBDopusk.
@freezed
abstract class MarkDto with _$MarkDto {
  const factory MarkDto({
    required String subjectName,
    String? examTypeName,
    double? mark1,
    double? mark2,
    double? rExam,
    double? ball,
    String? estimationName,
    @Default(true) bool nbDopusk,
  }) = _MarkDto;

  factory MarkDto.fromJson(Map<String, dynamic> json) =>
      _$MarkDtoFromJson(json);
}

@freezed
abstract class ElbookDto with _$ElbookDto {
  const factory ElbookDto({
    @Default(<MarkDto>[]) List<MarkDto> markMagList,
  }) = _ElbookDto;

  factory ElbookDto.fromJson(Map<String, dynamic> json) =>
      _$ElbookDtoFromJson(json);
}

/// Dopusk, AcademDopusk, ContractDopusk (+ Msg и предметы, если есть).
@freezed
abstract class DopuskDto with _$DopuskDto {
  const factory DopuskDto({
    required bool dopusk,
    required bool academDopusk,
    required bool contractDopusk,
    String? msg,
    @Default(<String>[]) List<String> subjects,
  }) = _DopuskDto;

  factory DopuskDto.fromJson(Map<String, dynamic> json) =>
      _$DopuskDtoFromJson(json);
}

extension on SemesterDto {
  Semester toDomain() => Semester(id: id, name: name, isCurrent: isCurrent);
}

extension on MarkDto {
  GradeEntry toDomain() => GradeEntry(
    subjectName: subjectName,
    examTypeName: examTypeName,
    mark1: mark1,
    mark2: mark2,
    exam: rExam,
    total: ball,
    estimationName: estimationName,
    admitted: nbDopusk,
  );
}

extension on DopuskDto {
  Admission toDomain() => Admission(
    admitted: dopusk,
    academic: academDopusk,
    contract: contractDopusk,
    message: msg,
    debtSubjects: subjects,
  );
}

// ============================ API ============================

@RestApi()
abstract class GradesApi {
  factory GradesApi(Dio dio, {String? baseUrl}) = _GradesApi;

  @GET(ApiEndpoints.studentSemesters)
  Future<List<SemesterDto>> semesters();

  @GET(ApiEndpoints.elbook)
  Future<ElbookDto> elbook(@Query('semesterId') String semesterId);

  @GET(ApiEndpoints.dopusk)
  Future<DopuskDto> dopusk();
}

class MockGradesApi implements GradesApi {
  static const _semesters = [
    SemesterDto(id: '5', name: '2026–2027, осенний', isCurrent: true),
    SemesterDto(id: '4', name: '2025–2026, весенний'),
    SemesterDto(id: '3', name: '2025–2026, осенний'),
    SemesterDto(id: '2', name: '2024–2025, весенний'),
    SemesterDto(id: '1', name: '2024–2025, осенний'),
  ];

  static const _exam = 'Экзамен';
  static const _credit = 'Зачёт';

  /// Текущий семестр: выставлены модули, экзаменов ещё не было.
  static const _current = [
    MarkDto(subjectName: 'Веб-программирование', examTypeName: _exam, mark1: 27, mark2: 25),
    MarkDto(subjectName: 'Мобильная разработка', examTypeName: _exam, mark1: 29, mark2: 28),
    MarkDto(subjectName: 'Программная инженерия', examTypeName: _exam, mark1: 22, mark2: 19),
    MarkDto(subjectName: 'Машинное обучение', examTypeName: _exam, mark1: 18),
    MarkDto(subjectName: 'Информационная безопасность', examTypeName: _credit, mark1: 25, mark2: 26),
    MarkDto(subjectName: 'Технический английский', examTypeName: _credit, mark1: 28, mark2: 30),
    MarkDto(subjectName: 'Философия', examTypeName: _credit, mark1: 14, nbDopusk: false),
  ];

  static const _subjectsBySemester = {
    '4': ['Базы данных', 'Операционные системы', 'Компьютерные сети', 'Алгоритмы и структуры данных', 'Физическая культура'],
    '3': ['Объектно-ориентированное программирование', 'Дискретная математика', 'Теория вероятностей', 'История Кыргызстана', 'Английский язык'],
    '2': ['Программирование на C++', 'Математический анализ II', 'Физика', 'Кыргызский язык', 'Английский язык'],
    '1': ['Основы программирования', 'Математический анализ I', 'Линейная алгебра', 'Информатика', 'Русский язык'],
  };

  static String _estimation(double ball) => switch (ball) {
    >= 87 => 'Отлично',
    >= 74 => 'Хорошо',
    >= 61 => 'Удовлетворительно',
    _ => 'Неудовлетворительно',
  };

  @override
  Future<List<SemesterDto>> semesters() async {
    await mockDelay(400);
    return _semesters;
  }

  @override
  Future<ElbookDto> elbook(String semesterId) async {
    await mockDelay();
    if (semesterId == '5') return const ElbookDto(markMagList: _current);
    final names = _subjectsBySemester[semesterId] ?? const [];
    return ElbookDto(
      markMagList: [
        for (final (i, name) in names.indexed)
          () {
            final seed = name.length * 7 + int.parse(semesterId) * 13 + i;
            final m1 = 18.0 + seed % 13;
            final m2 = 17.0 + (seed * 3) % 14;
            final ex = 22.0 + (seed * 5) % 19;
            final credit = name == 'Физическая культура' || name.contains('язык');
            final ball = m1 + m2 + ex;
            return MarkDto(
              subjectName: name,
              examTypeName: credit ? _credit : _exam,
              mark1: m1,
              mark2: m2,
              rExam: ex,
              ball: ball,
              estimationName: credit
                  ? (ball >= 61 ? 'Зачтено' : 'Не зачтено')
                  : _estimation(ball),
            );
          }(),
      ],
    );
  }

  @override
  Future<DopuskDto> dopusk() async {
    await mockDelay(500);
    return const DopuskDto(
      dopusk: false,
      academDopusk: false,
      contractDopusk: true,
      msg: 'Превышен допустимый лимит пропусков (НБ)',
      subjects: ['Философия'],
    );
  }
}

// ============================ Провайдеры ============================

final gradesApiProvider = Provider<GradesApi>(
  (ref) => AppConfig.useMock
      ? MockGradesApi()
      : GradesApi(ref.watch(dioProvider)),
);

final studentSemestersProvider = FutureProvider<DataResult<List<Semester>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'student.semesters',
        fetch: ref.watch(gradesApiProvider).semesters,
        toJson: (l) => [for (final s in l) s.toJson()],
        fromJson: (j) => asJsonList(j, SemesterDto.fromJson),
        map: (l) => [for (final s in l) s.toDomain()],
      ),
);

/// Выбранный семестр в «Оценках» (null — текущий).
final selectedSemesterProvider =
    NotifierProvider<SelectedSemester, Semester?>(SelectedSemester.new);

class SelectedSemester extends Notifier<Semester?> {
  @override
  Semester? build() => null;

  void select(Semester s) => state = s;
}

final gradebookProvider = FutureProvider.family<DataResult<Gradebook>, String>(
  (ref, semesterId) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'student.elbook.$semesterId',
        fetch: () => ref.read(gradesApiProvider).elbook(semesterId),
        toJson: (d) => d.toJson(),
        fromJson: (j) => ElbookDto.fromJson(asJsonMap(j)),
        map: (d) => Gradebook(items: [for (final m in d.markMagList) m.toDomain()]),
      ),
);

/// Зачётка текущего семестра — для главной.
final currentGradebookProvider = FutureProvider<DataResult<Gradebook>>((
  ref,
) async {
  final result = await ref.watch(studentSemestersProvider.future);
  final semesters = result.data;
  final current = semesters.where((s) => s.isCurrent).firstOrNull ?? semesters.firstOrNull;
  // Семестров ещё нет (первокурсник до начала занятий) — пустая зачётка
  if (current == null) {
    return DataResult(
      const Gradebook(items: []),
      updatedAt: result.updatedAt,
      fromCache: result.fromCache,
    );
  }
  return ref.watch(gradebookProvider(current.id).future);
});

final admissionProvider = FutureProvider<DataResult<Admission>>(
  (ref) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'student.dopusk',
        fetch: ref.watch(gradesApiProvider).dopusk,
        toJson: (d) => d.toJson(),
        fromJson: (j) => DopuskDto.fromJson(asJsonMap(j)),
        map: (d) => d.toDomain(),
      ),
);
