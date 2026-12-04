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

part 'contract_data.freezed.dart';
part 'contract_data.g.dart';

/// Платёж (get-student-payment-list).
@freezed
abstract class PaymentDto with _$PaymentDto {
  const factory PaymentDto({
    required DateTime date,
    required double sum,
    String? docNumber,
    String? purpose,
  }) = _PaymentDto;

  factory PaymentDto.fromJson(Map<String, dynamic> json) =>
      _$PaymentDtoFromJson(json);
}

/// Контракт студента (get-student-contract): ContractSum, PaySum, Ostatok.
/// Прокси добавляет к нему список платежей.
@freezed
abstract class ContractDto with _$ContractDto {
  const ContractDto._();

  const factory ContractDto({
    required double contractSum,
    required double paySum,
    required double ostatok,
    String? contractNumber,
    String? academicYear,
    @Default(<PaymentDto>[]) List<PaymentDto> payments,
  }) = _ContractDto;

  factory ContractDto.fromJson(Map<String, dynamic> json) =>
      _$ContractDtoFromJson(json);

  /// Доля оплаченного.
  double get paidRatio =>
      contractSum <= 0 ? 0 : (paySum / contractSum).clamp(0.0, 1.0);

  bool get isPaid => ostatok <= 0;

  /// Платежи от новых к старым.
  List<PaymentDto> get history =>
      [...payments]..sort((a, b) => b.date.compareTo(a.date));
}

@RestApi()
abstract class ContractApi {
  factory ContractApi(Dio dio, {String? baseUrl}) = _ContractApi;

  @GET(ApiEndpoints.contract)
  Future<ContractDto> contract();
}

class MockContractApi implements ContractApi {
  @override
  Future<ContractDto> contract() async {
    await mockDelay();
    return ContractDto(
      contractSum: 68000,
      paySum: 45000,
      ostatok: 23000,
      contractNumber: '№ 2023/ПИ-412',
      academicYear: '2026–2027',
      payments: [
        PaymentDto(
          date: DateTime(2026, 8, 25),
          sum: 25000,
          docNumber: 'ПП-118734',
          purpose: 'Оплата за обучение, 1-я часть',
        ),
        PaymentDto(
          date: DateTime(2026, 10, 14),
          sum: 20000,
          docNumber: 'ПП-121905',
          purpose: 'Оплата за обучение, 2-я часть',
        ),
      ],
    );
  }
}

final contractApiProvider = Provider<ContractApi>(
  (ref) => AppConfig.useMock
      ? MockContractApi()
      : ContractApi(ref.watch(dioProvider)),
);

final contractProvider = FutureProvider<DataResult<ContractDto>>(
  (ref) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'student.contract',
        fetch: ref.watch(contractApiProvider).contract,
        toJson: (d) => d.toJson(),
        fromJson: (j) => ContractDto.fromJson(asJsonMap(j)),
      ),
);
