// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directory_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroupTeacherDto _$GroupTeacherDtoFromJson(Map<String, dynamic> json) =>
    _GroupTeacherDto(
      employeeFio: json['employeeFio'] as String,
      subjectName: json['subjectName'] as String,
      examTypeName: json['examTypeName'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$GroupTeacherDtoToJson(_GroupTeacherDto instance) =>
    <String, dynamic>{
      'employeeFio': instance.employeeFio,
      'subjectName': instance.subjectName,
      'examTypeName': ?instance.examTypeName,
      'email': ?instance.email,
      'phone': ?instance.phone,
    };

_ClassmateDto _$ClassmateDtoFromJson(Map<String, dynamic> json) =>
    _ClassmateDto(
      studentId: json['studentId'] as String,
      studentFio: json['studentFio'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      photoUrl: json['photoUrl'] as String?,
    );

Map<String, dynamic> _$ClassmateDtoToJson(_ClassmateDto instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'studentFio': instance.studentFio,
      'email': ?instance.email,
      'phone': ?instance.phone,
      'photoUrl': ?instance.photoUrl,
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _DirectoryApi implements DirectoryApi {
  _DirectoryApi(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<List<GroupTeacherDto>> teachers() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<GroupTeacherDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/teachers',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<GroupTeacherDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) => GroupTeacherDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<ClassmateDto>> groupmates() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<ClassmateDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/group',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<ClassmateDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => ClassmateDto.fromJson(i as Map<String, dynamic>))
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
