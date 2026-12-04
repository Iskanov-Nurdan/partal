import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/config/app_config.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/network/mock_utils.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/json.dart';
import '../../auth/presentation/providers/auth_controller.dart';

part 'staff_data.freezed.dart';
part 'staff_data.g.dart';
part 'staff_mock.dart';

// Разделы портала для ППС: аттестация, научная деятельность, тесты, отчёты.
// Поля повторяют ответы attestation.ashx, scientific-activity.ashx,
// tests.ashx и reports.ashx (в camelCase) — так их использует веб-портал.

// ============================ Критерии ============================

/// Пункт критериев (Items[]): ItemName, ItemType, Coef, MaxItemNumber,
/// Checked, ItemNumber, ItemVariantName, Note, FileUploadable.
@freezed
abstract class CriteriaItemDto with _$CriteriaItemDto {
  const factory CriteriaItemDto({
    required String id,
    required String itemName,

    /// 1 — количественный пункт (вводится N), иначе — отметка.
    int? itemType,
    double? coef,
    int? maxItemNumber,
    @Default(false) bool checked,
    int? itemNumber,
    String? itemVariantName,
    String? note,
    @Default(false) bool fileUploadable,

    /// MustUploadFile — при отметке обязателен документ или ссылка.
    @Default(false) bool mustUploadFile,
    String? itemVariantId,
  }) = _CriteriaItemDto;

  factory CriteriaItemDto.fromJson(Map<String, dynamic> json) =>
      _$CriteriaItemDtoFromJson(json);
}

/// Категория критериев (ArrayData[]): CategoryName, Items.
@freezed
abstract class CriteriaCategoryDto with _$CriteriaCategoryDto {
  const factory CriteriaCategoryDto({
    required String categoryName,
    @Default(<CriteriaItemDto>[]) List<CriteriaItemDto> items,
  }) = _CriteriaCategoryDto;

  factory CriteriaCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CriteriaCategoryDtoFromJson(json);
}

/// Анкета сотрудника: критерии + итог (…-criteria и …-total-ball).
@freezed
abstract class StaffCriteriaDto with _$StaffCriteriaDto {
  const factory StaffCriteriaDto({
    /// Data.OccupationCategoryName (только аттестация).
    String? occupationCategoryName,
    double? totalBall,
    double? additionalBall,

    /// Data.Approved — анкета утверждена.
    @Default(false) bool approved,

    /// Data.PermissionAllowed — редактирование разрешено.
    @Default(true) bool permissionAllowed,
    @Default(<CriteriaCategoryDto>[]) List<CriteriaCategoryDto> categories,
  }) = _StaffCriteriaDto;

  factory StaffCriteriaDto.fromJson(Map<String, dynamic> json) =>
      _$StaffCriteriaDtoFromJson(json);
}

/// Строка рейтинга (…-pps-results / …-kafedra-results):
/// EmployeeFIO, DepartmentName, OccupationName, TotalBall.
@freezed
abstract class RatingRowDto with _$RatingRowDto {
  const factory RatingRowDto({
    required String id,
    String? employeeFio,
    String? departmentName,
    String? occupationName,
    double? totalBall,
  }) = _RatingRowDto;

  factory RatingRowDto.fromJson(Map<String, dynamic> json) =>
      _$RatingRowDtoFromJson(json);
}

// ============================ Тесты ============================

/// Тест преподавателя (get-my-test-list): TestName, Note, CreateDateTime, InArchive.
@freezed
abstract class MyTestDto with _$MyTestDto {
  const factory MyTestDto({
    required String id,
    required String testName,
    String? note,
    DateTime? createDateTime,
    @Default(false) bool inArchive,
  }) = _MyTestDto;

  factory MyTestDto.fromJson(Map<String, dynamic> json) =>
      _$MyTestDtoFromJson(json);
}

/// Тема теста (get-theme-list): ThemeName.
@freezed
abstract class TestThemeDto with _$TestThemeDto {
  const factory TestThemeDto({
    required String id,
    required String themeName,
    int? questionsCount,
    @Default(false) bool inArchive,
  }) = _TestThemeDto;

  factory TestThemeDto.fromJson(Map<String, dynamic> json) =>
      _$TestThemeDtoFromJson(json);
}

