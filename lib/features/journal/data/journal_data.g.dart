// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JournalGroupDto _$JournalGroupDtoFromJson(Map<String, dynamic> json) =>
    _JournalGroupDto(
      groupId: json['groupId'] as String,
      groupName: json['groupName'] as String,
      studentsCount: (json['studentsCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$JournalGroupDtoToJson(_JournalGroupDto instance) =>
    <String, dynamic>{
      'groupId': instance.groupId,
      'groupName': instance.groupName,
      'studentsCount': ?instance.studentsCount,
    };

_JournalSubjectDto _$JournalSubjectDtoFromJson(Map<String, dynamic> json) =>
    _JournalSubjectDto(
      subjectId: json['subjectId'] as String,
      subjectName: json['subjectName'] as String,
      groups:
          (json['groups'] as List<dynamic>?)
              ?.map((e) => JournalGroupDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <JournalGroupDto>[],
    );

Map<String, dynamic> _$JournalSubjectDtoToJson(_JournalSubjectDto instance) =>
    <String, dynamic>{
      'subjectId': instance.subjectId,
      'subjectName': instance.subjectName,
      'groups': instance.groups.map((e) => e.toJson()).toList(),
    };

_JournalLessonDto _$JournalLessonDtoFromJson(Map<String, dynamic> json) =>
    _JournalLessonDto(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      topic: json['topic'] as String?,
      lessonType: json['lessonType'] as String?,
    );

Map<String, dynamic> _$JournalLessonDtoToJson(_JournalLessonDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'topic': ?instance.topic,
      'lessonType': ?instance.lessonType,
    };

_JournalStudentDto _$JournalStudentDtoFromJson(Map<String, dynamic> json) =>
    _JournalStudentDto(
      id: json['id'] as String,
      fio: json['fio'] as String,
      marks:
          (json['marks'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      workedOff:
          (json['workedOff'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
    );

Map<String, dynamic> _$JournalStudentDtoToJson(_JournalStudentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fio': instance.fio,
      'marks': instance.marks,
      'workedOff': instance.workedOff,
    };

_JournalDto _$JournalDtoFromJson(Map<String, dynamic> json) => _JournalDto(
  lessons:
      (json['lessons'] as List<dynamic>?)
          ?.map((e) => JournalLessonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <JournalLessonDto>[],
  students:
      (json['students'] as List<dynamic>?)
          ?.map((e) => JournalStudentDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <JournalStudentDto>[],
);

Map<String, dynamic> _$JournalDtoToJson(_JournalDto instance) =>
    <String, dynamic>{
      'lessons': instance.lessons.map((e) => e.toJson()).toList(),
      'students': instance.students.map((e) => e.toJson()).toList(),
    };

_VedomostRowDto _$VedomostRowDtoFromJson(Map<String, dynamic> json) =>
    _VedomostRowDto(
      studentId: json['studentId'] as String,
      studentFio: json['studentFio'] as String,
      mark1: (json['mark1'] as num?)?.toDouble(),
      mark2: (json['mark2'] as num?)?.toDouble(),
      rExam: (json['rExam'] as num?)?.toDouble(),
      ball: (json['ball'] as num?)?.toDouble(),
      estimationName: json['estimationName'] as String?,
      nbDopusk: json['nbDopusk'] as bool? ?? true,
    );

Map<String, dynamic> _$VedomostRowDtoToJson(_VedomostRowDto instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'studentFio': instance.studentFio,
      'mark1': ?instance.mark1,
      'mark2': ?instance.mark2,
      'rExam': ?instance.rExam,
      'ball': ?instance.ball,
      'estimationName': ?instance.estimationName,
      'nbDopusk': instance.nbDopusk,
    };

_VedomostDto _$VedomostDtoFromJson(Map<String, dynamic> json) => _VedomostDto(
  examTypeName: json['examTypeName'] as String?,
  rows:
      (json['rows'] as List<dynamic>?)
          ?.map((e) => VedomostRowDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VedomostRowDto>[],
);

Map<String, dynamic> _$VedomostDtoToJson(_VedomostDto instance) =>
    <String, dynamic>{
      'examTypeName': ?instance.examTypeName,
      'rows': instance.rows.map((e) => e.toJson()).toList(),
    };

_OtrabotkaDto _$OtrabotkaDtoFromJson(Map<String, dynamic> json) =>
    _OtrabotkaDto(
      id: json['id'] as String,
      studentFio: json['studentFio'] as String,
      groupName: json['groupName'] as String,
      subjectName: json['subjectName'] as String,
      missedDate: DateTime.parse(json['missedDate'] as String),
      lessonType: json['lessonType'] as String?,
      status: json['status'] as String? ?? 'pending',
      mark: json['mark'] as String?,
      doneDate: json['doneDate'] == null
          ? null
          : DateTime.parse(json['doneDate'] as String),
    );

Map<String, dynamic> _$OtrabotkaDtoToJson(_OtrabotkaDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentFio': instance.studentFio,
      'groupName': instance.groupName,
      'subjectName': instance.subjectName,
      'missedDate': instance.missedDate.toIso8601String(),
      'lessonType': ?instance.lessonType,
      'status': instance.status,
      'mark': ?instance.mark,
      'doneDate': ?instance.doneDate?.toIso8601String(),
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _JournalApi implements JournalApi {
  _JournalApi(this._dio, {this.baseUrl, this.errorLogger});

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
            '/api/v1/teacher/semesters',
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
  Future<List<JournalSubjectDto>> subjects(String semesterId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'semesterId': semesterId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<JournalSubjectDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/journal/subjects',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<JournalSubjectDto> _value;
    try {
      _value = _result.data!
          .map(
            (dynamic i) =>
                JournalSubjectDto.fromJson(i as Map<String, dynamic>),
          )
          .toList();
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<JournalDto> journal(
    String semesterId,
    String subjectId,
    String groupId,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'semesterId': semesterId,
      r'subjectId': subjectId,
      r'groupId': groupId,
    };
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<JournalDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/journal',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late JournalDto _value;
    try {
      _value = JournalDto.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<VedomostDto> vedomost(
    String semesterId,
    String subjectId,
    String groupId,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'semesterId': semesterId,
      r'subjectId': subjectId,
      r'groupId': groupId,
    };
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<VedomostDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/vedomost',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late VedomostDto _value;
    try {
      _value = VedomostDto.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<List<OtrabotkaDto>> otrabotki() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<List<OtrabotkaDto>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/teacher/otrabotki',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<List<dynamic>>(_options);
    late List<OtrabotkaDto> _value;
    try {
      _value = _result.data!
          .map((dynamic i) => OtrabotkaDto.fromJson(i as Map<String, dynamic>))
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
