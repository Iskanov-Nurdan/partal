// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contract_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentDto {

 DateTime get date; double get sum; String? get docNumber; String? get purpose;
/// Create a copy of PaymentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentDtoCopyWith<PaymentDto> get copyWith => _$PaymentDtoCopyWithImpl<PaymentDto>(this as PaymentDto, _$identity);

  /// Serializes this PaymentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentDto&&(identical(other.date, date) || other.date == date)&&(identical(other.sum, sum) || other.sum == sum)&&(identical(other.docNumber, docNumber) || other.docNumber == docNumber)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,sum,docNumber,purpose);

@override
String toString() {
  return 'PaymentDto(date: $date, sum: $sum, docNumber: $docNumber, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class $PaymentDtoCopyWith<$Res>  {
  factory $PaymentDtoCopyWith(PaymentDto value, $Res Function(PaymentDto) _then) = _$PaymentDtoCopyWithImpl;
@useResult
$Res call({
 DateTime date, double sum, String? docNumber, String? purpose
});




}
/// @nodoc
class _$PaymentDtoCopyWithImpl<$Res>
    implements $PaymentDtoCopyWith<$Res> {
  _$PaymentDtoCopyWithImpl(this._self, this._then);

  final PaymentDto _self;
  final $Res Function(PaymentDto) _then;

/// Create a copy of PaymentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? sum = null,Object? docNumber = freezed,Object? purpose = freezed,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,sum: null == sum ? _self.sum : sum // ignore: cast_nullable_to_non_nullable
as double,docNumber: freezed == docNumber ? _self.docNumber : docNumber // ignore: cast_nullable_to_non_nullable
as String?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentDto].
extension PaymentDtoPatterns on PaymentDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentDto value)  $default,){
final _that = this;
switch (_that) {
case _PaymentDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentDto value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  double sum,  String? docNumber,  String? purpose)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentDto() when $default != null:
return $default(_that.date,_that.sum,_that.docNumber,_that.purpose);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  double sum,  String? docNumber,  String? purpose)  $default,) {final _that = this;
switch (_that) {
case _PaymentDto():
return $default(_that.date,_that.sum,_that.docNumber,_that.purpose);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  double sum,  String? docNumber,  String? purpose)?  $default,) {final _that = this;
switch (_that) {
case _PaymentDto() when $default != null:
return $default(_that.date,_that.sum,_that.docNumber,_that.purpose);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentDto implements PaymentDto {
  const _PaymentDto({required this.date, required this.sum, this.docNumber, this.purpose});
  factory _PaymentDto.fromJson(Map<String, dynamic> json) => _$PaymentDtoFromJson(json);

@override final  DateTime date;
@override final  double sum;
@override final  String? docNumber;
@override final  String? purpose;

/// Create a copy of PaymentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentDtoCopyWith<_PaymentDto> get copyWith => __$PaymentDtoCopyWithImpl<_PaymentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentDto&&(identical(other.date, date) || other.date == date)&&(identical(other.sum, sum) || other.sum == sum)&&(identical(other.docNumber, docNumber) || other.docNumber == docNumber)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,sum,docNumber,purpose);

@override
String toString() {
  return 'PaymentDto(date: $date, sum: $sum, docNumber: $docNumber, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class _$PaymentDtoCopyWith<$Res> implements $PaymentDtoCopyWith<$Res> {
  factory _$PaymentDtoCopyWith(_PaymentDto value, $Res Function(_PaymentDto) _then) = __$PaymentDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, double sum, String? docNumber, String? purpose
});




}
/// @nodoc
class __$PaymentDtoCopyWithImpl<$Res>
    implements _$PaymentDtoCopyWith<$Res> {
  __$PaymentDtoCopyWithImpl(this._self, this._then);

  final _PaymentDto _self;
  final $Res Function(_PaymentDto) _then;

/// Create a copy of PaymentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? sum = null,Object? docNumber = freezed,Object? purpose = freezed,}) {
  return _then(_PaymentDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,sum: null == sum ? _self.sum : sum // ignore: cast_nullable_to_non_nullable
as double,docNumber: freezed == docNumber ? _self.docNumber : docNumber // ignore: cast_nullable_to_non_nullable
as String?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ContractDto {

 double get contractSum; double get paySum; double get ostatok; String? get contractNumber; String? get academicYear; List<PaymentDto> get payments;
/// Create a copy of ContractDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContractDtoCopyWith<ContractDto> get copyWith => _$ContractDtoCopyWithImpl<ContractDto>(this as ContractDto, _$identity);

  /// Serializes this ContractDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContractDto&&(identical(other.contractSum, contractSum) || other.contractSum == contractSum)&&(identical(other.paySum, paySum) || other.paySum == paySum)&&(identical(other.ostatok, ostatok) || other.ostatok == ostatok)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.academicYear, academicYear) || other.academicYear == academicYear)&&const DeepCollectionEquality().equals(other.payments, payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contractSum,paySum,ostatok,contractNumber,academicYear,const DeepCollectionEquality().hash(payments));

@override
String toString() {
  return 'ContractDto(contractSum: $contractSum, paySum: $paySum, ostatok: $ostatok, contractNumber: $contractNumber, academicYear: $academicYear, payments: $payments)';
}


}

/// @nodoc
abstract mixin class $ContractDtoCopyWith<$Res>  {
  factory $ContractDtoCopyWith(ContractDto value, $Res Function(ContractDto) _then) = _$ContractDtoCopyWithImpl;
@useResult
$Res call({
 double contractSum, double paySum, double ostatok, String? contractNumber, String? academicYear, List<PaymentDto> payments
});




}
/// @nodoc
class _$ContractDtoCopyWithImpl<$Res>
    implements $ContractDtoCopyWith<$Res> {
  _$ContractDtoCopyWithImpl(this._self, this._then);

  final ContractDto _self;
  final $Res Function(ContractDto) _then;

/// Create a copy of ContractDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contractSum = null,Object? paySum = null,Object? ostatok = null,Object? contractNumber = freezed,Object? academicYear = freezed,Object? payments = null,}) {
  return _then(_self.copyWith(
contractSum: null == contractSum ? _self.contractSum : contractSum // ignore: cast_nullable_to_non_nullable
as double,paySum: null == paySum ? _self.paySum : paySum // ignore: cast_nullable_to_non_nullable
as double,ostatok: null == ostatok ? _self.ostatok : ostatok // ignore: cast_nullable_to_non_nullable
as double,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,academicYear: freezed == academicYear ? _self.academicYear : academicYear // ignore: cast_nullable_to_non_nullable
as String?,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContractDto].
extension ContractDtoPatterns on ContractDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContractDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContractDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContractDto value)  $default,){
final _that = this;
switch (_that) {
case _ContractDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContractDto value)?  $default,){
final _that = this;
switch (_that) {
case _ContractDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double contractSum,  double paySum,  double ostatok,  String? contractNumber,  String? academicYear,  List<PaymentDto> payments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContractDto() when $default != null:
return $default(_that.contractSum,_that.paySum,_that.ostatok,_that.contractNumber,_that.academicYear,_that.payments);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double contractSum,  double paySum,  double ostatok,  String? contractNumber,  String? academicYear,  List<PaymentDto> payments)  $default,) {final _that = this;
switch (_that) {
case _ContractDto():
return $default(_that.contractSum,_that.paySum,_that.ostatok,_that.contractNumber,_that.academicYear,_that.payments);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double contractSum,  double paySum,  double ostatok,  String? contractNumber,  String? academicYear,  List<PaymentDto> payments)?  $default,) {final _that = this;
switch (_that) {
case _ContractDto() when $default != null:
return $default(_that.contractSum,_that.paySum,_that.ostatok,_that.contractNumber,_that.academicYear,_that.payments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContractDto extends ContractDto {
  const _ContractDto({required this.contractSum, required this.paySum, required this.ostatok, this.contractNumber, this.academicYear, final  List<PaymentDto> payments = const <PaymentDto>[]}): _payments = payments,super._();
  factory _ContractDto.fromJson(Map<String, dynamic> json) => _$ContractDtoFromJson(json);

@override final  double contractSum;
@override final  double paySum;
@override final  double ostatok;
@override final  String? contractNumber;
@override final  String? academicYear;
 final  List<PaymentDto> _payments;
@override@JsonKey() List<PaymentDto> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}


/// Create a copy of ContractDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContractDtoCopyWith<_ContractDto> get copyWith => __$ContractDtoCopyWithImpl<_ContractDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContractDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContractDto&&(identical(other.contractSum, contractSum) || other.contractSum == contractSum)&&(identical(other.paySum, paySum) || other.paySum == paySum)&&(identical(other.ostatok, ostatok) || other.ostatok == ostatok)&&(identical(other.contractNumber, contractNumber) || other.contractNumber == contractNumber)&&(identical(other.academicYear, academicYear) || other.academicYear == academicYear)&&const DeepCollectionEquality().equals(other._payments, _payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,contractSum,paySum,ostatok,contractNumber,academicYear,const DeepCollectionEquality().hash(_payments));

@override
String toString() {
  return 'ContractDto(contractSum: $contractSum, paySum: $paySum, ostatok: $ostatok, contractNumber: $contractNumber, academicYear: $academicYear, payments: $payments)';
}


}

/// @nodoc
abstract mixin class _$ContractDtoCopyWith<$Res> implements $ContractDtoCopyWith<$Res> {
  factory _$ContractDtoCopyWith(_ContractDto value, $Res Function(_ContractDto) _then) = __$ContractDtoCopyWithImpl;
@override @useResult
$Res call({
 double contractSum, double paySum, double ostatok, String? contractNumber, String? academicYear, List<PaymentDto> payments
});




}
/// @nodoc
class __$ContractDtoCopyWithImpl<$Res>
    implements _$ContractDtoCopyWith<$Res> {
  __$ContractDtoCopyWithImpl(this._self, this._then);

  final _ContractDto _self;
  final $Res Function(_ContractDto) _then;

/// Create a copy of ContractDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contractSum = null,Object? paySum = null,Object? ostatok = null,Object? contractNumber = freezed,Object? academicYear = freezed,Object? payments = null,}) {
  return _then(_ContractDto(
contractSum: null == contractSum ? _self.contractSum : contractSum // ignore: cast_nullable_to_non_nullable
as double,paySum: null == paySum ? _self.paySum : paySum // ignore: cast_nullable_to_non_nullable
as double,ostatok: null == ostatok ? _self.ostatok : ostatok // ignore: cast_nullable_to_non_nullable
as double,contractNumber: freezed == contractNumber ? _self.contractNumber : contractNumber // ignore: cast_nullable_to_non_nullable
as String?,academicYear: freezed == academicYear ? _self.academicYear : academicYear // ignore: cast_nullable_to_non_nullable
as String?,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentDto>,
  ));
}


}

// dart format on