/// Вопрос (get-question-list): Question, Answer1…Answer6, RightAnswerNumber.
@freezed
abstract class TestQuestionDto with _$TestQuestionDto {
  const TestQuestionDto._();

  const factory TestQuestionDto({
    required String id,
    required String question,
    String? answer1,
    String? answer2,
    String? answer3,
    String? answer4,
    String? answer5,
    String? answer6,
    int? rightAnswerNumber,
  }) = _TestQuestionDto;

  factory TestQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$TestQuestionDtoFromJson(json);

  /// Непустые варианты ответа с номером (1…6).
  List<(int, String)> get answers => [
    for (final (i, a) in [answer1, answer2, answer3, answer4, answer5, answer6].indexed)
      if (a != null && a.trim().isNotEmpty) (i + 1, a),
  ];
}

/// Сеанс тестирования (get-my-test-session-list).
@freezed
abstract class TestSessionRowDto with _$TestSessionRowDto {
  const factory TestSessionRowDto({
    required String id,
    required String testName,
    String? subjectName,
    String? groupName,
    String? semesterByRateName,
    DateTime? startDateTime,
    DateTime? endDateTime,
  }) = _TestSessionRowDto;

  factory TestSessionRowDto.fromJson(Map<String, dynamic> json) =>
      _$TestSessionRowDtoFromJson(json);
}

// ============================ Отчёты ============================

/// Отчёт (get-user-reports → Reports[]): ReportName, FullReportLink, IsFavorite.
@freezed
abstract class ReportDto with _$ReportDto {
  const factory ReportDto({
    required String id,
    required String reportName,
    String? fullReportLink,
    @Default(false) bool isFavorite,
  }) = _ReportDto;

  factory ReportDto.fromJson(Map<String, dynamic> json) =>
      _$ReportDtoFromJson(json);
}

@freezed
abstract class ReportCategoryDto with _$ReportCategoryDto {
  const factory ReportCategoryDto({
    required String reportCategoryName,
    @Default(<ReportDto>[]) List<ReportDto> reports,
  }) = _ReportCategoryDto;

  factory ReportCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$ReportCategoryDtoFromJson(json);
}

// ============================ Редактирование ============================

/// Вариант пункта (Data.ItemVariants[]): ID, ItemVariantName, ItemType,
/// MaxItemNumber, Coef.
@freezed
abstract class ItemVariantDto with _$ItemVariantDto {
  const factory ItemVariantDto({
    required String id,
    required String itemVariantName,
    int? itemType,
    int? maxItemNumber,
    double? coef,
  }) = _ItemVariantDto;

  factory ItemVariantDto.fromJson(Map<String, dynamic> json) =>
      _$ItemVariantDtoFromJson(json);
}

/// Ссылка-подтверждение (…-url-links): UrlTitle, UrlLink.
@freezed
abstract class UrlLinkDto with _$UrlLinkDto {
  const factory UrlLinkDto({
    required String id,
    required String urlTitle,
    required String urlLink,
  }) = _UrlLinkDto;

  factory UrlLinkDto.fromJson(Map<String, dynamic> json) =>
      _$UrlLinkDtoFromJson(json);
}

/// Загруженный документ (…-files).
@freezed
abstract class ItemFileDto with _$ItemFileDto {
  const factory ItemFileDto({
    required String id,
    required String fileTitle,
    String? fileAuthors,
    int? filePublishedYear,
    String? url,
  }) = _ItemFileDto;

  factory ItemFileDto.fromJson(Map<String, dynamic> json) =>
      _$ItemFileDtoFromJson(json);
}

/// Пункт для редактирования: get-…-record-employee-item (+ варианты),
/// …-url-links и …-files.
@freezed
abstract class CriteriaItemRecordDto with _$CriteriaItemRecordDto {
  const factory CriteriaItemRecordDto({
    required CriteriaItemDto item,
    @Default(<ItemVariantDto>[]) List<ItemVariantDto> variants,
    @Default(<UrlLinkDto>[]) List<UrlLinkDto> links,
    @Default(<ItemFileDto>[]) List<ItemFileDto> files,
  }) = _CriteriaItemRecordDto;

  factory CriteriaItemRecordDto.fromJson(Map<String, dynamic> json) =>
      _$CriteriaItemRecordDtoFromJson(json);
}

