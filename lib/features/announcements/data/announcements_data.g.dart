// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcements_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdDto _$AdDtoFromJson(Map<String, dynamic> json) => _AdDto(
  id: json['id'] as String,
  adDateTime: DateTime.parse(json['adDateTime'] as String),
  adText: json['adText'] as String,
  fromFio: json['fromFio'] as String?,
  isImportant: json['isImportant'] as bool? ?? false,
);

Map<String, dynamic> _$AdDtoToJson(_AdDto instance) => <String, dynamic>{
  'id': instance.id,
  'adDateTime': instance.adDateTime.toIso8601String(),
  'adText': instance.adText,
  'fromFio': ?instance.fromFio,
  'isImportant': instance.isImportant,
};

_AdsPageDto _$AdsPageDtoFromJson(Map<String, dynamic> json) => _AdsPageDto(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => AdDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AdDto>[],
  hasMore: json['hasMore'] as bool? ?? false,
);

Map<String, dynamic> _$AdsPageDtoToJson(_AdsPageDto instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'hasMore': instance.hasMore,
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _AdsApi implements AdsApi {
  _AdsApi(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<AdsPageDto> page(int page, int size) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'page': page, r'size': size};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<AdsPageDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/ads',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late AdsPageDto _value;
    try {
      _value = AdsPageDto.fromJson(_result.data!);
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
