// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CriteriaItemDto _$CriteriaItemDtoFromJson(Map<String, dynamic> json) =>
    _CriteriaItemDto(
      id: json['id'] as String,
      itemName: json['itemName'] as String,
      itemType: (json['itemType'] as num?)?.toInt(),
      coef: (json['coef'] as num?)?.toDouble(),
      maxItemNumber: (json['maxItemNumber'] as num?)?.toInt(),
      checked: json['checked'] as bool? ?? false,
      itemNumber: (json['itemNumber'] as num?)?.toInt(),
      itemVariantName: json['itemVariantName'] as String?,
      note: json['note'] as String?,
      fileUploadable: json['fileUploadable'] as bool? ?? false,
      mustUploadFile: json['mustUploadFile'] as bool? ?? false,
      itemVariantId: json['itemVariantId'] as String?,
    );

Map<String, dynamic> _$CriteriaItemDtoToJson(_CriteriaItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemName': instance.itemName,
      'itemType': ?instance.itemType,
      'coef': ?instance.coef,
      'maxItemNumber': ?instance.maxItemNumber,
      'checked': instance.checked,
      'itemNumber': ?instance.itemNumber,
      'itemVariantName': ?instance.itemVariantName,
      'note': ?instance.note,
      'fileUploadable': instance.fileUploadable,
      'mustUploadFile': instance.mustUploadFile,
      'itemVariantId': ?instance.itemVariantId,
    };