/// save-…-employee-item: checked, itemNumber, itemVariantId.
@freezed
abstract class SaveItemDto with _$SaveItemDto {
  const factory SaveItemDto({
    required bool checked,
    required int itemNumber,
    required String itemVariantId,
  }) = _SaveItemDto;

  factory SaveItemDto.fromJson(Map<String, dynamic> json) =>
      _$SaveItemDtoFromJson(json);
}

/// save-…-employee-url-link: urlTitle, urlLink.
@freezed
abstract class SaveLinkDto with _$SaveLinkDto {
  const factory SaveLinkDto({required String urlTitle, required String urlLink}) =
      _SaveLinkDto;

  factory SaveLinkDto.fromJson(Map<String, dynamic> json) =>
      _$SaveLinkDtoFromJson(json);
}

/// save-test: testName, note, createDateTime (DD.MM.YYYY), inArchive.
@freezed
abstract class SaveTestDto with _$SaveTestDto {
  const factory SaveTestDto({
    required String testName,
    required String note,
    required String createDateTime,
    required bool inArchive,
  }) = _SaveTestDto;

  factory SaveTestDto.fromJson(Map<String, dynamic> json) =>
      _$SaveTestDtoFromJson(json);
}

/// save-theme: themeName, inArchive.
@freezed
abstract class SaveThemeDto with _$SaveThemeDto {
  const factory SaveThemeDto({required String themeName, required bool inArchive}) =
      _SaveThemeDto;

  factory SaveThemeDto.fromJson(Map<String, dynamic> json) =>
      _$SaveThemeDtoFromJson(json);
}

/// save-question: question, answer1…answer6 (здесь — списком), rightAnswerNumber.
@freezed
abstract class SaveQuestionDto with _$SaveQuestionDto {
  const factory SaveQuestionDto({
    required String question,
    required List<String> answers,
    required int rightAnswerNumber,
  }) = _SaveQuestionDto;

  factory SaveQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$SaveQuestionDtoFromJson(json);
}

/// Раздел анкеты: attestation.ashx или scientific-activity.ashx.
enum CriteriaKind {
  attestation,
  science;

  String get path => name;
}

// ============================ API ============================

@RestApi()
abstract class StaffApi {
  factory StaffApi(Dio dio, {String? baseUrl}) = _StaffApi;

  @GET(ApiEndpoints.attestation)
  Future<StaffCriteriaDto> attestation(@Query('academicYearId') String yearId);

  @GET(ApiEndpoints.attestationRating)
  Future<List<RatingRowDto>> attestationRating(@Query('academicYearId') String yearId);

  @GET(ApiEndpoints.science)
  Future<StaffCriteriaDto> science(@Query('academicYearId') String yearId);

  @GET(ApiEndpoints.scienceRating)
  Future<List<RatingRowDto>> scienceRating(@Query('academicYearId') String yearId);

  @GET(ApiEndpoints.scienceKafedraRating)
  Future<List<RatingRowDto>> scienceKafedraRating(@Query('academicYearId') String yearId);

  @GET(ApiEndpoints.myTests)
  Future<List<MyTestDto>> myTests();

  @GET(ApiEndpoints.testThemes)
  Future<List<TestThemeDto>> themes(@Path('id') String testId);

  @GET(ApiEndpoints.themeQuestions)
  Future<List<TestQuestionDto>> questions(@Path('id') String themeId);

  @GET(ApiEndpoints.myTestSessions)
  Future<List<TestSessionRowDto>> testSessions(@Query('academicYearId') String yearId);

  @GET(ApiEndpoints.reports)
  Future<List<ReportCategoryDto>> reports();

  // ---------- Редактирование анкеты ----------
  @GET(ApiEndpoints.criteriaItem)
  Future<CriteriaItemRecordDto> criteriaItem(
    @Path('kind') String kind,
    @Path('id') String itemId,
    @Query('academicYearId') String yearId,
  );

  @PUT(ApiEndpoints.criteriaItem)
  Future<void> saveCriteriaItem(
    @Path('kind') String kind,
    @Path('id') String itemId,
    @Query('academicYearId') String yearId,
    @Body() SaveItemDto body,
  );

