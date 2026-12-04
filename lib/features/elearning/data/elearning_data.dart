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

part 'elearning_data.freezed.dart';
part 'elearning_data.g.dart';

/// Предмет семестра (workplan → get-student-subject-list: ID, SubjectName).
@freezed
abstract class SubjectDto with _$SubjectDto {
  const factory SubjectDto({
    required String id,
    required String subjectName,
    String? teacherFio,
    int? materialsCount,
  }) = _SubjectDto;

  factory SubjectDto.fromJson(Map<String, dynamic> json) =>
      _$SubjectDtoFromJson(json);
}

/// Материал или файл. [url] — ссылка прокси на *-downloadFile.ashx
/// (с одноразовым токеном, чтобы файл открывался во внешнем приложении).
@freezed
abstract class MaterialDto with _$MaterialDto {
  const factory MaterialDto({
    required String id,
    required String title,
    String? fileName,

    /// pdf / doc / ppt / xls / zip / video / link …
    String? fileType,

    /// Размер в байтах.
    int? fileSize,
    String? url,
    DateTime? addedAt,
  }) = _MaterialDto;

  factory MaterialDto.fromJson(Map<String, dynamic> json) =>
      _$MaterialDtoFromJson(json);
}

/// Сеанс теста (tests → get-test-session-list).
@freezed
abstract class TestSessionDto with _$TestSessionDto {
  const factory TestSessionDto({
    required String id,
    required String title,
    String? subjectName,
    DateTime? startAt,
    DateTime? endAt,
    int? durationMinutes,
    int? questionsCount,

    /// available / upcoming / finished.
    String? status,
    double? score,
    double? maxScore,
  }) = _TestSessionDto;

  factory TestSessionDto.fromJson(Map<String, dynamic> json) =>
      _$TestSessionDtoFromJson(json);
}

/// Материалы преподавателя по предмету (eresources.ashx, workplan.ashx).
@freezed
abstract class ResourceGroupDto with _$ResourceGroupDto {
  const factory ResourceGroupDto({
    required String subjectName,
    @Default(<MaterialDto>[]) List<MaterialDto> items,
  }) = _ResourceGroupDto;

  factory ResourceGroupDto.fromJson(Map<String, dynamic> json) =>
      _$ResourceGroupDtoFromJson(json);
}

enum TestStatus {
  available,
  upcoming,
  finished;

  static TestStatus parse(String? raw) => switch (raw) {
    'available' => available,
    'finished' => finished,
    _ => upcoming,
  };
}

@RestApi()
abstract class ElearningApi {
  factory ElearningApi(Dio dio, {String? baseUrl}) = _ElearningApi;

  @GET(ApiEndpoints.subjects)
  Future<List<SubjectDto>> subjects();

  @GET(ApiEndpoints.subjectMaterials)
  Future<List<MaterialDto>> materials(@Path('id') String subjectId);

  @GET(ApiEndpoints.tests)
  Future<List<TestSessionDto>> tests();

  @GET(ApiEndpoints.resources)
  Future<List<ResourceGroupDto>> resources();
}

class MockElearningApi implements ElearningApi {
  static const _subjects = [
    SubjectDto(id: 'sb1', subjectName: 'Веб-программирование', teacherFio: 'Кадырова Н. С.', materialsCount: 4),
    SubjectDto(id: 'sb2', subjectName: 'Мобильная разработка', teacherFio: 'Асанов Б. К.', materialsCount: 3),
    SubjectDto(id: 'sb3', subjectName: 'Программная инженерия', teacherFio: 'Мамытова Г. А.', materialsCount: 3),
    SubjectDto(id: 'sb4', subjectName: 'Машинное обучение', teacherFio: 'Жээнбекова А. М.', materialsCount: 2),
    SubjectDto(id: 'sb5', subjectName: 'Информационная безопасность', teacherFio: 'Токтосунов Э. Р.', materialsCount: 0),
    SubjectDto(id: 'sb6', subjectName: 'Технический английский', teacherFio: 'Осмонов Т. Ж.', materialsCount: 1),
    SubjectDto(id: 'sb7', subjectName: 'Философия', teacherFio: 'Сулайманов Р. А.', materialsCount: 1),
  ];

