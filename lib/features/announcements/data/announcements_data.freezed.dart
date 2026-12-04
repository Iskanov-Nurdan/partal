// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'announcements_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdDto {

 String get id; DateTime get adDateTime; String get adText; String? get fromFio; bool get isImportant;
/// Create a copy of AdDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdDtoCopyWith<AdDto> get copyWith => _$AdDtoCopyWithImpl<AdDto>(this as AdDto, _$identity);

  /// Serializes this AdDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdDto&&(identical(other.id, id) || other.id == id)&&(identical(other.adDateTime, adDateTime) || other.adDateTime == adDateTime)&&(identical(other.adText, adText) || other.adText == adText)&&(identical(other.fromFio, fromFio) || other.fromFio == fromFio)&&(identical(other.isImportant, isImportant) || other.isImportant == isImportant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,adDateTime,adText,fromFio,isImportant);

@override
String toString() {
  return 'AdDto(id: $id, adDateTime: $adDateTime, adText: $adText, fromFio: $fromFio, isImportant: $isImportant)';
}


}

/// @nodoc
abstract mixin class $AdDtoCopyWith<$Res>  {
  factory $AdDtoCopyWith(AdDto value, $Res Function(AdDto) _then) = _$AdDtoCopyWithImpl;
@useResult
$Res call({
 String id, DateTime adDateTime, String adText, String? fromFio, bool isImportant
});




}
/// @nodoc
class _$AdDtoCopyWithImpl<$Res>
    implements $AdDtoCopyWith<$Res> {
  _$AdDtoCopyWithImpl(this._self, this._then);

  final AdDto _self;
  final $Res Function(AdDto) _then;

/// Create a copy of AdDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? adDateTime = null,Object? adText = null,Object? fromFio = freezed,Object? isImportant = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,adDateTime: null == adDateTime ? _self.adDateTime : adDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,adText: null == adText ? _self.adText : adText // ignore: cast_nullable_to_non_nullable
as String,fromFio: freezed == fromFio ? _self.fromFio : fromFio // ignore: cast_nullable_to_non_nullable
as String?,isImportant: null == isImportant ? _self.isImportant : isImportant // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdDto].
extension AdDtoPatterns on AdDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdDto value)  $default,){
final _that = this;
switch (_that) {
case _AdDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime adDateTime,  String adText,  String? fromFio,  bool isImportant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdDto() when $default != null:
return $default(_that.id,_that.adDateTime,_that.adText,_that.fromFio,_that.isImportant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime adDateTime,  String adText,  String? fromFio,  bool isImportant)  $default,) {final _that = this;
switch (_that) {
case _AdDto():
return $default(_that.id,_that.adDateTime,_that.adText,_that.fromFio,_that.isImportant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime adDateTime,  String adText,  String? fromFio,  bool isImportant)?  $default,) {final _that = this;
switch (_that) {
case _AdDto() when $default != null:
return $default(_that.id,_that.adDateTime,_that.adText,_that.fromFio,_that.isImportant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdDto implements AdDto {
  const _AdDto({required this.id, required this.adDateTime, required this.adText, this.fromFio, this.isImportant = false});
  factory _AdDto.fromJson(Map<String, dynamic> json) => _$AdDtoFromJson(json);

@override final  String id;
@override final  DateTime adDateTime;
@override final  String adText;
@override final  String? fromFio;
@override@JsonKey() final  bool isImportant;

/// Create a copy of AdDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdDtoCopyWith<_AdDto> get copyWith => __$AdDtoCopyWithImpl<_AdDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdDto&&(identical(other.id, id) || other.id == id)&&(identical(other.adDateTime, adDateTime) || other.adDateTime == adDateTime)&&(identical(other.adText, adText) || other.adText == adText)&&(identical(other.fromFio, fromFio) || other.fromFio == fromFio)&&(identical(other.isImportant, isImportant) || other.isImportant == isImportant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,adDateTime,adText,fromFio,isImportant);

@override
String toString() {
  return 'AdDto(id: $id, adDateTime: $adDateTime, adText: $adText, fromFio: $fromFio, isImportant: $isImportant)';
}


}

/// @nodoc
abstract mixin class _$AdDtoCopyWith<$Res> implements $AdDtoCopyWith<$Res> {
  factory _$AdDtoCopyWith(_AdDto value, $Res Function(_AdDto) _then) = __$AdDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime adDateTime, String adText, String? fromFio, bool isImportant
});




}
/// @nodoc
class __$AdDtoCopyWithImpl<$Res>
    implements _$AdDtoCopyWith<$Res> {
  __$AdDtoCopyWithImpl(this._self, this._then);

  final _AdDto _self;
  final $Res Function(_AdDto) _then;

/// Create a copy of AdDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? adDateTime = null,Object? adText = null,Object? fromFio = freezed,Object? isImportant = null,}) {
  return _then(_AdDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,adDateTime: null == adDateTime ? _self.adDateTime : adDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,adText: null == adText ? _self.adText : adText // ignore: cast_nullable_to_non_nullable
as String,fromFio: freezed == fromFio ? _self.fromFio : fromFio // ignore: cast_nullable_to_non_nullable
as String?,isImportant: null == isImportant ? _self.isImportant : isImportant // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AdsPageDto {

 List<AdDto> get items; bool get hasMore;
/// Create a copy of AdsPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdsPageDtoCopyWith<AdsPageDto> get copyWith => _$AdsPageDtoCopyWithImpl<AdsPageDto>(this as AdsPageDto, _$identity);

  /// Serializes this AdsPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdsPageDto&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),hasMore);

@override
String toString() {
  return 'AdsPageDto(items: $items, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class $AdsPageDtoCopyWith<$Res>  {
  factory $AdsPageDtoCopyWith(AdsPageDto value, $Res Function(AdsPageDto) _then) = _$AdsPageDtoCopyWithImpl;
@useResult
$Res call({
 List<AdDto> items, bool hasMore
});




}
/// @nodoc
class _$AdsPageDtoCopyWithImpl<$Res>
    implements $AdsPageDtoCopyWith<$Res> {
  _$AdsPageDtoCopyWithImpl(this._self, this._then);

  final AdsPageDto _self;
  final $Res Function(AdsPageDto) _then;

/// Create a copy of AdsPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AdDto>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdsPageDto].
extension AdsPageDtoPatterns on AdsPageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdsPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdsPageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdsPageDto value)  $default,){
final _that = this;
switch (_that) {
case _AdsPageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdsPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdsPageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AdDto> items,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdsPageDto() when $default != null:
return $default(_that.items,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AdDto> items,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _AdsPageDto():
return $default(_that.items,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AdDto> items,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _AdsPageDto() when $default != null:
return $default(_that.items,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdsPageDto implements AdsPageDto {
  const _AdsPageDto({final  List<AdDto> items = const <AdDto>[], this.hasMore = false}): _items = items;
  factory _AdsPageDto.fromJson(Map<String, dynamic> json) => _$AdsPageDtoFromJson(json);

 final  List<AdDto> _items;
@override@JsonKey() List<AdDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool hasMore;

/// Create a copy of AdsPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdsPageDtoCopyWith<_AdsPageDto> get copyWith => __$AdsPageDtoCopyWithImpl<_AdsPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdsPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdsPageDto&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore);

@override
String toString() {
  return 'AdsPageDto(items: $items, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$AdsPageDtoCopyWith<$Res> implements $AdsPageDtoCopyWith<$Res> {
  factory _$AdsPageDtoCopyWith(_AdsPageDto value, $Res Function(_AdsPageDto) _then) = __$AdsPageDtoCopyWithImpl;
@override @useResult
$Res call({
 List<AdDto> items, bool hasMore
});




}
/// @nodoc
class __$AdsPageDtoCopyWithImpl<$Res>
    implements _$AdsPageDtoCopyWith<$Res> {
  __$AdsPageDtoCopyWithImpl(this._self, this._then);

  final _AdsPageDto _self;
  final $Res Function(_AdsPageDto) _then;

/// Create a copy of AdsPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,}) {
  return _then(_AdsPageDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AdDto>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