  @POST(ApiEndpoints.criteriaItemLinks)
  Future<void> addLink(
    @Path('kind') String kind,
    @Path('id') String itemId,
    @Query('academicYearId') String yearId,
    @Body() SaveLinkDto body,
  );

  @DELETE(ApiEndpoints.criteriaLink)
  Future<void> deleteLink(
    @Path('kind') String kind,
    @Path('id') String linkId,
    @Query('academicYearId') String yearId,
  );

  // ---------- Редактирование тестов (id = 0 — новая запись) ----------
  @PUT(ApiEndpoints.myTest)
  Future<void> saveTest(@Path('id') String id, @Body() SaveTestDto body);

  @DELETE(ApiEndpoints.myTest)
  Future<void> deleteTest(@Path('id') String id);

  @PUT(ApiEndpoints.testTheme)
  Future<void> saveTheme(
    @Path('testId') String testId,
    @Path('id') String id,
    @Body() SaveThemeDto body,
  );

  @DELETE(ApiEndpoints.testTheme)
  Future<void> deleteTheme(@Path('testId') String testId, @Path('id') String id);

  @PUT(ApiEndpoints.themeQuestion)
  Future<void> saveQuestion(
    @Path('themeId') String themeId,
    @Path('id') String id,
    @Body() SaveQuestionDto body,
  );

  @DELETE(ApiEndpoints.themeQuestion)
  Future<void> deleteQuestion(@Path('themeId') String themeId, @Path('id') String id);
}

// ============================ Провайдеры ============================

final staffApiProvider = Provider<StaffApi>(
  (ref) => AppConfig.useMock ? mockStaffApi : StaffApi(ref.watch(dioProvider)),
);

/// Пункт анкеты для редактирования.
final criteriaItemProvider = FutureProvider.autoDispose
    .family<CriteriaItemRecordDto, ({CriteriaKind kind, String itemId})>((
      ref,
      k,
    ) async {
      try {
        return await ref
            .read(staffApiProvider)
            .criteriaItem(k.kind.path, k.itemId, ref.read(_yearProvider));
      } catch (e) {
        throw AppFailure.from(e);
      }
    });

/// Операции записи. После успеха обновляют затронутые списки;
/// ошибки приходят как AppFailure (текст Msg портала — как есть).
class StaffEditor {
  StaffEditor(this._ref);

  final Ref _ref;

  StaffApi get _api => _ref.read(staffApiProvider);
  String get _year => _ref.read(_yearProvider);

  Future<void> _run(Future<void> Function() call) async {
    try {
      await call();
    } catch (e) {
      throw AppFailure.from(e);
    }
  }

  void _refreshCriteria(CriteriaKind kind) => _ref.invalidate(
    kind == CriteriaKind.attestation ? attestationProvider : scienceProvider,
  );

  Future<void> saveItem(CriteriaKind kind, String itemId, SaveItemDto body) =>
      _run(() async {
        await _api.saveCriteriaItem(kind.path, itemId, _year, body);
        _refreshCriteria(kind);
        _ref.invalidate(criteriaItemProvider((kind: kind, itemId: itemId)));
      });

  Future<void> addLink(CriteriaKind kind, String itemId, SaveLinkDto body) =>
      _run(() async {
        await _api.addLink(kind.path, itemId, _year, body);
        _ref.invalidate(criteriaItemProvider((kind: kind, itemId: itemId)));
      });

  Future<void> deleteLink(CriteriaKind kind, String itemId, String linkId) =>
      _run(() async {
        await _api.deleteLink(kind.path, linkId, _year);
        _ref.invalidate(criteriaItemProvider((kind: kind, itemId: itemId)));
      });

  Future<void> saveTest(String? id, SaveTestDto body) => _run(() async {
    await _api.saveTest(id ?? '0', body);
    _ref.invalidate(myTestsProvider);
  });

  Future<void> deleteTest(String id) => _run(() async {
    await _api.deleteTest(id);
    _ref.invalidate(myTestsProvider);
  });

  Future<void> saveTheme(String testId, String? id, SaveThemeDto body) =>
      _run(() async {
        await _api.saveTheme(testId, id ?? '0', body);
        _ref.invalidate(testThemesProvider(testId));
      });

