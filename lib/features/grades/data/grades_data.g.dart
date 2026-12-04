// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grades_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SemesterDto _$SemesterDtoFromJson(Map<String, dynamic> json) => _SemesterDto(
  id: json['id'] as String,
  name: json['name'] as String,
  isCurrent: json['isCurrent'] as bool? ?? false,
);

Map<String, dynamic> _$SemesterDtoToJson(_SemesterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isCurrent': instance.isCurrent,
    };

_MarkDto _$MarkDtoFromJson(Map<String, dynamic> json) => _MarkDto(
  subjectName: json['subjectName'] as String,
  examTypeName: json['examTypeName'] as String?,
  mark1: (json['mark1'] as num?)?.toDouble(),
  mark2: (json['mark2'] as num?)?.toDouble(),
  rExam: (json['rExam'] as num?)?.toDouble(),
  ball: (json['ball'] as num?)?.toDouble(),
  estimationName: json['estimationName'] as String?,
  nbDopusk: json['nbDopusk'] as bool? ?? true,
);

Map<String, dynamic> _$MarkDtoToJson(_MarkDto instance) => <String, dynamic>{
  'subjectName': instance.subjectName,
  'examTypeName': ?instance.examTypeName,
  'mark1': ?instance.mark1,
  'mark2': ?instance.mark2,
  'rExam': ?instance.rExam,
  'ball': ?instance.ball,
  'estimationName': ?instance.estimationName,
  'nbDopusk': instance.nbDopusk,
};

_ElbookDto _$ElbookDtoFromJson(Map<String, dynamic> json) => _ElbookDto(
  markMagList:
      (json['markMagList'] as List<dynamic>?)
          ?.map((e) => MarkDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MarkDto>[],
);

Map<String, dynamic> _$ElbookDtoToJson(_ElbookDto instance) =>
    <String, dynamic>{
      'markMagList': instance.markMagList.map((e) => e.toJson()).toList(),
    };

_DopuskDto _$DopuskDtoFromJson(Map<String, dynamic> json) => _DopuskDto(
  dopusk: json['dopusk'] as bool,
  academDopusk: json['academDopusk'] as bool,
  contractDopusk: json['contractDopusk'] as bool,
  msg: json['msg'] as String?,
  subjects:
      (json['subjects'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$DopuskDtoToJson(_DopuskDto instance) =>
    <String, dynamic>{
      'dopusk': instance.dopusk,
      'academDopusk': instance.academDopusk,
      'contractDopusk': instance.contractDopusk,
      'msg': ?instance.msg,
      'subjects': instance.subjects,
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _GradesApi implements GradesApi {
  _GradesApi(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<List<SemesterDto>> semesters() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<SemesterDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/semesters',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<SemesterDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => SemesterDto.fromJson(i as Map<String, dynamic>))
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ElbookDto> elbook(String semesterId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'semesterId': semesterId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ElbookDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/elbook',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ElbookDto _value;
    try {
      _value = ElbookDto.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<DopuskDto> dopusk() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<DopuskDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/dopusk',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late DopuskDto _value;
    try {
      _value = DopuskDto.fromJson(_result.data!);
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