_CriteriaCategoryDto _$CriteriaCategoryDtoFromJson(Map<String, dynamic> json) =>
    _CriteriaCategoryDto(
      categoryName: json['categoryName'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => CriteriaItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CriteriaItemDto>[],
    );

Map<String, dynamic> _$CriteriaCategoryDtoToJson(
  _CriteriaCategoryDto instance,
) => <String, dynamic>{
  'categoryName': instance.categoryName,
  'items': instance.items.map((e) => e.toJson()).toList(),
};

_StaffCriteriaDto _$StaffCriteriaDtoFromJson(Map<String, dynamic> json) =>
    _StaffCriteriaDto(
      occupationCategoryName: json['occupationCategoryName'] as String?,
      totalBall: (json['totalBall'] as num?)?.toDouble(),
      additionalBall: (json['additionalBall'] as num?)?.toDouble(),
      approved: json['approved'] as bool? ?? false,
      permissionAllowed: json['permissionAllowed'] as bool? ?? true,
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map(
                (e) => CriteriaCategoryDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CriteriaCategoryDto>[],
    );

Map<String, dynamic> _$StaffCriteriaDtoToJson(_StaffCriteriaDto instance) =>
    <String, dynamic>{
      'occupationCategoryName': ?instance.occupationCategoryName,
      'totalBall': ?instance.totalBall,
      'additionalBall': ?instance.additionalBall,
      'approved': instance.approved,
      'permissionAllowed': instance.permissionAllowed,
      'categories': instance.categories.map((e) => e.toJson()).toList(),
    };

_RatingRowDto _$RatingRowDtoFromJson(Map<String, dynamic> json) =>
    _RatingRowDto(
      id: json['id'] as String,
      employeeFio: json['employeeFio'] as String?,
      departmentName: json['departmentName'] as String?,
      occupationName: json['occupationName'] as String?,
      totalBall: (json['totalBall'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$RatingRowDtoToJson(_RatingRowDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeFio': ?instance.employeeFio,
      'departmentName': ?instance.departmentName,
      'occupationName': ?instance.occupationName,
      'totalBall': ?instance.totalBall,
    };

_MyTestDto _$MyTestDtoFromJson(Map<String, dynamic> json) => _MyTestDto(
  id: json['id'] as String,
  testName: json['testName'] as String,
  note: json['note'] as String?,
  createDateTime: json['createDateTime'] == null
      ? null
      : DateTime.parse(json['createDateTime'] as String),
  inArchive: json['inArchive'] as bool? ?? false,
);

Map<String, dynamic> _$MyTestDtoToJson(_MyTestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'testName': instance.testName,
      'note': ?instance.note,
      'createDateTime': ?instance.createDateTime?.toIso8601String(),
      'inArchive': instance.inArchive,
    };

_TestThemeDto _$TestThemeDtoFromJson(Map<String, dynamic> json) =>
    _TestThemeDto(
      id: json['id'] as String,
      themeName: json['themeName'] as String,
      questionsCount: (json['questionsCount'] as num?)?.toInt(),
      inArchive: json['inArchive'] as bool? ?? false,
    );

Map<String, dynamic> _$TestThemeDtoToJson(_TestThemeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'themeName': instance.themeName,
      'questionsCount': ?instance.questionsCount,
      'inArchive': instance.inArchive,
    };

_TestQuestionDto _$TestQuestionDtoFromJson(Map<String, dynamic> json) =>
    _TestQuestionDto(
      id: json['id'] as String,
      question: json['question'] as String,
      answer1: json['answer1'] as String?,
      answer2: json['answer2'] as String?,
      answer3: json['answer3'] as String?,
      answer4: json['answer4'] as String?,
      answer5: json['answer5'] as String?,
      answer6: json['answer6'] as String?,
      rightAnswerNumber: (json['rightAnswerNumber'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TestQuestionDtoToJson(_TestQuestionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question': instance.question,
      'answer1': ?instance.answer1,
      'answer2': ?instance.answer2,
      'answer3': ?instance.answer3,
      'answer4': ?instance.answer4,
      'answer5': ?instance.answer5,
      'answer6': ?instance.answer6,
      'rightAnswerNumber': ?instance.rightAnswerNumber,
    };

_TestSessionRowDto _$TestSessionRowDtoFromJson(Map<String, dynamic> json) =>
    _TestSessionRowDto(
      id: json['id'] as String,
      testName: json['testName'] as String,
      subjectName: json['subjectName'] as String?,
      groupName: json['groupName'] as String?,
      semesterByRateName: json['semesterByRateName'] as String?,
      startDateTime: json['startDateTime'] == null
          ? null
          : DateTime.parse(json['startDateTime'] as String),
      endDateTime: json['endDateTime'] == null
          ? null
          : DateTime.parse(json['endDateTime'] as String),
    );

Map<String, dynamic> _$TestSessionRowDtoToJson(_TestSessionRowDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'testName': instance.testName,
      'subjectName': ?instance.subjectName,
      'groupName': ?instance.groupName,
      'semesterByRateName': ?instance.semesterByRateName,
      'startDateTime': ?instance.startDateTime?.toIso8601String(),
      'endDateTime': ?instance.endDateTime?.toIso8601String(),
    };

_ReportDto _$ReportDtoFromJson(Map<String, dynamic> json) => _ReportDto(
  id: json['id'] as String,
  reportName: json['reportName'] as String,
  fullReportLink: json['fullReportLink'] as String?,
  isFavorite: json['isFavorite'] as bool? ?? false,
);

Map<String, dynamic> _$ReportDtoToJson(_ReportDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reportName': instance.reportName,
      'fullReportLink': ?instance.fullReportLink,
      'isFavorite': instance.isFavorite,
    };

_ReportCategoryDto _$ReportCategoryDtoFromJson(Map<String, dynamic> json) =>
    _ReportCategoryDto(
      reportCategoryName: json['reportCategoryName'] as String,
      reports:
          (json['reports'] as List<dynamic>?)
              ?.map((e) => ReportDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ReportDto>[],
    );

Map<String, dynamic> _$ReportCategoryDtoToJson(_ReportCategoryDto instance) =>
    <String, dynamic>{
      'reportCategoryName': instance.reportCategoryName,
      'reports': instance.reports.map((e) => e.toJson()).toList(),
    };

_ItemVariantDto _$ItemVariantDtoFromJson(Map<String, dynamic> json) =>
    _ItemVariantDto(
      id: json['id'] as String,
      itemVariantName: json['itemVariantName'] as String,
      itemType: (json['itemType'] as num?)?.toInt(),
      maxItemNumber: (json['maxItemNumber'] as num?)?.toInt(),
      coef: (json['coef'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ItemVariantDtoToJson(_ItemVariantDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemVariantName': instance.itemVariantName,
      'itemType': ?instance.itemType,
      'maxItemNumber': ?instance.maxItemNumber,
      'coef': ?instance.coef,
    };

_UrlLinkDto _$UrlLinkDtoFromJson(Map<String, dynamic> json) => _UrlLinkDto(
  id: json['id'] as String,
  urlTitle: json['urlTitle'] as String,
  urlLink: json['urlLink'] as String,
);

Map<String, dynamic> _$UrlLinkDtoToJson(_UrlLinkDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'urlTitle': instance.urlTitle,
      'urlLink': instance.urlLink,
    };

_ItemFileDto _$ItemFileDtoFromJson(Map<String, dynamic> json) => _ItemFileDto(
  id: json['id'] as String,
  fileTitle: json['fileTitle'] as String,
  fileAuthors: json['fileAuthors'] as String?,
  filePublishedYear: (json['filePublishedYear'] as num?)?.toInt(),
  url: json['url'] as String?,
);

Map<String, dynamic> _$ItemFileDtoToJson(_ItemFileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fileTitle': instance.fileTitle,
      'fileAuthors': ?instance.fileAuthors,
      'filePublishedYear': ?instance.filePublishedYear,
      'url': ?instance.url,
    };

_CriteriaItemRecordDto _$CriteriaItemRecordDtoFromJson(
  Map<String, dynamic> json,
) => _CriteriaItemRecordDto(
  item: CriteriaItemDto.fromJson(json['item'] as Map<String, dynamic>),
  variants:
      (json['variants'] as List<dynamic>?)
          ?.map((e) => ItemVariantDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemVariantDto>[],
  links:
      (json['links'] as List<dynamic>?)
          ?.map((e) => UrlLinkDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <UrlLinkDto>[],
  files:
      (json['files'] as List<dynamic>?)
          ?.map((e) => ItemFileDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemFileDto>[],
);

Map<String, dynamic> _$CriteriaItemRecordDtoToJson(
  _CriteriaItemRecordDto instance,
) => <String, dynamic>{
  'item': instance.item.toJson(),
  'variants': instance.variants.map((e) => e.toJson()).toList(),
  'links': instance.links.map((e) => e.toJson()).toList(),
  'files': instance.files.map((e) => e.toJson()).toList(),
};

_SaveItemDto _$SaveItemDtoFromJson(Map<String, dynamic> json) => _SaveItemDto(
  checked: json['checked'] as bool,
  itemNumber: (json['itemNumber'] as num).toInt(),
  itemVariantId: json['itemVariantId'] as String,
);

Map<String, dynamic> _$SaveItemDtoToJson(_SaveItemDto instance) =>
    <String, dynamic>{
      'checked': instance.checked,
      'itemNumber': instance.itemNumber,
      'itemVariantId': instance.itemVariantId,
    };

_SaveLinkDto _$SaveLinkDtoFromJson(Map<String, dynamic> json) => _SaveLinkDto(
  urlTitle: json['urlTitle'] as String,
  urlLink: json['urlLink'] as String,
);

Map<String, dynamic> _$SaveLinkDtoToJson(_SaveLinkDto instance) =>
    <String, dynamic>{
      'urlTitle': instance.urlTitle,
      'urlLink': instance.urlLink,
    };

_SaveTestDto _$SaveTestDtoFromJson(Map<String, dynamic> json) => _SaveTestDto(
  testName: json['testName'] as String,
  note: json['note'] as String,
  createDateTime: json['createDateTime'] as String,
  inArchive: json['inArchive'] as bool,
);

Map<String, dynamic> _$SaveTestDtoToJson(_SaveTestDto instance) =>
    <String, dynamic>{
      'testName': instance.testName,
      'note': instance.note,
      'createDateTime': instance.createDateTime,
      'inArchive': instance.inArchive,
    };

_SaveThemeDto _$SaveThemeDtoFromJson(Map<String, dynamic> json) =>
    _SaveThemeDto(
      themeName: json['themeName'] as String,
      inArchive: json['inArchive'] as bool,
    );

Map<String, dynamic> _$SaveThemeDtoToJson(_SaveThemeDto instance) =>
    <String, dynamic>{
      'themeName': instance.themeName,
      'inArchive': instance.inArchive,
    };

_SaveQuestionDto _$SaveQuestionDtoFromJson(Map<String, dynamic> json) =>
    _SaveQuestionDto(
      question: json['question'] as String,
      answers: (json['answers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      rightAnswerNumber: (json['rightAnswerNumber'] as num).toInt(),
    );

Map<String, dynamic> _$SaveQuestionDtoToJson(_SaveQuestionDto instance) =>
    <String, dynamic>{
      'question': instance.question,
      'answers': instance.answers,
      'rightAnswerNumber': instance.rightAnswerNumber,
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _StaffApi implements StaffApi {
  _StaffApi(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<StaffCriteriaDto> attestation(String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<StaffCriteriaDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/attestation',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late StaffCriteriaDto _value;
    try {
      _value = StaffCriteriaDto.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<RatingRowDto>> attestationRating(String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<RatingRowDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/attestation/rating',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<RatingRowDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => RatingRowDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<StaffCriteriaDto> science(String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<StaffCriteriaDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/science',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late StaffCriteriaDto _value;
    try {
      _value = StaffCriteriaDto.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<RatingRowDto>> scienceRating(String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<RatingRowDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/science/rating',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<RatingRowDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => RatingRowDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<RatingRowDto>> scienceKafedraRating(String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<RatingRowDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/science/kafedra-rating',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<RatingRowDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => RatingRowDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<MyTestDto>> myTests() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<MyTestDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/tests',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<MyTestDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => MyTestDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<TestThemeDto>> themes(String testId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<TestThemeDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/tests/${testId}/themes',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<TestThemeDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => TestThemeDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<TestQuestionDto>> questions(String themeId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<TestQuestionDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/themes/${themeId}/questions',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<TestQuestionDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) => TestQuestionDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<TestSessionRowDto>> testSessions(String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<TestSessionRowDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/test-sessions',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<TestSessionRowDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) =>
                TestSessionRowDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<ReportCategoryDto>> reports() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<ReportCategoryDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/reports',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<ReportCategoryDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) =>
                ReportCategoryDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<CriteriaItemRecordDto> criteriaItem(
    String kind,
    String itemId,
    String yearId,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<CriteriaItemRecordDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/${kind}/items/${itemId}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late CriteriaItemRecordDto _value;
    try {
      _value = CriteriaItemRecordDto.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<void> saveCriteriaItem(
    String kind,
    String itemId,
    String yearId,
    SaveItemDto body,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/${kind}/items/${itemId}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> addLink(
    String kind,
    String itemId,
    String yearId,
    SaveLinkDto body,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/${kind}/items/${itemId}/links',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> deleteLink(String kind, String linkId, String yearId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'academicYearId': yearId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'DELETE', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/${kind}/links/${linkId}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> saveTest(String id, SaveTestDto body) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/tests/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> deleteTest(String id) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'DELETE', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/tests/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> saveTheme(String testId, String id, SaveThemeDto body) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/tests/${testId}/themes/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> deleteTheme(String testId, String id) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'DELETE', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/tests/${testId}/themes/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> saveQuestion(
    String themeId,
    String id,
    SaveQuestionDto body,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/themes/${themeId}/questions/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> deleteQuestion(String themeId, String id) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'DELETE', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/themes/${themeId}/questions/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