  Future<void> deleteTheme(String testId, String id) => _run(() async {
    await _api.deleteTheme(testId, id);
    _ref.invalidate(testThemesProvider(testId));
  });

  Future<void> saveQuestion(String themeId, String? id, SaveQuestionDto body) =>
      _run(() async {
        await _api.saveQuestion(themeId, id ?? '0', body);
        _ref.invalidate(themeQuestionsProvider(themeId));
      });

  Future<void> deleteQuestion(String themeId, String id) => _run(() async {
    await _api.deleteQuestion(themeId, id);
    _ref.invalidate(themeQuestionsProvider(themeId));
  });
}

final staffEditorProvider = Provider<StaffEditor>(StaffEditor.new);


/// Текущий учебный год из профиля (academicYearId) — как на портале.
final _yearProvider = Provider<String>(
  (ref) => ref.watch(currentUserProvider)?.academicYearId ?? '',
);

FutureProvider<DataResult<T>> _cached<T>(
  String key,
  Future<T> Function(StaffApi api, String year) fetch,
  Object? Function(T) toJson,
  T Function(Object?) fromJson,
) => FutureProvider<DataResult<T>>((ref) {
  final year = ref.watch(_yearProvider);
  return ref
      .watch(localCacheProvider)
      .cached(
        key: 'staff.$key.$year',
        fetch: () => fetch(ref.read(staffApiProvider), year),
        toJson: toJson,
        fromJson: fromJson,
      );
});

final attestationProvider = _cached<StaffCriteriaDto>(
  'attestation', (a, y) => a.attestation(y), (d) => d.toJson(),
  (j) => StaffCriteriaDto.fromJson(asJsonMap(j)),
);

final attestationRatingProvider = _cached<List<RatingRowDto>>(
  'attestation.rating', (a, y) => a.attestationRating(y),
  (l) => [for (final r in l) r.toJson()], (j) => asJsonList(j, RatingRowDto.fromJson),
);

final scienceProvider = _cached<StaffCriteriaDto>(
  'science', (a, y) => a.science(y), (d) => d.toJson(),
  (j) => StaffCriteriaDto.fromJson(asJsonMap(j)),
);

final scienceRatingProvider = _cached<List<RatingRowDto>>(
  'science.rating', (a, y) => a.scienceRating(y),
  (l) => [for (final r in l) r.toJson()], (j) => asJsonList(j, RatingRowDto.fromJson),
);

final scienceKafedraRatingProvider = _cached<List<RatingRowDto>>(
  'science.kafedra', (a, y) => a.scienceKafedraRating(y),
  (l) => [for (final r in l) r.toJson()], (j) => asJsonList(j, RatingRowDto.fromJson),
);

final myTestsProvider = _cached<List<MyTestDto>>(
  'tests', (a, _) => a.myTests(),
  (l) => [for (final r in l) r.toJson()], (j) => asJsonList(j, MyTestDto.fromJson),
);

final testSessionsProvider = _cached<List<TestSessionRowDto>>(
  'test-sessions', (a, y) => a.testSessions(y),
  (l) => [for (final r in l) r.toJson()], (j) => asJsonList(j, TestSessionRowDto.fromJson),
);

final reportsProvider = _cached<List<ReportCategoryDto>>(
  'reports', (a, _) => a.reports(),
  (l) => [for (final r in l) r.toJson()], (j) => asJsonList(j, ReportCategoryDto.fromJson),
);

final testThemesProvider = FutureProvider.family<DataResult<List<TestThemeDto>>, String>(
  (ref, id) => ref.watch(localCacheProvider).cached(
    key: 'staff.themes.$id',
    fetch: () => ref.read(staffApiProvider).themes(id),
    toJson: (l) => [for (final r in l) r.toJson()],
    fromJson: (j) => asJsonList(j, TestThemeDto.fromJson),
  ),
);

final themeQuestionsProvider = FutureProvider.family<DataResult<List<TestQuestionDto>>, String>(
  (ref, id) => ref.watch(localCacheProvider).cached(
    key: 'staff.questions.$id',
    fetch: () => ref.read(staffApiProvider).questions(id),
    toJson: (l) => [for (final r in l) r.toJson()],
    fromJson: (j) => asJsonList(j, TestQuestionDto.fromJson),
  ),
);