  static List<MaterialDto> _files(String prefix, String subject, int count) => [
    for (var i = 0; i < count; i++)
      MaterialDto(
        id: '$prefix-$i',
        title: switch (i) {
          0 => 'Рабочая программа дисциплины',
          1 => 'Лекция ${i + 1}. $subject: основы',
          2 => 'Методические указания к лабораторным работам',
          _ => 'Презентация к лекции ${i + 1}',
        },
        fileName: 'file_$i.${['pdf', 'pdf', 'docx', 'pptx'][i % 4]}',
        fileType: ['pdf', 'pdf', 'doc', 'ppt'][i % 4],
        fileSize: [482133, 2531840, 1203400, 8812001][i % 4],
        addedAt: DateTime(2026, 9, 5 + i * 9),
      ),
  ];

  @override
  Future<List<SubjectDto>> subjects() async {
    await mockDelay();
    return _subjects;
  }

  @override
  Future<List<MaterialDto>> materials(String subjectId) async {
    await mockDelay();
    final s = _subjects.firstWhere(
      (s) => s.id == subjectId,
      orElse: () => _subjects.first,
    );
    return _files(subjectId, s.subjectName, s.materialsCount ?? 0);
  }

  @override
  Future<List<TestSessionDto>> tests() async {
    await mockDelay();
    final now = DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    return [
      TestSessionDto(
        id: 't1',
        title: 'Модуль 2: итоговый тест',
        subjectName: 'Веб-программирование',
        startAt: day.add(const Duration(hours: 9)),
        endAt: day.add(const Duration(days: 2, hours: 18)),
        durationMinutes: 40,
        questionsCount: 30,
        status: 'available',
      ),
      TestSessionDto(
        id: 't2',
        title: 'Промежуточный контроль',
        subjectName: 'Информационная безопасность',
        startAt: day.add(const Duration(days: 4, hours: 10)),
        endAt: day.add(const Duration(days: 4, hours: 14)),
        durationMinutes: 30,
        questionsCount: 25,
        status: 'upcoming',
      ),
      TestSessionDto(
        id: 't3',
        title: 'Модуль 1: тест',
        subjectName: 'Технический английский',
        startAt: DateTime(2026, 10, 20, 9),
        endAt: DateTime(2026, 10, 22, 18),
        durationMinutes: 30,
        questionsCount: 20,
        status: 'finished',
        score: 17,
        maxScore: 20,
      ),
    ];
  }

  @override
  Future<List<ResourceGroupDto>> resources() async {
    await mockDelay();
    return [
      ResourceGroupDto(
        subjectName: 'Программная инженерия',
        items: _files('r1', 'Программная инженерия', 4),
      ),
      ResourceGroupDto(
        subjectName: 'Базы данных',
        items: _files('r2', 'Базы данных', 3),
      ),
      ResourceGroupDto(
        subjectName: 'Проектирование ПО',
        items: _files('r3', 'Проектирование ПО', 2),
      ),
    ];
  }
}

final elearningApiProvider = Provider<ElearningApi>(
  (ref) => AppConfig.useMock
      ? MockElearningApi()
      : ElearningApi(ref.watch(dioProvider)),
);

final subjectsProvider = FutureProvider<DataResult<List<SubjectDto>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'student.subjects',
        fetch: ref.watch(elearningApiProvider).subjects,
        toJson: (l) => [for (final s in l) s.toJson()],
        fromJson: (j) => asJsonList(j, SubjectDto.fromJson),
      ),
);

final materialsProvider =
    FutureProvider.family<DataResult<List<MaterialDto>>, String>(
      (ref, id) => ref
          .watch(localCacheProvider)
          .cached(
            key: 'student.materials.$id',
            fetch: () => ref.read(elearningApiProvider).materials(id),
            toJson: (l) => [for (final s in l) s.toJson()],
            fromJson: (j) => asJsonList(j, MaterialDto.fromJson),
          ),
    );

final testsProvider = FutureProvider<DataResult<List<TestSessionDto>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'student.tests',
        fetch: ref.watch(elearningApiProvider).tests,
        toJson: (l) => [for (final s in l) s.toJson()],
        fromJson: (j) => asJsonList(j, TestSessionDto.fromJson),
      ),
);

final resourcesProvider = FutureProvider<DataResult<List<ResourceGroupDto>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'teacher.resources',
        fetch: ref.watch(elearningApiProvider).resources,
        toJson: (l) => [for (final s in l) s.toJson()],
        fromJson: (j) => asJsonList(j, ResourceGroupDto.fromJson),
      ),
);
