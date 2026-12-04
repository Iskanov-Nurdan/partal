// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentDto _$PaymentDtoFromJson(Map<String, dynamic> json) => _PaymentDto(
  date: DateTime.parse(json['date'] as String),
  sum: (json['sum'] as num).toDouble(),
  docNumber: json['docNumber'] as String?,
  purpose: json['purpose'] as String?,
);

Map<String, dynamic> _$PaymentDtoToJson(_PaymentDto instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'sum': instance.sum,
      'docNumber': ?instance.docNumber,
      'purpose': ?instance.purpose,
    };

_ContractDto _$ContractDtoFromJson(Map<String, dynamic> json) => _ContractDto(
  contractSum: (json['contractSum'] as num).toDouble(),
  paySum: (json['paySum'] as num).toDouble(),
  ostatok: (json['ostatok'] as num).toDouble(),
  contractNumber: json['contractNumber'] as String?,
  academicYear: json['academicYear'] as String?,
  payments:
      (json['payments'] as List<dynamic>?)
          ?.map((e) => PaymentDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PaymentDto>[],
);

Map<String, dynamic> _$ContractDtoToJson(_ContractDto instance) =>
    <String, dynamic>{
      'contractSum': instance.contractSum,
      'paySum': instance.paySum,
      'ostatok': instance.ostatok,
      'contractNumber': ?instance.contractNumber,
      'academicYear': ?instance.academicYear,
      'payments': instance.payments.map((e) => e.toJson()).toList(),
    };

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _ContractApi implements ContractApi {
  _ContractApi(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<ContractDto> contract() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ContractDto>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/api/v1/student/contract',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ContractDto _value;
    try {
      _value = ContractDto.fromJson(_result.data!);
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
