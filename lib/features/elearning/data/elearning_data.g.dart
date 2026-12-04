// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'elearning_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubjectDto _$SubjectDtoFromJson(Map<String, dynamic> json) => _SubjectDto(
  id: json['id'] as String,
  subjectName: json['subjectName'] as String,
  teacherFio: json['teacherFio'] as String?,
  materialsCount: (json['materialsCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$SubjectDtoToJson(_SubjectDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subjectName': instance.subjectName,
      'teacherFio': ?instance.teacherFio,
      'materialsCount': ?instance.materialsCount,
    };

_MaterialDto _$MaterialDtoFromJson(Map<String, dynamic> json) => _MaterialDto(
  id: json['id'] as String,
  title: json['title'] as String,
  fileName: json['fileName'] as String?,
  fileType: json['fileType'] as String?,
  fileSize: (json['fileSize'] as num?)?.toInt(),
  url: json['url'] as String?,
  addedAt: json['addedAt'] == null
      ? null
      : DateTime.parse(json['addedAt'] as String),
);

Map<String, dynamic> _$MaterialDtoToJson(_MaterialDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'fileName': ?instance.fileName,
      'fileType': ?instance.fileType,
      'fileSize': ?instance.fileSize,
      'url': ?instance.url,
      'addedAt': ?instance.addedAt?.toIso8601String(),
    };

_TestSessionDto _$TestSessionDtoFromJson(Map<String, dynamic> json) =>
    _TestSessionDto(
      id: json['id'] as String,
      title: json['title'] as String,
      subjectName: json['subjectName'] as String?,
      startAt: json['startAt'] == null
          ? null
          : DateTime.parse(json['startAt'] as String),
      endAt: json['endAt'] == null
          ? null
          : DateTime.parse(json['endAt'] as String),
      durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
      questionsCount: (json['questionsCount'] as num?)?.toInt(),
      status: json['status'] as String?,
      score: (json['score'] as num?)?.toDouble(),
      maxScore: (json['maxScore'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TestSessionDtoToJson(_TestSessionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subjectName': ?instance.subjectName,
      'startAt': ?instance.startAt?.toIso8601String(),
      'endAt': ?instance.endAt?.toIso8601String(),
      'durationMinutes': ?instance.durationMinutes,
      'questionsCount': ?instance.questionsCount,
      'status': ?instance.status,
      'score': ?instance.score,
      'maxScore': ?instance.maxScore,
    };

_ResourceGroupDto _$ResourceGroupDtoFromJson(Map<String, dynamic> json) =>
    _ResourceGroupDto(
      subjectName: json['subjectName'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => MaterialDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MaterialDto>[],
    );

Map<String, dynamic> _$ResourceGroupDtoToJson(_ResourceGroupDto instance) =>
    <String, dynamic>{
      'subjectName': instance.subjectName,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _ElearningApi implements ElearningApi {
  _ElearningApi(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<List<SubjectDto>> subjects() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<SubjectDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/subjects',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<SubjectDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => SubjectDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<MaterialDto>> materials(String subjectId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<MaterialDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/subjects/${subjectId}/materials',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<MaterialDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => MaterialDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<TestSessionDto>> tests() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<TestSessionDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/tests',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<TestSessionDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) => TestSessionDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<ResourceGroupDto>> resources() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<ResourceGroupDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/resources',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<ResourceGroupDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) => ResourceGroupDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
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
