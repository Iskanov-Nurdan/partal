// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CriteriaItemDto {

 String get id; String get itemName;/// 1 — количественный пункт (вводится N), иначе — отметка.
 int? get itemType; double? get coef; int? get maxItemNumber; bool get checked; int? get itemNumber; String? get itemVariantName; String? get note; bool get fileUploadable;/// MustUploadFile — при отметке обязателен документ или ссылка.
 bool get mustUploadFile; String? get itemVariantId;
/// Create a copy of CriteriaItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CriteriaItemDtoCopyWith<CriteriaItemDto> get copyWith => _$CriteriaItemDtoCopyWithImpl<CriteriaItemDto>(this as CriteriaItemDto, _$identity);

  /// Serializes this CriteriaItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CriteriaItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.coef, coef) || other.coef == coef)&&(identical(other.maxItemNumber, maxItemNumber) || other.maxItemNumber == maxItemNumber)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.itemNumber, itemNumber) || other.itemNumber == itemNumber)&&(identical(other.itemVariantName, itemVariantName) || other.itemVariantName == itemVariantName)&&(identical(other.note, note) || other.note == note)&&(identical(other.fileUploadable, fileUploadable) || other.fileUploadable == fileUploadable)&&(identical(other.mustUploadFile, mustUploadFile) || other.mustUploadFile == mustUploadFile)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemName,itemType,coef,maxItemNumber,checked,itemNumber,itemVariantName,note,fileUploadable,mustUploadFile,itemVariantId);

@override
String toString() {
  return 'CriteriaItemDto(id: $id, itemName: $itemName, itemType: $itemType, coef: $coef, maxItemNumber: $maxItemNumber, checked: $checked, itemNumber: $itemNumber, itemVariantName: $itemVariantName, note: $note, fileUploadable: $fileUploadable, mustUploadFile: $mustUploadFile, itemVariantId: $itemVariantId)';
}


}

/// @nodoc
abstract mixin class $CriteriaItemDtoCopyWith<$Res>  {
  factory $CriteriaItemDtoCopyWith(CriteriaItemDto value, $Res Function(CriteriaItemDto) _then) = _$CriteriaItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String itemName, int? itemType, double? coef, int? maxItemNumber, bool checked, int? itemNumber, String? itemVariantName, String? note, bool fileUploadable, bool mustUploadFile, String? itemVariantId
});




}
/// @nodoc
class _$CriteriaItemDtoCopyWithImpl<$Res>
    implements $CriteriaItemDtoCopyWith<$Res> {
  _$CriteriaItemDtoCopyWithImpl(this._self, this._then);

  final CriteriaItemDto _self;
  final $Res Function(CriteriaItemDto) _then;

/// Create a copy of CriteriaItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemName = null,Object? itemType = freezed,Object? coef = freezed,Object? maxItemNumber = freezed,Object? checked = null,Object? itemNumber = freezed,Object? itemVariantName = freezed,Object? note = freezed,Object? fileUploadable = null,Object? mustUploadFile = null,Object? itemVariantId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as int?,coef: freezed == coef ? _self.coef : coef // ignore: cast_nullable_to_non_nullable
as double?,maxItemNumber: freezed == maxItemNumber ? _self.maxItemNumber : maxItemNumber // ignore: cast_nullable_to_non_nullable
as int?,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,itemNumber: freezed == itemNumber ? _self.itemNumber : itemNumber // ignore: cast_nullable_to_non_nullable
as int?,itemVariantName: freezed == itemVariantName ? _self.itemVariantName : itemVariantName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,fileUploadable: null == fileUploadable ? _self.fileUploadable : fileUploadable // ignore: cast_nullable_to_non_nullable
as bool,mustUploadFile: null == mustUploadFile ? _self.mustUploadFile : mustUploadFile // ignore: cast_nullable_to_non_nullable
as bool,itemVariantId: freezed == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CriteriaItemDto].
extension CriteriaItemDtoPatterns on CriteriaItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CriteriaItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CriteriaItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CriteriaItemDto value)  $default,){
final _that = this;
switch (_that) {
case _CriteriaItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CriteriaItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _CriteriaItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemName,  int? itemType,  double? coef,  int? maxItemNumber,  bool checked,  int? itemNumber,  String? itemVariantName,  String? note,  bool fileUploadable,  bool mustUploadFile,  String? itemVariantId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CriteriaItemDto() when $default != null:
return $default(_that.id,_that.itemName,_that.itemType,_that.coef,_that.maxItemNumber,_that.checked,_that.itemNumber,_that.itemVariantName,_that.note,_that.fileUploadable,_that.mustUploadFile,_that.itemVariantId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemName,  int? itemType,  double? coef,  int? maxItemNumber,  bool checked,  int? itemNumber,  String? itemVariantName,  String? note,  bool fileUploadable,  bool mustUploadFile,  String? itemVariantId)  $default,) {final _that = this;
switch (_that) {
case _CriteriaItemDto():
return $default(_that.id,_that.itemName,_that.itemType,_that.coef,_that.maxItemNumber,_that.checked,_that.itemNumber,_that.itemVariantName,_that.note,_that.fileUploadable,_that.mustUploadFile,_that.itemVariantId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemName,  int? itemType,  double? coef,  int? maxItemNumber,  bool checked,  int? itemNumber,  String? itemVariantName,  String? note,  bool fileUploadable,  bool mustUploadFile,  String? itemVariantId)?  $default,) {final _that = this;
switch (_that) {
case _CriteriaItemDto() when $default != null:
return $default(_that.id,_that.itemName,_that.itemType,_that.coef,_that.maxItemNumber,_that.checked,_that.itemNumber,_that.itemVariantName,_that.note,_that.fileUploadable,_that.mustUploadFile,_that.itemVariantId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CriteriaItemDto implements CriteriaItemDto {
  const _CriteriaItemDto({required this.id, required this.itemName, this.itemType, this.coef, this.maxItemNumber, this.checked = false, this.itemNumber, this.itemVariantName, this.note, this.fileUploadable = false, this.mustUploadFile = false, this.itemVariantId});
  factory _CriteriaItemDto.fromJson(Map<String, dynamic> json) => _$CriteriaItemDtoFromJson(json);

@override final  String id;
@override final  String itemName;
/// 1 — количественный пункт (вводится N), иначе — отметка.
@override final  int? itemType;
@override final  double? coef;
@override final  int? maxItemNumber;
@override@JsonKey() final  bool checked;
@override final  int? itemNumber;
@override final  String? itemVariantName;
@override final  String? note;
@override@JsonKey() final  bool fileUploadable;
/// MustUploadFile — при отметке обязателен документ или ссылка.
@override@JsonKey() final  bool mustUploadFile;
@override final  String? itemVariantId;

/// Create a copy of CriteriaItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CriteriaItemDtoCopyWith<_CriteriaItemDto> get copyWith => __$CriteriaItemDtoCopyWithImpl<_CriteriaItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CriteriaItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CriteriaItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.coef, coef) || other.coef == coef)&&(identical(other.maxItemNumber, maxItemNumber) || other.maxItemNumber == maxItemNumber)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.itemNumber, itemNumber) || other.itemNumber == itemNumber)&&(identical(other.itemVariantName, itemVariantName) || other.itemVariantName == itemVariantName)&&(identical(other.note, note) || other.note == note)&&(identical(other.fileUploadable, fileUploadable) || other.fileUploadable == fileUploadable)&&(identical(other.mustUploadFile, mustUploadFile) || other.mustUploadFile == mustUploadFile)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemName,itemType,coef,maxItemNumber,checked,itemNumber,itemVariantName,note,fileUploadable,mustUploadFile,itemVariantId);

@override
String toString() {
  return 'CriteriaItemDto(id: $id, itemName: $itemName, itemType: $itemType, coef: $coef, maxItemNumber: $maxItemNumber, checked: $checked, itemNumber: $itemNumber, itemVariantName: $itemVariantName, note: $note, fileUploadable: $fileUploadable, mustUploadFile: $mustUploadFile, itemVariantId: $itemVariantId)';
}


}

/// @nodoc
abstract mixin class _$CriteriaItemDtoCopyWith<$Res> implements $CriteriaItemDtoCopyWith<$Res> {
  factory _$CriteriaItemDtoCopyWith(_CriteriaItemDto value, $Res Function(_CriteriaItemDto) _then) = __$CriteriaItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemName, int? itemType, double? coef, int? maxItemNumber, bool checked, int? itemNumber, String? itemVariantName, String? note, bool fileUploadable, bool mustUploadFile, String? itemVariantId
});




}
/// @nodoc
class __$CriteriaItemDtoCopyWithImpl<$Res>
    implements _$CriteriaItemDtoCopyWith<$Res> {
  __$CriteriaItemDtoCopyWithImpl(this._self, this._then);

  final _CriteriaItemDto _self;
  final $Res Function(_CriteriaItemDto) _then;

/// Create a copy of CriteriaItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemName = null,Object? itemType = freezed,Object? coef = freezed,Object? maxItemNumber = freezed,Object? checked = null,Object? itemNumber = freezed,Object? itemVariantName = freezed,Object? note = freezed,Object? fileUploadable = null,Object? mustUploadFile = null,Object? itemVariantId = freezed,}) {
  return _then(_CriteriaItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as int?,coef: freezed == coef ? _self.coef : coef // ignore: cast_nullable_to_non_nullable
as double?,maxItemNumber: freezed == maxItemNumber ? _self.maxItemNumber : maxItemNumber // ignore: cast_nullable_to_non_nullable
as int?,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,itemNumber: freezed == itemNumber ? _self.itemNumber : itemNumber // ignore: cast_nullable_to_non_nullable
as int?,itemVariantName: freezed == itemVariantName ? _self.itemVariantName : itemVariantName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,fileUploadable: null == fileUploadable ? _self.fileUploadable : fileUploadable // ignore: cast_nullable_to_non_nullable
as bool,mustUploadFile: null == mustUploadFile ? _self.mustUploadFile : mustUploadFile // ignore: cast_nullable_to_non_nullable
as bool,itemVariantId: freezed == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CriteriaCategoryDto {

 String get categoryName; List<CriteriaItemDto> get items;
/// Create a copy of CriteriaCategoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CriteriaCategoryDtoCopyWith<CriteriaCategoryDto> get copyWith => _$CriteriaCategoryDtoCopyWithImpl<CriteriaCategoryDto>(this as CriteriaCategoryDto, _$identity);

  /// Serializes this CriteriaCategoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CriteriaCategoryDto&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryName,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'CriteriaCategoryDto(categoryName: $categoryName, items: $items)';
}


}

/// @nodoc
abstract mixin class $CriteriaCategoryDtoCopyWith<$Res>  {
  factory $CriteriaCategoryDtoCopyWith(CriteriaCategoryDto value, $Res Function(CriteriaCategoryDto) _then) = _$CriteriaCategoryDtoCopyWithImpl;
@useResult
$Res call({
 String categoryName, List<CriteriaItemDto> items
});




}
/// @nodoc
class _$CriteriaCategoryDtoCopyWithImpl<$Res>
    implements $CriteriaCategoryDtoCopyWith<$Res> {
  _$CriteriaCategoryDtoCopyWithImpl(this._self, this._then);

  final CriteriaCategoryDto _self;
  final $Res Function(CriteriaCategoryDto) _then;

/// Create a copy of CriteriaCategoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryName = null,Object? items = null,}) {
  return _then(_self.copyWith(
categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CriteriaItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [CriteriaCategoryDto].
extension CriteriaCategoryDtoPatterns on CriteriaCategoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CriteriaCategoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CriteriaCategoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CriteriaCategoryDto value)  $default,){
final _that = this;
switch (_that) {
case _CriteriaCategoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CriteriaCategoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CriteriaCategoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryName,  List<CriteriaItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CriteriaCategoryDto() when $default != null:
return $default(_that.categoryName,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryName,  List<CriteriaItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _CriteriaCategoryDto():
return $default(_that.categoryName,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryName,  List<CriteriaItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _CriteriaCategoryDto() when $default != null:
return $default(_that.categoryName,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CriteriaCategoryDto implements CriteriaCategoryDto {
  const _CriteriaCategoryDto({required this.categoryName, final  List<CriteriaItemDto> items = const <CriteriaItemDto>[]}): _items = items;
  factory _CriteriaCategoryDto.fromJson(Map<String, dynamic> json) => _$CriteriaCategoryDtoFromJson(json);

@override final  String categoryName;
 final  List<CriteriaItemDto> _items;
@override@JsonKey() List<CriteriaItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of CriteriaCategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CriteriaCategoryDtoCopyWith<_CriteriaCategoryDto> get copyWith => __$CriteriaCategoryDtoCopyWithImpl<_CriteriaCategoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CriteriaCategoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CriteriaCategoryDto&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryName,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'CriteriaCategoryDto(categoryName: $categoryName, items: $items)';
}


}

/// @nodoc
abstract mixin class _$CriteriaCategoryDtoCopyWith<$Res> implements $CriteriaCategoryDtoCopyWith<$Res> {
  factory _$CriteriaCategoryDtoCopyWith(_CriteriaCategoryDto value, $Res Function(_CriteriaCategoryDto) _then) = __$CriteriaCategoryDtoCopyWithImpl;
@override @useResult
$Res call({
 String categoryName, List<CriteriaItemDto> items
});




}
/// @nodoc
class __$CriteriaCategoryDtoCopyWithImpl<$Res>
    implements _$CriteriaCategoryDtoCopyWith<$Res> {
  __$CriteriaCategoryDtoCopyWithImpl(this._self, this._then);

  final _CriteriaCategoryDto _self;
  final $Res Function(_CriteriaCategoryDto) _then;

/// Create a copy of CriteriaCategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryName = null,Object? items = null,}) {
  return _then(_CriteriaCategoryDto(
categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CriteriaItemDto>,
  ));
}


}


/// @nodoc
mixin _$StaffCriteriaDto {

/// Data.OccupationCategoryName (только аттестация).
 String? get occupationCategoryName; double? get totalBall; double? get additionalBall;/// Data.Approved — анкета утверждена.
 bool get approved;/// Data.PermissionAllowed — редактирование разрешено.
 bool get permissionAllowed; List<CriteriaCategoryDto> get categories;
/// Create a copy of StaffCriteriaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffCriteriaDtoCopyWith<StaffCriteriaDto> get copyWith => _$StaffCriteriaDtoCopyWithImpl<StaffCriteriaDto>(this as StaffCriteriaDto, _$identity);

  /// Serializes this StaffCriteriaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffCriteriaDto&&(identical(other.occupationCategoryName, occupationCategoryName) || other.occupationCategoryName == occupationCategoryName)&&(identical(other.totalBall, totalBall) || other.totalBall == totalBall)&&(identical(other.additionalBall, additionalBall) || other.additionalBall == additionalBall)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.permissionAllowed, permissionAllowed) || other.permissionAllowed == permissionAllowed)&&const DeepCollectionEquality().equals(other.categories, categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,occupationCategoryName,totalBall,additionalBall,approved,permissionAllowed,const DeepCollectionEquality().hash(categories));

@override
String toString() {
  return 'StaffCriteriaDto(occupationCategoryName: $occupationCategoryName, totalBall: $totalBall, additionalBall: $additionalBall, approved: $approved, permissionAllowed: $permissionAllowed, categories: $categories)';
}


}

/// @nodoc
abstract mixin class $StaffCriteriaDtoCopyWith<$Res>  {
  factory $StaffCriteriaDtoCopyWith(StaffCriteriaDto value, $Res Function(StaffCriteriaDto) _then) = _$StaffCriteriaDtoCopyWithImpl;
@useResult
$Res call({
 String? occupationCategoryName, double? totalBall, double? additionalBall, bool approved, bool permissionAllowed, List<CriteriaCategoryDto> categories
});




}
/// @nodoc
class _$StaffCriteriaDtoCopyWithImpl<$Res>
    implements $StaffCriteriaDtoCopyWith<$Res> {
  _$StaffCriteriaDtoCopyWithImpl(this._self, this._then);

  final StaffCriteriaDto _self;
  final $Res Function(StaffCriteriaDto) _then;

/// Create a copy of StaffCriteriaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? occupationCategoryName = freezed,Object? totalBall = freezed,Object? additionalBall = freezed,Object? approved = null,Object? permissionAllowed = null,Object? categories = null,}) {
  return _then(_self.copyWith(
occupationCategoryName: freezed == occupationCategoryName ? _self.occupationCategoryName : occupationCategoryName // ignore: cast_nullable_to_non_nullable
as String?,totalBall: freezed == totalBall ? _self.totalBall : totalBall // ignore: cast_nullable_to_non_nullable
as double?,additionalBall: freezed == additionalBall ? _self.additionalBall : additionalBall // ignore: cast_nullable_to_non_nullable
as double?,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool,permissionAllowed: null == permissionAllowed ? _self.permissionAllowed : permissionAllowed // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CriteriaCategoryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffCriteriaDto].
extension StaffCriteriaDtoPatterns on StaffCriteriaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffCriteriaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffCriteriaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffCriteriaDto value)  $default,){
final _that = this;
switch (_that) {
case _StaffCriteriaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffCriteriaDto value)?  $default,){
final _that = this;
switch (_that) {
case _StaffCriteriaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? occupationCategoryName,  double? totalBall,  double? additionalBall,  bool approved,  bool permissionAllowed,  List<CriteriaCategoryDto> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffCriteriaDto() when $default != null:
return $default(_that.occupationCategoryName,_that.totalBall,_that.additionalBall,_that.approved,_that.permissionAllowed,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? occupationCategoryName,  double? totalBall,  double? additionalBall,  bool approved,  bool permissionAllowed,  List<CriteriaCategoryDto> categories)  $default,) {final _that = this;
switch (_that) {
case _StaffCriteriaDto():
return $default(_that.occupationCategoryName,_that.totalBall,_that.additionalBall,_that.approved,_that.permissionAllowed,_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? occupationCategoryName,  double? totalBall,  double? additionalBall,  bool approved,  bool permissionAllowed,  List<CriteriaCategoryDto> categories)?  $default,) {final _that = this;
switch (_that) {
case _StaffCriteriaDto() when $default != null:
return $default(_that.occupationCategoryName,_that.totalBall,_that.additionalBall,_that.approved,_that.permissionAllowed,_that.categories);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffCriteriaDto implements StaffCriteriaDto {
  const _StaffCriteriaDto({this.occupationCategoryName, this.totalBall, this.additionalBall, this.approved = false, this.permissionAllowed = true, final  List<CriteriaCategoryDto> categories = const <CriteriaCategoryDto>[]}): _categories = categories;
  factory _StaffCriteriaDto.fromJson(Map<String, dynamic> json) => _$StaffCriteriaDtoFromJson(json);

/// Data.OccupationCategoryName (только аттестация).
@override final  String? occupationCategoryName;
@override final  double? totalBall;
@override final  double? additionalBall;
/// Data.Approved — анкета утверждена.
@override@JsonKey() final  bool approved;
/// Data.PermissionAllowed — редактирование разрешено.
@override@JsonKey() final  bool permissionAllowed;
 final  List<CriteriaCategoryDto> _categories;
@override@JsonKey() List<CriteriaCategoryDto> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of StaffCriteriaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffCriteriaDtoCopyWith<_StaffCriteriaDto> get copyWith => __$StaffCriteriaDtoCopyWithImpl<_StaffCriteriaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffCriteriaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffCriteriaDto&&(identical(other.occupationCategoryName, occupationCategoryName) || other.occupationCategoryName == occupationCategoryName)&&(identical(other.totalBall, totalBall) || other.totalBall == totalBall)&&(identical(other.additionalBall, additionalBall) || other.additionalBall == additionalBall)&&(identical(other.approved, approved) || other.approved == approved)&&(identical(other.permissionAllowed, permissionAllowed) || other.permissionAllowed == permissionAllowed)&&const DeepCollectionEquality().equals(other._categories, _categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,occupationCategoryName,totalBall,additionalBall,approved,permissionAllowed,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'StaffCriteriaDto(occupationCategoryName: $occupationCategoryName, totalBall: $totalBall, additionalBall: $additionalBall, approved: $approved, permissionAllowed: $permissionAllowed, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$StaffCriteriaDtoCopyWith<$Res> implements $StaffCriteriaDtoCopyWith<$Res> {
  factory _$StaffCriteriaDtoCopyWith(_StaffCriteriaDto value, $Res Function(_StaffCriteriaDto) _then) = __$StaffCriteriaDtoCopyWithImpl;
@override @useResult
$Res call({
 String? occupationCategoryName, double? totalBall, double? additionalBall, bool approved, bool permissionAllowed, List<CriteriaCategoryDto> categories
});




}
/// @nodoc
class __$StaffCriteriaDtoCopyWithImpl<$Res>
    implements _$StaffCriteriaDtoCopyWith<$Res> {
  __$StaffCriteriaDtoCopyWithImpl(this._self, this._then);

  final _StaffCriteriaDto _self;
  final $Res Function(_StaffCriteriaDto) _then;

/// Create a copy of StaffCriteriaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? occupationCategoryName = freezed,Object? totalBall = freezed,Object? additionalBall = freezed,Object? approved = null,Object? permissionAllowed = null,Object? categories = null,}) {
  return _then(_StaffCriteriaDto(
occupationCategoryName: freezed == occupationCategoryName ? _self.occupationCategoryName : occupationCategoryName // ignore: cast_nullable_to_non_nullable
as String?,totalBall: freezed == totalBall ? _self.totalBall : totalBall // ignore: cast_nullable_to_non_nullable
as double?,additionalBall: freezed == additionalBall ? _self.additionalBall : additionalBall // ignore: cast_nullable_to_non_nullable
as double?,approved: null == approved ? _self.approved : approved // ignore: cast_nullable_to_non_nullable
as bool,permissionAllowed: null == permissionAllowed ? _self.permissionAllowed : permissionAllowed // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CriteriaCategoryDto>,
  ));
}


}


/// @nodoc
mixin _$RatingRowDto {

 String get id; String? get employeeFio; String? get departmentName; String? get occupationName; double? get totalBall;
/// Create a copy of RatingRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatingRowDtoCopyWith<RatingRowDto> get copyWith => _$RatingRowDtoCopyWithImpl<RatingRowDto>(this as RatingRowDto, _$identity);

  /// Serializes this RatingRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RatingRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeFio, employeeFio) || other.employeeFio == employeeFio)&&(identical(other.departmentName, departmentName) || other.departmentName == departmentName)&&(identical(other.occupationName, occupationName) || other.occupationName == occupationName)&&(identical(other.totalBall, totalBall) || other.totalBall == totalBall));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeFio,departmentName,occupationName,totalBall);

@override
String toString() {
  return 'RatingRowDto(id: $id, employeeFio: $employeeFio, departmentName: $departmentName, occupationName: $occupationName, totalBall: $totalBall)';
}


}

/// @nodoc
abstract mixin class $RatingRowDtoCopyWith<$Res>  {
  factory $RatingRowDtoCopyWith(RatingRowDto value, $Res Function(RatingRowDto) _then) = _$RatingRowDtoCopyWithImpl;
@useResult
$Res call({
 String id, String? employeeFio, String? departmentName, String? occupationName, double? totalBall
});




}
/// @nodoc
class _$RatingRowDtoCopyWithImpl<$Res>
    implements $RatingRowDtoCopyWith<$Res> {
  _$RatingRowDtoCopyWithImpl(this._self, this._then);

  final RatingRowDto _self;
  final $Res Function(RatingRowDto) _then;

/// Create a copy of RatingRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeFio = freezed,Object? departmentName = freezed,Object? occupationName = freezed,Object? totalBall = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeFio: freezed == employeeFio ? _self.employeeFio : employeeFio // ignore: cast_nullable_to_non_nullable
as String?,departmentName: freezed == departmentName ? _self.departmentName : departmentName // ignore: cast_nullable_to_non_nullable
as String?,occupationName: freezed == occupationName ? _self.occupationName : occupationName // ignore: cast_nullable_to_non_nullable
as String?,totalBall: freezed == totalBall ? _self.totalBall : totalBall // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [RatingRowDto].
extension RatingRowDtoPatterns on RatingRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RatingRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RatingRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RatingRowDto value)  $default,){
final _that = this;
switch (_that) {
case _RatingRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RatingRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _RatingRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? employeeFio,  String? departmentName,  String? occupationName,  double? totalBall)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RatingRowDto() when $default != null:
return $default(_that.id,_that.employeeFio,_that.departmentName,_that.occupationName,_that.totalBall);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? employeeFio,  String? departmentName,  String? occupationName,  double? totalBall)  $default,) {final _that = this;
switch (_that) {
case _RatingRowDto():
return $default(_that.id,_that.employeeFio,_that.departmentName,_that.occupationName,_that.totalBall);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? employeeFio,  String? departmentName,  String? occupationName,  double? totalBall)?  $default,) {final _that = this;
switch (_that) {
case _RatingRowDto() when $default != null:
return $default(_that.id,_that.employeeFio,_that.departmentName,_that.occupationName,_that.totalBall);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RatingRowDto implements RatingRowDto {
  const _RatingRowDto({required this.id, this.employeeFio, this.departmentName, this.occupationName, this.totalBall});
  factory _RatingRowDto.fromJson(Map<String, dynamic> json) => _$RatingRowDtoFromJson(json);

@override final  String id;
@override final  String? employeeFio;
@override final  String? departmentName;
@override final  String? occupationName;
@override final  double? totalBall;

/// Create a copy of RatingRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RatingRowDtoCopyWith<_RatingRowDto> get copyWith => __$RatingRowDtoCopyWithImpl<_RatingRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RatingRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RatingRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeFio, employeeFio) || other.employeeFio == employeeFio)&&(identical(other.departmentName, departmentName) || other.departmentName == departmentName)&&(identical(other.occupationName, occupationName) || other.occupationName == occupationName)&&(identical(other.totalBall, totalBall) || other.totalBall == totalBall));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeFio,departmentName,occupationName,totalBall);

@override
String toString() {
  return 'RatingRowDto(id: $id, employeeFio: $employeeFio, departmentName: $departmentName, occupationName: $occupationName, totalBall: $totalBall)';
}


}

/// @nodoc
abstract mixin class _$RatingRowDtoCopyWith<$Res> implements $RatingRowDtoCopyWith<$Res> {
  factory _$RatingRowDtoCopyWith(_RatingRowDto value, $Res Function(_RatingRowDto) _then) = __$RatingRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String? employeeFio, String? departmentName, String? occupationName, double? totalBall
});




}
/// @nodoc
class __$RatingRowDtoCopyWithImpl<$Res>
    implements _$RatingRowDtoCopyWith<$Res> {
  __$RatingRowDtoCopyWithImpl(this._self, this._then);

  final _RatingRowDto _self;
  final $Res Function(_RatingRowDto) _then;

/// Create a copy of RatingRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeFio = freezed,Object? departmentName = freezed,Object? occupationName = freezed,Object? totalBall = freezed,}) {
  return _then(_RatingRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeFio: freezed == employeeFio ? _self.employeeFio : employeeFio // ignore: cast_nullable_to_non_nullable
as String?,departmentName: freezed == departmentName ? _self.departmentName : departmentName // ignore: cast_nullable_to_non_nullable
as String?,occupationName: freezed == occupationName ? _self.occupationName : occupationName // ignore: cast_nullable_to_non_nullable
as String?,totalBall: freezed == totalBall ? _self.totalBall : totalBall // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$MyTestDto {

 String get id; String get testName; String? get note; DateTime? get createDateTime; bool get inArchive;
/// Create a copy of MyTestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyTestDtoCopyWith<MyTestDto> get copyWith => _$MyTestDtoCopyWithImpl<MyTestDto>(this as MyTestDto, _$identity);

  /// Serializes this MyTestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyTestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.testName, testName) || other.testName == testName)&&(identical(other.note, note) || other.note == note)&&(identical(other.createDateTime, createDateTime) || other.createDateTime == createDateTime)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,testName,note,createDateTime,inArchive);

@override
String toString() {
  return 'MyTestDto(id: $id, testName: $testName, note: $note, createDateTime: $createDateTime, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class $MyTestDtoCopyWith<$Res>  {
  factory $MyTestDtoCopyWith(MyTestDto value, $Res Function(MyTestDto) _then) = _$MyTestDtoCopyWithImpl;
@useResult
$Res call({
 String id, String testName, String? note, DateTime? createDateTime, bool inArchive
});




}
/// @nodoc
class _$MyTestDtoCopyWithImpl<$Res>
    implements $MyTestDtoCopyWith<$Res> {
  _$MyTestDtoCopyWithImpl(this._self, this._then);

  final MyTestDto _self;
  final $Res Function(MyTestDto) _then;

/// Create a copy of MyTestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? testName = null,Object? note = freezed,Object? createDateTime = freezed,Object? inArchive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,testName: null == testName ? _self.testName : testName // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createDateTime: freezed == createDateTime ? _self.createDateTime : createDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MyTestDto].
extension MyTestDtoPatterns on MyTestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyTestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyTestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyTestDto value)  $default,){
final _that = this;
switch (_that) {
case _MyTestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyTestDto value)?  $default,){
final _that = this;
switch (_that) {
case _MyTestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String testName,  String? note,  DateTime? createDateTime,  bool inArchive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyTestDto() when $default != null:
return $default(_that.id,_that.testName,_that.note,_that.createDateTime,_that.inArchive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String testName,  String? note,  DateTime? createDateTime,  bool inArchive)  $default,) {final _that = this;
switch (_that) {
case _MyTestDto():
return $default(_that.id,_that.testName,_that.note,_that.createDateTime,_that.inArchive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String testName,  String? note,  DateTime? createDateTime,  bool inArchive)?  $default,) {final _that = this;
switch (_that) {
case _MyTestDto() when $default != null:
return $default(_that.id,_that.testName,_that.note,_that.createDateTime,_that.inArchive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MyTestDto implements MyTestDto {
  const _MyTestDto({required this.id, required this.testName, this.note, this.createDateTime, this.inArchive = false});
  factory _MyTestDto.fromJson(Map<String, dynamic> json) => _$MyTestDtoFromJson(json);

@override final  String id;
@override final  String testName;
@override final  String? note;
@override final  DateTime? createDateTime;
@override@JsonKey() final  bool inArchive;

/// Create a copy of MyTestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyTestDtoCopyWith<_MyTestDto> get copyWith => __$MyTestDtoCopyWithImpl<_MyTestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MyTestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyTestDto&&(identical(other.id, id) || other.id == id)&&(identical(other.testName, testName) || other.testName == testName)&&(identical(other.note, note) || other.note == note)&&(identical(other.createDateTime, createDateTime) || other.createDateTime == createDateTime)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,testName,note,createDateTime,inArchive);

@override
String toString() {
  return 'MyTestDto(id: $id, testName: $testName, note: $note, createDateTime: $createDateTime, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class _$MyTestDtoCopyWith<$Res> implements $MyTestDtoCopyWith<$Res> {
  factory _$MyTestDtoCopyWith(_MyTestDto value, $Res Function(_MyTestDto) _then) = __$MyTestDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String testName, String? note, DateTime? createDateTime, bool inArchive
});




}
/// @nodoc
class __$MyTestDtoCopyWithImpl<$Res>
    implements _$MyTestDtoCopyWith<$Res> {
  __$MyTestDtoCopyWithImpl(this._self, this._then);

  final _MyTestDto _self;
  final $Res Function(_MyTestDto) _then;

/// Create a copy of MyTestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? testName = null,Object? note = freezed,Object? createDateTime = freezed,Object? inArchive = null,}) {
  return _then(_MyTestDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,testName: null == testName ? _self.testName : testName // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createDateTime: freezed == createDateTime ? _self.createDateTime : createDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TestThemeDto {

 String get id; String get themeName; int? get questionsCount; bool get inArchive;
/// Create a copy of TestThemeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestThemeDtoCopyWith<TestThemeDto> get copyWith => _$TestThemeDtoCopyWithImpl<TestThemeDto>(this as TestThemeDto, _$identity);

  /// Serializes this TestThemeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestThemeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.themeName, themeName) || other.themeName == themeName)&&(identical(other.questionsCount, questionsCount) || other.questionsCount == questionsCount)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,themeName,questionsCount,inArchive);

@override
String toString() {
  return 'TestThemeDto(id: $id, themeName: $themeName, questionsCount: $questionsCount, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class $TestThemeDtoCopyWith<$Res>  {
  factory $TestThemeDtoCopyWith(TestThemeDto value, $Res Function(TestThemeDto) _then) = _$TestThemeDtoCopyWithImpl;
@useResult
$Res call({
 String id, String themeName, int? questionsCount, bool inArchive
});




}
/// @nodoc
class _$TestThemeDtoCopyWithImpl<$Res>
    implements $TestThemeDtoCopyWith<$Res> {
  _$TestThemeDtoCopyWithImpl(this._self, this._then);

  final TestThemeDto _self;
  final $Res Function(TestThemeDto) _then;

/// Create a copy of TestThemeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? themeName = null,Object? questionsCount = freezed,Object? inArchive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,themeName: null == themeName ? _self.themeName : themeName // ignore: cast_nullable_to_non_nullable
as String,questionsCount: freezed == questionsCount ? _self.questionsCount : questionsCount // ignore: cast_nullable_to_non_nullable
as int?,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TestThemeDto].
extension TestThemeDtoPatterns on TestThemeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestThemeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestThemeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestThemeDto value)  $default,){
final _that = this;
switch (_that) {
case _TestThemeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestThemeDto value)?  $default,){
final _that = this;
switch (_that) {
case _TestThemeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String themeName,  int? questionsCount,  bool inArchive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestThemeDto() when $default != null:
return $default(_that.id,_that.themeName,_that.questionsCount,_that.inArchive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String themeName,  int? questionsCount,  bool inArchive)  $default,) {final _that = this;
switch (_that) {
case _TestThemeDto():
return $default(_that.id,_that.themeName,_that.questionsCount,_that.inArchive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String themeName,  int? questionsCount,  bool inArchive)?  $default,) {final _that = this;
switch (_that) {
case _TestThemeDto() when $default != null:
return $default(_that.id,_that.themeName,_that.questionsCount,_that.inArchive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestThemeDto implements TestThemeDto {
  const _TestThemeDto({required this.id, required this.themeName, this.questionsCount, this.inArchive = false});
  factory _TestThemeDto.fromJson(Map<String, dynamic> json) => _$TestThemeDtoFromJson(json);

@override final  String id;
@override final  String themeName;
@override final  int? questionsCount;
@override@JsonKey() final  bool inArchive;

/// Create a copy of TestThemeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestThemeDtoCopyWith<_TestThemeDto> get copyWith => __$TestThemeDtoCopyWithImpl<_TestThemeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestThemeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestThemeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.themeName, themeName) || other.themeName == themeName)&&(identical(other.questionsCount, questionsCount) || other.questionsCount == questionsCount)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,themeName,questionsCount,inArchive);

@override
String toString() {
  return 'TestThemeDto(id: $id, themeName: $themeName, questionsCount: $questionsCount, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class _$TestThemeDtoCopyWith<$Res> implements $TestThemeDtoCopyWith<$Res> {
  factory _$TestThemeDtoCopyWith(_TestThemeDto value, $Res Function(_TestThemeDto) _then) = __$TestThemeDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String themeName, int? questionsCount, bool inArchive
});




}
/// @nodoc
class __$TestThemeDtoCopyWithImpl<$Res>
    implements _$TestThemeDtoCopyWith<$Res> {
  __$TestThemeDtoCopyWithImpl(this._self, this._then);

  final _TestThemeDto _self;
  final $Res Function(_TestThemeDto) _then;

/// Create a copy of TestThemeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? themeName = null,Object? questionsCount = freezed,Object? inArchive = null,}) {
  return _then(_TestThemeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,themeName: null == themeName ? _self.themeName : themeName // ignore: cast_nullable_to_non_nullable
as String,questionsCount: freezed == questionsCount ? _self.questionsCount : questionsCount // ignore: cast_nullable_to_non_nullable
as int?,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TestQuestionDto {

 String get id; String get question; String? get answer1; String? get answer2; String? get answer3; String? get answer4; String? get answer5; String? get answer6; int? get rightAnswerNumber;
/// Create a copy of TestQuestionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestQuestionDtoCopyWith<TestQuestionDto> get copyWith => _$TestQuestionDtoCopyWithImpl<TestQuestionDto>(this as TestQuestionDto, _$identity);

  /// Serializes this TestQuestionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestQuestionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.question, question) || other.question == question)&&(identical(other.answer1, answer1) || other.answer1 == answer1)&&(identical(other.answer2, answer2) || other.answer2 == answer2)&&(identical(other.answer3, answer3) || other.answer3 == answer3)&&(identical(other.answer4, answer4) || other.answer4 == answer4)&&(identical(other.answer5, answer5) || other.answer5 == answer5)&&(identical(other.answer6, answer6) || other.answer6 == answer6)&&(identical(other.rightAnswerNumber, rightAnswerNumber) || other.rightAnswerNumber == rightAnswerNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,question,answer1,answer2,answer3,answer4,answer5,answer6,rightAnswerNumber);

@override
String toString() {
  return 'TestQuestionDto(id: $id, question: $question, answer1: $answer1, answer2: $answer2, answer3: $answer3, answer4: $answer4, answer5: $answer5, answer6: $answer6, rightAnswerNumber: $rightAnswerNumber)';
}


}

/// @nodoc
abstract mixin class $TestQuestionDtoCopyWith<$Res>  {
  factory $TestQuestionDtoCopyWith(TestQuestionDto value, $Res Function(TestQuestionDto) _then) = _$TestQuestionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String question, String? answer1, String? answer2, String? answer3, String? answer4, String? answer5, String? answer6, int? rightAnswerNumber
});




}
/// @nodoc
class _$TestQuestionDtoCopyWithImpl<$Res>
    implements $TestQuestionDtoCopyWith<$Res> {
  _$TestQuestionDtoCopyWithImpl(this._self, this._then);

  final TestQuestionDto _self;
  final $Res Function(TestQuestionDto) _then;

/// Create a copy of TestQuestionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? question = null,Object? answer1 = freezed,Object? answer2 = freezed,Object? answer3 = freezed,Object? answer4 = freezed,Object? answer5 = freezed,Object? answer6 = freezed,Object? rightAnswerNumber = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer1: freezed == answer1 ? _self.answer1 : answer1 // ignore: cast_nullable_to_non_nullable
as String?,answer2: freezed == answer2 ? _self.answer2 : answer2 // ignore: cast_nullable_to_non_nullable
as String?,answer3: freezed == answer3 ? _self.answer3 : answer3 // ignore: cast_nullable_to_non_nullable
as String?,answer4: freezed == answer4 ? _self.answer4 : answer4 // ignore: cast_nullable_to_non_nullable
as String?,answer5: freezed == answer5 ? _self.answer5 : answer5 // ignore: cast_nullable_to_non_nullable
as String?,answer6: freezed == answer6 ? _self.answer6 : answer6 // ignore: cast_nullable_to_non_nullable
as String?,rightAnswerNumber: freezed == rightAnswerNumber ? _self.rightAnswerNumber : rightAnswerNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TestQuestionDto].
extension TestQuestionDtoPatterns on TestQuestionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestQuestionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestQuestionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestQuestionDto value)  $default,){
final _that = this;
switch (_that) {
case _TestQuestionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestQuestionDto value)?  $default,){
final _that = this;
switch (_that) {
case _TestQuestionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String question,  String? answer1,  String? answer2,  String? answer3,  String? answer4,  String? answer5,  String? answer6,  int? rightAnswerNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestQuestionDto() when $default != null:
return $default(_that.id,_that.question,_that.answer1,_that.answer2,_that.answer3,_that.answer4,_that.answer5,_that.answer6,_that.rightAnswerNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String question,  String? answer1,  String? answer2,  String? answer3,  String? answer4,  String? answer5,  String? answer6,  int? rightAnswerNumber)  $default,) {final _that = this;
switch (_that) {
case _TestQuestionDto():
return $default(_that.id,_that.question,_that.answer1,_that.answer2,_that.answer3,_that.answer4,_that.answer5,_that.answer6,_that.rightAnswerNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String question,  String? answer1,  String? answer2,  String? answer3,  String? answer4,  String? answer5,  String? answer6,  int? rightAnswerNumber)?  $default,) {final _that = this;
switch (_that) {
case _TestQuestionDto() when $default != null:
return $default(_that.id,_that.question,_that.answer1,_that.answer2,_that.answer3,_that.answer4,_that.answer5,_that.answer6,_that.rightAnswerNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestQuestionDto extends TestQuestionDto {
  const _TestQuestionDto({required this.id, required this.question, this.answer1, this.answer2, this.answer3, this.answer4, this.answer5, this.answer6, this.rightAnswerNumber}): super._();
  factory _TestQuestionDto.fromJson(Map<String, dynamic> json) => _$TestQuestionDtoFromJson(json);

@override final  String id;
@override final  String question;
@override final  String? answer1;
@override final  String? answer2;
@override final  String? answer3;
@override final  String? answer4;
@override final  String? answer5;
@override final  String? answer6;
@override final  int? rightAnswerNumber;

/// Create a copy of TestQuestionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestQuestionDtoCopyWith<_TestQuestionDto> get copyWith => __$TestQuestionDtoCopyWithImpl<_TestQuestionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestQuestionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestQuestionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.question, question) || other.question == question)&&(identical(other.answer1, answer1) || other.answer1 == answer1)&&(identical(other.answer2, answer2) || other.answer2 == answer2)&&(identical(other.answer3, answer3) || other.answer3 == answer3)&&(identical(other.answer4, answer4) || other.answer4 == answer4)&&(identical(other.answer5, answer5) || other.answer5 == answer5)&&(identical(other.answer6, answer6) || other.answer6 == answer6)&&(identical(other.rightAnswerNumber, rightAnswerNumber) || other.rightAnswerNumber == rightAnswerNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,question,answer1,answer2,answer3,answer4,answer5,answer6,rightAnswerNumber);

@override
String toString() {
  return 'TestQuestionDto(id: $id, question: $question, answer1: $answer1, answer2: $answer2, answer3: $answer3, answer4: $answer4, answer5: $answer5, answer6: $answer6, rightAnswerNumber: $rightAnswerNumber)';
}


}

/// @nodoc
abstract mixin class _$TestQuestionDtoCopyWith<$Res> implements $TestQuestionDtoCopyWith<$Res> {
  factory _$TestQuestionDtoCopyWith(_TestQuestionDto value, $Res Function(_TestQuestionDto) _then) = __$TestQuestionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String question, String? answer1, String? answer2, String? answer3, String? answer4, String? answer5, String? answer6, int? rightAnswerNumber
});




}
/// @nodoc
class __$TestQuestionDtoCopyWithImpl<$Res>
    implements _$TestQuestionDtoCopyWith<$Res> {
  __$TestQuestionDtoCopyWithImpl(this._self, this._then);

  final _TestQuestionDto _self;
  final $Res Function(_TestQuestionDto) _then;

/// Create a copy of TestQuestionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? question = null,Object? answer1 = freezed,Object? answer2 = freezed,Object? answer3 = freezed,Object? answer4 = freezed,Object? answer5 = freezed,Object? answer6 = freezed,Object? rightAnswerNumber = freezed,}) {
  return _then(_TestQuestionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer1: freezed == answer1 ? _self.answer1 : answer1 // ignore: cast_nullable_to_non_nullable
as String?,answer2: freezed == answer2 ? _self.answer2 : answer2 // ignore: cast_nullable_to_non_nullable
as String?,answer3: freezed == answer3 ? _self.answer3 : answer3 // ignore: cast_nullable_to_non_nullable
as String?,answer4: freezed == answer4 ? _self.answer4 : answer4 // ignore: cast_nullable_to_non_nullable
as String?,answer5: freezed == answer5 ? _self.answer5 : answer5 // ignore: cast_nullable_to_non_nullable
as String?,answer6: freezed == answer6 ? _self.answer6 : answer6 // ignore: cast_nullable_to_non_nullable
as String?,rightAnswerNumber: freezed == rightAnswerNumber ? _self.rightAnswerNumber : rightAnswerNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TestSessionRowDto {

 String get id; String get testName; String? get subjectName; String? get groupName; String? get semesterByRateName; DateTime? get startDateTime; DateTime? get endDateTime;
/// Create a copy of TestSessionRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestSessionRowDtoCopyWith<TestSessionRowDto> get copyWith => _$TestSessionRowDtoCopyWithImpl<TestSessionRowDto>(this as TestSessionRowDto, _$identity);

  /// Serializes this TestSessionRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestSessionRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.testName, testName) || other.testName == testName)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.semesterByRateName, semesterByRateName) || other.semesterByRateName == semesterByRateName)&&(identical(other.startDateTime, startDateTime) || other.startDateTime == startDateTime)&&(identical(other.endDateTime, endDateTime) || other.endDateTime == endDateTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,testName,subjectName,groupName,semesterByRateName,startDateTime,endDateTime);

@override
String toString() {
  return 'TestSessionRowDto(id: $id, testName: $testName, subjectName: $subjectName, groupName: $groupName, semesterByRateName: $semesterByRateName, startDateTime: $startDateTime, endDateTime: $endDateTime)';
}


}

/// @nodoc
abstract mixin class $TestSessionRowDtoCopyWith<$Res>  {
  factory $TestSessionRowDtoCopyWith(TestSessionRowDto value, $Res Function(TestSessionRowDto) _then) = _$TestSessionRowDtoCopyWithImpl;
@useResult
$Res call({
 String id, String testName, String? subjectName, String? groupName, String? semesterByRateName, DateTime? startDateTime, DateTime? endDateTime
});




}
/// @nodoc
class _$TestSessionRowDtoCopyWithImpl<$Res>
    implements $TestSessionRowDtoCopyWith<$Res> {
  _$TestSessionRowDtoCopyWithImpl(this._self, this._then);

  final TestSessionRowDto _self;
  final $Res Function(TestSessionRowDto) _then;

/// Create a copy of TestSessionRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? testName = null,Object? subjectName = freezed,Object? groupName = freezed,Object? semesterByRateName = freezed,Object? startDateTime = freezed,Object? endDateTime = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,testName: null == testName ? _self.testName : testName // ignore: cast_nullable_to_non_nullable
as String,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,semesterByRateName: freezed == semesterByRateName ? _self.semesterByRateName : semesterByRateName // ignore: cast_nullable_to_non_nullable
as String?,startDateTime: freezed == startDateTime ? _self.startDateTime : startDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endDateTime: freezed == endDateTime ? _self.endDateTime : endDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TestSessionRowDto].
extension TestSessionRowDtoPatterns on TestSessionRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestSessionRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestSessionRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestSessionRowDto value)  $default,){
final _that = this;
switch (_that) {
case _TestSessionRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestSessionRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _TestSessionRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String testName,  String? subjectName,  String? groupName,  String? semesterByRateName,  DateTime? startDateTime,  DateTime? endDateTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestSessionRowDto() when $default != null:
return $default(_that.id,_that.testName,_that.subjectName,_that.groupName,_that.semesterByRateName,_that.startDateTime,_that.endDateTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String testName,  String? subjectName,  String? groupName,  String? semesterByRateName,  DateTime? startDateTime,  DateTime? endDateTime)  $default,) {final _that = this;
switch (_that) {
case _TestSessionRowDto():
return $default(_that.id,_that.testName,_that.subjectName,_that.groupName,_that.semesterByRateName,_that.startDateTime,_that.endDateTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String testName,  String? subjectName,  String? groupName,  String? semesterByRateName,  DateTime? startDateTime,  DateTime? endDateTime)?  $default,) {final _that = this;
switch (_that) {
case _TestSessionRowDto() when $default != null:
return $default(_that.id,_that.testName,_that.subjectName,_that.groupName,_that.semesterByRateName,_that.startDateTime,_that.endDateTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestSessionRowDto implements TestSessionRowDto {
  const _TestSessionRowDto({required this.id, required this.testName, this.subjectName, this.groupName, this.semesterByRateName, this.startDateTime, this.endDateTime});
  factory _TestSessionRowDto.fromJson(Map<String, dynamic> json) => _$TestSessionRowDtoFromJson(json);

@override final  String id;
@override final  String testName;
@override final  String? subjectName;
@override final  String? groupName;
@override final  String? semesterByRateName;
@override final  DateTime? startDateTime;
@override final  DateTime? endDateTime;

/// Create a copy of TestSessionRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestSessionRowDtoCopyWith<_TestSessionRowDto> get copyWith => __$TestSessionRowDtoCopyWithImpl<_TestSessionRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestSessionRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestSessionRowDto&&(identical(other.id, id) || other.id == id)&&(identical(other.testName, testName) || other.testName == testName)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.semesterByRateName, semesterByRateName) || other.semesterByRateName == semesterByRateName)&&(identical(other.startDateTime, startDateTime) || other.startDateTime == startDateTime)&&(identical(other.endDateTime, endDateTime) || other.endDateTime == endDateTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,testName,subjectName,groupName,semesterByRateName,startDateTime,endDateTime);

@override
String toString() {
  return 'TestSessionRowDto(id: $id, testName: $testName, subjectName: $subjectName, groupName: $groupName, semesterByRateName: $semesterByRateName, startDateTime: $startDateTime, endDateTime: $endDateTime)';
}


}

/// @nodoc
abstract mixin class _$TestSessionRowDtoCopyWith<$Res> implements $TestSessionRowDtoCopyWith<$Res> {
  factory _$TestSessionRowDtoCopyWith(_TestSessionRowDto value, $Res Function(_TestSessionRowDto) _then) = __$TestSessionRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String testName, String? subjectName, String? groupName, String? semesterByRateName, DateTime? startDateTime, DateTime? endDateTime
});




}
/// @nodoc
class __$TestSessionRowDtoCopyWithImpl<$Res>
    implements _$TestSessionRowDtoCopyWith<$Res> {
  __$TestSessionRowDtoCopyWithImpl(this._self, this._then);

  final _TestSessionRowDto _self;
  final $Res Function(_TestSessionRowDto) _then;

/// Create a copy of TestSessionRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? testName = null,Object? subjectName = freezed,Object? groupName = freezed,Object? semesterByRateName = freezed,Object? startDateTime = freezed,Object? endDateTime = freezed,}) {
  return _then(_TestSessionRowDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,testName: null == testName ? _self.testName : testName // ignore: cast_nullable_to_non_nullable
as String,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,semesterByRateName: freezed == semesterByRateName ? _self.semesterByRateName : semesterByRateName // ignore: cast_nullable_to_non_nullable
as String?,startDateTime: freezed == startDateTime ? _self.startDateTime : startDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,endDateTime: freezed == endDateTime ? _self.endDateTime : endDateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ReportDto {

 String get id; String get reportName; String? get fullReportLink; bool get isFavorite;
/// Create a copy of ReportDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportDtoCopyWith<ReportDto> get copyWith => _$ReportDtoCopyWithImpl<ReportDto>(this as ReportDto, _$identity);

  /// Serializes this ReportDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportDto&&(identical(other.id, id) || other.id == id)&&(identical(other.reportName, reportName) || other.reportName == reportName)&&(identical(other.fullReportLink, fullReportLink) || other.fullReportLink == fullReportLink)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,reportName,fullReportLink,isFavorite);

@override
String toString() {
  return 'ReportDto(id: $id, reportName: $reportName, fullReportLink: $fullReportLink, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class $ReportDtoCopyWith<$Res>  {
  factory $ReportDtoCopyWith(ReportDto value, $Res Function(ReportDto) _then) = _$ReportDtoCopyWithImpl;
@useResult
$Res call({
 String id, String reportName, String? fullReportLink, bool isFavorite
});




}
/// @nodoc
class _$ReportDtoCopyWithImpl<$Res>
    implements $ReportDtoCopyWith<$Res> {
  _$ReportDtoCopyWithImpl(this._self, this._then);

  final ReportDto _self;
  final $Res Function(ReportDto) _then;

/// Create a copy of ReportDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reportName = null,Object? fullReportLink = freezed,Object? isFavorite = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reportName: null == reportName ? _self.reportName : reportName // ignore: cast_nullable_to_non_nullable
as String,fullReportLink: freezed == fullReportLink ? _self.fullReportLink : fullReportLink // ignore: cast_nullable_to_non_nullable
as String?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportDto].
extension ReportDtoPatterns on ReportDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportDto value)  $default,){
final _that = this;
switch (_that) {
case _ReportDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReportDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String reportName,  String? fullReportLink,  bool isFavorite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportDto() when $default != null:
return $default(_that.id,_that.reportName,_that.fullReportLink,_that.isFavorite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String reportName,  String? fullReportLink,  bool isFavorite)  $default,) {final _that = this;
switch (_that) {
case _ReportDto():
return $default(_that.id,_that.reportName,_that.fullReportLink,_that.isFavorite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String reportName,  String? fullReportLink,  bool isFavorite)?  $default,) {final _that = this;
switch (_that) {
case _ReportDto() when $default != null:
return $default(_that.id,_that.reportName,_that.fullReportLink,_that.isFavorite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportDto implements ReportDto {
  const _ReportDto({required this.id, required this.reportName, this.fullReportLink, this.isFavorite = false});
  factory _ReportDto.fromJson(Map<String, dynamic> json) => _$ReportDtoFromJson(json);

@override final  String id;
@override final  String reportName;
@override final  String? fullReportLink;
@override@JsonKey() final  bool isFavorite;

/// Create a copy of ReportDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportDtoCopyWith<_ReportDto> get copyWith => __$ReportDtoCopyWithImpl<_ReportDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportDto&&(identical(other.id, id) || other.id == id)&&(identical(other.reportName, reportName) || other.reportName == reportName)&&(identical(other.fullReportLink, fullReportLink) || other.fullReportLink == fullReportLink)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,reportName,fullReportLink,isFavorite);

@override
String toString() {
  return 'ReportDto(id: $id, reportName: $reportName, fullReportLink: $fullReportLink, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class _$ReportDtoCopyWith<$Res> implements $ReportDtoCopyWith<$Res> {
  factory _$ReportDtoCopyWith(_ReportDto value, $Res Function(_ReportDto) _then) = __$ReportDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String reportName, String? fullReportLink, bool isFavorite
});




}
/// @nodoc
class __$ReportDtoCopyWithImpl<$Res>
    implements _$ReportDtoCopyWith<$Res> {
  __$ReportDtoCopyWithImpl(this._self, this._then);

  final _ReportDto _self;
  final $Res Function(_ReportDto) _then;

/// Create a copy of ReportDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reportName = null,Object? fullReportLink = freezed,Object? isFavorite = null,}) {
  return _then(_ReportDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reportName: null == reportName ? _self.reportName : reportName // ignore: cast_nullable_to_non_nullable
as String,fullReportLink: freezed == fullReportLink ? _self.fullReportLink : fullReportLink // ignore: cast_nullable_to_non_nullable
as String?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ReportCategoryDto {

 String get reportCategoryName; List<ReportDto> get reports;
/// Create a copy of ReportCategoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportCategoryDtoCopyWith<ReportCategoryDto> get copyWith => _$ReportCategoryDtoCopyWithImpl<ReportCategoryDto>(this as ReportCategoryDto, _$identity);

  /// Serializes this ReportCategoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportCategoryDto&&(identical(other.reportCategoryName, reportCategoryName) || other.reportCategoryName == reportCategoryName)&&const DeepCollectionEquality().equals(other.reports, reports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reportCategoryName,const DeepCollectionEquality().hash(reports));

@override
String toString() {
  return 'ReportCategoryDto(reportCategoryName: $reportCategoryName, reports: $reports)';
}


}

/// @nodoc
abstract mixin class $ReportCategoryDtoCopyWith<$Res>  {
  factory $ReportCategoryDtoCopyWith(ReportCategoryDto value, $Res Function(ReportCategoryDto) _then) = _$ReportCategoryDtoCopyWithImpl;
@useResult
$Res call({
 String reportCategoryName, List<ReportDto> reports
});




}
/// @nodoc
class _$ReportCategoryDtoCopyWithImpl<$Res>
    implements $ReportCategoryDtoCopyWith<$Res> {
  _$ReportCategoryDtoCopyWithImpl(this._self, this._then);

  final ReportCategoryDto _self;
  final $Res Function(ReportCategoryDto) _then;

/// Create a copy of ReportCategoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reportCategoryName = null,Object? reports = null,}) {
  return _then(_self.copyWith(
reportCategoryName: null == reportCategoryName ? _self.reportCategoryName : reportCategoryName // ignore: cast_nullable_to_non_nullable
as String,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<ReportDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportCategoryDto].
extension ReportCategoryDtoPatterns on ReportCategoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportCategoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportCategoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportCategoryDto value)  $default,){
final _that = this;
switch (_that) {
case _ReportCategoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportCategoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReportCategoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reportCategoryName,  List<ReportDto> reports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportCategoryDto() when $default != null:
return $default(_that.reportCategoryName,_that.reports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reportCategoryName,  List<ReportDto> reports)  $default,) {final _that = this;
switch (_that) {
case _ReportCategoryDto():
return $default(_that.reportCategoryName,_that.reports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reportCategoryName,  List<ReportDto> reports)?  $default,) {final _that = this;
switch (_that) {
case _ReportCategoryDto() when $default != null:
return $default(_that.reportCategoryName,_that.reports);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportCategoryDto implements ReportCategoryDto {
  const _ReportCategoryDto({required this.reportCategoryName, final  List<ReportDto> reports = const <ReportDto>[]}): _reports = reports;
  factory _ReportCategoryDto.fromJson(Map<String, dynamic> json) => _$ReportCategoryDtoFromJson(json);

@override final  String reportCategoryName;
 final  List<ReportDto> _reports;
@override@JsonKey() List<ReportDto> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}


/// Create a copy of ReportCategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportCategoryDtoCopyWith<_ReportCategoryDto> get copyWith => __$ReportCategoryDtoCopyWithImpl<_ReportCategoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportCategoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportCategoryDto&&(identical(other.reportCategoryName, reportCategoryName) || other.reportCategoryName == reportCategoryName)&&const DeepCollectionEquality().equals(other._reports, _reports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reportCategoryName,const DeepCollectionEquality().hash(_reports));

@override
String toString() {
  return 'ReportCategoryDto(reportCategoryName: $reportCategoryName, reports: $reports)';
}


}

/// @nodoc
abstract mixin class _$ReportCategoryDtoCopyWith<$Res> implements $ReportCategoryDtoCopyWith<$Res> {
  factory _$ReportCategoryDtoCopyWith(_ReportCategoryDto value, $Res Function(_ReportCategoryDto) _then) = __$ReportCategoryDtoCopyWithImpl;
@override @useResult
$Res call({
 String reportCategoryName, List<ReportDto> reports
});




}
/// @nodoc
class __$ReportCategoryDtoCopyWithImpl<$Res>
    implements _$ReportCategoryDtoCopyWith<$Res> {
  __$ReportCategoryDtoCopyWithImpl(this._self, this._then);

  final _ReportCategoryDto _self;
  final $Res Function(_ReportCategoryDto) _then;

/// Create a copy of ReportCategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reportCategoryName = null,Object? reports = null,}) {
  return _then(_ReportCategoryDto(
reportCategoryName: null == reportCategoryName ? _self.reportCategoryName : reportCategoryName // ignore: cast_nullable_to_non_nullable
as String,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<ReportDto>,
  ));
}


}


/// @nodoc
mixin _$ItemVariantDto {

 String get id; String get itemVariantName; int? get itemType; int? get maxItemNumber; double? get coef;
/// Create a copy of ItemVariantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemVariantDtoCopyWith<ItemVariantDto> get copyWith => _$ItemVariantDtoCopyWithImpl<ItemVariantDto>(this as ItemVariantDto, _$identity);

  /// Serializes this ItemVariantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemVariantDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemVariantName, itemVariantName) || other.itemVariantName == itemVariantName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.maxItemNumber, maxItemNumber) || other.maxItemNumber == maxItemNumber)&&(identical(other.coef, coef) || other.coef == coef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemVariantName,itemType,maxItemNumber,coef);

@override
String toString() {
  return 'ItemVariantDto(id: $id, itemVariantName: $itemVariantName, itemType: $itemType, maxItemNumber: $maxItemNumber, coef: $coef)';
}


}

/// @nodoc
abstract mixin class $ItemVariantDtoCopyWith<$Res>  {
  factory $ItemVariantDtoCopyWith(ItemVariantDto value, $Res Function(ItemVariantDto) _then) = _$ItemVariantDtoCopyWithImpl;
@useResult
$Res call({
 String id, String itemVariantName, int? itemType, int? maxItemNumber, double? coef
});




}
/// @nodoc
class _$ItemVariantDtoCopyWithImpl<$Res>
    implements $ItemVariantDtoCopyWith<$Res> {
  _$ItemVariantDtoCopyWithImpl(this._self, this._then);

  final ItemVariantDto _self;
  final $Res Function(ItemVariantDto) _then;

/// Create a copy of ItemVariantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemVariantName = null,Object? itemType = freezed,Object? maxItemNumber = freezed,Object? coef = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemVariantName: null == itemVariantName ? _self.itemVariantName : itemVariantName // ignore: cast_nullable_to_non_nullable
as String,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as int?,maxItemNumber: freezed == maxItemNumber ? _self.maxItemNumber : maxItemNumber // ignore: cast_nullable_to_non_nullable
as int?,coef: freezed == coef ? _self.coef : coef // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemVariantDto].
extension ItemVariantDtoPatterns on ItemVariantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemVariantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemVariantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemVariantDto value)  $default,){
final _that = this;
switch (_that) {
case _ItemVariantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemVariantDto value)?  $default,){
final _that = this;
switch (_that) {
case _ItemVariantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemVariantName,  int? itemType,  int? maxItemNumber,  double? coef)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemVariantDto() when $default != null:
return $default(_that.id,_that.itemVariantName,_that.itemType,_that.maxItemNumber,_that.coef);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemVariantName,  int? itemType,  int? maxItemNumber,  double? coef)  $default,) {final _that = this;
switch (_that) {
case _ItemVariantDto():
return $default(_that.id,_that.itemVariantName,_that.itemType,_that.maxItemNumber,_that.coef);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemVariantName,  int? itemType,  int? maxItemNumber,  double? coef)?  $default,) {final _that = this;
switch (_that) {
case _ItemVariantDto() when $default != null:
return $default(_that.id,_that.itemVariantName,_that.itemType,_that.maxItemNumber,_that.coef);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemVariantDto implements ItemVariantDto {
  const _ItemVariantDto({required this.id, required this.itemVariantName, this.itemType, this.maxItemNumber, this.coef});
  factory _ItemVariantDto.fromJson(Map<String, dynamic> json) => _$ItemVariantDtoFromJson(json);

@override final  String id;
@override final  String itemVariantName;
@override final  int? itemType;
@override final  int? maxItemNumber;
@override final  double? coef;

/// Create a copy of ItemVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemVariantDtoCopyWith<_ItemVariantDto> get copyWith => __$ItemVariantDtoCopyWithImpl<_ItemVariantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemVariantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemVariantDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemVariantName, itemVariantName) || other.itemVariantName == itemVariantName)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.maxItemNumber, maxItemNumber) || other.maxItemNumber == maxItemNumber)&&(identical(other.coef, coef) || other.coef == coef));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemVariantName,itemType,maxItemNumber,coef);

@override
String toString() {
  return 'ItemVariantDto(id: $id, itemVariantName: $itemVariantName, itemType: $itemType, maxItemNumber: $maxItemNumber, coef: $coef)';
}


}

/// @nodoc
abstract mixin class _$ItemVariantDtoCopyWith<$Res> implements $ItemVariantDtoCopyWith<$Res> {
  factory _$ItemVariantDtoCopyWith(_ItemVariantDto value, $Res Function(_ItemVariantDto) _then) = __$ItemVariantDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemVariantName, int? itemType, int? maxItemNumber, double? coef
});




}
/// @nodoc
class __$ItemVariantDtoCopyWithImpl<$Res>
    implements _$ItemVariantDtoCopyWith<$Res> {
  __$ItemVariantDtoCopyWithImpl(this._self, this._then);

  final _ItemVariantDto _self;
  final $Res Function(_ItemVariantDto) _then;

/// Create a copy of ItemVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemVariantName = null,Object? itemType = freezed,Object? maxItemNumber = freezed,Object? coef = freezed,}) {
  return _then(_ItemVariantDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemVariantName: null == itemVariantName ? _self.itemVariantName : itemVariantName // ignore: cast_nullable_to_non_nullable
as String,itemType: freezed == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as int?,maxItemNumber: freezed == maxItemNumber ? _self.maxItemNumber : maxItemNumber // ignore: cast_nullable_to_non_nullable
as int?,coef: freezed == coef ? _self.coef : coef // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$UrlLinkDto {

 String get id; String get urlTitle; String get urlLink;
/// Create a copy of UrlLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UrlLinkDtoCopyWith<UrlLinkDto> get copyWith => _$UrlLinkDtoCopyWithImpl<UrlLinkDto>(this as UrlLinkDto, _$identity);

  /// Serializes this UrlLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UrlLinkDto&&(identical(other.id, id) || other.id == id)&&(identical(other.urlTitle, urlTitle) || other.urlTitle == urlTitle)&&(identical(other.urlLink, urlLink) || other.urlLink == urlLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,urlTitle,urlLink);

@override
String toString() {
  return 'UrlLinkDto(id: $id, urlTitle: $urlTitle, urlLink: $urlLink)';
}


}

/// @nodoc
abstract mixin class $UrlLinkDtoCopyWith<$Res>  {
  factory $UrlLinkDtoCopyWith(UrlLinkDto value, $Res Function(UrlLinkDto) _then) = _$UrlLinkDtoCopyWithImpl;
@useResult
$Res call({
 String id, String urlTitle, String urlLink
});




}
/// @nodoc
class _$UrlLinkDtoCopyWithImpl<$Res>
    implements $UrlLinkDtoCopyWith<$Res> {
  _$UrlLinkDtoCopyWithImpl(this._self, this._then);

  final UrlLinkDto _self;
  final $Res Function(UrlLinkDto) _then;

/// Create a copy of UrlLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? urlTitle = null,Object? urlLink = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,urlTitle: null == urlTitle ? _self.urlTitle : urlTitle // ignore: cast_nullable_to_non_nullable
as String,urlLink: null == urlLink ? _self.urlLink : urlLink // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UrlLinkDto].
extension UrlLinkDtoPatterns on UrlLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UrlLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UrlLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UrlLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _UrlLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UrlLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _UrlLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String urlTitle,  String urlLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UrlLinkDto() when $default != null:
return $default(_that.id,_that.urlTitle,_that.urlLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String urlTitle,  String urlLink)  $default,) {final _that = this;
switch (_that) {
case _UrlLinkDto():
return $default(_that.id,_that.urlTitle,_that.urlLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String urlTitle,  String urlLink)?  $default,) {final _that = this;
switch (_that) {
case _UrlLinkDto() when $default != null:
return $default(_that.id,_that.urlTitle,_that.urlLink);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UrlLinkDto implements UrlLinkDto {
  const _UrlLinkDto({required this.id, required this.urlTitle, required this.urlLink});
  factory _UrlLinkDto.fromJson(Map<String, dynamic> json) => _$UrlLinkDtoFromJson(json);

@override final  String id;
@override final  String urlTitle;
@override final  String urlLink;

/// Create a copy of UrlLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UrlLinkDtoCopyWith<_UrlLinkDto> get copyWith => __$UrlLinkDtoCopyWithImpl<_UrlLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UrlLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UrlLinkDto&&(identical(other.id, id) || other.id == id)&&(identical(other.urlTitle, urlTitle) || other.urlTitle == urlTitle)&&(identical(other.urlLink, urlLink) || other.urlLink == urlLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,urlTitle,urlLink);

@override
String toString() {
  return 'UrlLinkDto(id: $id, urlTitle: $urlTitle, urlLink: $urlLink)';
}


}

/// @nodoc
abstract mixin class _$UrlLinkDtoCopyWith<$Res> implements $UrlLinkDtoCopyWith<$Res> {
  factory _$UrlLinkDtoCopyWith(_UrlLinkDto value, $Res Function(_UrlLinkDto) _then) = __$UrlLinkDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String urlTitle, String urlLink
});




}
/// @nodoc
class __$UrlLinkDtoCopyWithImpl<$Res>
    implements _$UrlLinkDtoCopyWith<$Res> {
  __$UrlLinkDtoCopyWithImpl(this._self, this._then);

  final _UrlLinkDto _self;
  final $Res Function(_UrlLinkDto) _then;

/// Create a copy of UrlLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? urlTitle = null,Object? urlLink = null,}) {
  return _then(_UrlLinkDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,urlTitle: null == urlTitle ? _self.urlTitle : urlTitle // ignore: cast_nullable_to_non_nullable
as String,urlLink: null == urlLink ? _self.urlLink : urlLink // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemFileDto {

 String get id; String get fileTitle; String? get fileAuthors; int? get filePublishedYear; String? get url;
/// Create a copy of ItemFileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemFileDtoCopyWith<ItemFileDto> get copyWith => _$ItemFileDtoCopyWithImpl<ItemFileDto>(this as ItemFileDto, _$identity);

  /// Serializes this ItemFileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemFileDto&&(identical(other.id, id) || other.id == id)&&(identical(other.fileTitle, fileTitle) || other.fileTitle == fileTitle)&&(identical(other.fileAuthors, fileAuthors) || other.fileAuthors == fileAuthors)&&(identical(other.filePublishedYear, filePublishedYear) || other.filePublishedYear == filePublishedYear)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fileTitle,fileAuthors,filePublishedYear,url);

@override
String toString() {
  return 'ItemFileDto(id: $id, fileTitle: $fileTitle, fileAuthors: $fileAuthors, filePublishedYear: $filePublishedYear, url: $url)';
}


}

/// @nodoc
abstract mixin class $ItemFileDtoCopyWith<$Res>  {
  factory $ItemFileDtoCopyWith(ItemFileDto value, $Res Function(ItemFileDto) _then) = _$ItemFileDtoCopyWithImpl;
@useResult
$Res call({
 String id, String fileTitle, String? fileAuthors, int? filePublishedYear, String? url
});




}
/// @nodoc
class _$ItemFileDtoCopyWithImpl<$Res>
    implements $ItemFileDtoCopyWith<$Res> {
  _$ItemFileDtoCopyWithImpl(this._self, this._then);

  final ItemFileDto _self;
  final $Res Function(ItemFileDto) _then;

/// Create a copy of ItemFileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fileTitle = null,Object? fileAuthors = freezed,Object? filePublishedYear = freezed,Object? url = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fileTitle: null == fileTitle ? _self.fileTitle : fileTitle // ignore: cast_nullable_to_non_nullable
as String,fileAuthors: freezed == fileAuthors ? _self.fileAuthors : fileAuthors // ignore: cast_nullable_to_non_nullable
as String?,filePublishedYear: freezed == filePublishedYear ? _self.filePublishedYear : filePublishedYear // ignore: cast_nullable_to_non_nullable
as int?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemFileDto].
extension ItemFileDtoPatterns on ItemFileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemFileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemFileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemFileDto value)  $default,){
final _that = this;
switch (_that) {
case _ItemFileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemFileDto value)?  $default,){
final _that = this;
switch (_that) {
case _ItemFileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fileTitle,  String? fileAuthors,  int? filePublishedYear,  String? url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemFileDto() when $default != null:
return $default(_that.id,_that.fileTitle,_that.fileAuthors,_that.filePublishedYear,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fileTitle,  String? fileAuthors,  int? filePublishedYear,  String? url)  $default,) {final _that = this;
switch (_that) {
case _ItemFileDto():
return $default(_that.id,_that.fileTitle,_that.fileAuthors,_that.filePublishedYear,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fileTitle,  String? fileAuthors,  int? filePublishedYear,  String? url)?  $default,) {final _that = this;
switch (_that) {
case _ItemFileDto() when $default != null:
return $default(_that.id,_that.fileTitle,_that.fileAuthors,_that.filePublishedYear,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemFileDto implements ItemFileDto {
  const _ItemFileDto({required this.id, required this.fileTitle, this.fileAuthors, this.filePublishedYear, this.url});
  factory _ItemFileDto.fromJson(Map<String, dynamic> json) => _$ItemFileDtoFromJson(json);

@override final  String id;
@override final  String fileTitle;
@override final  String? fileAuthors;
@override final  int? filePublishedYear;
@override final  String? url;

/// Create a copy of ItemFileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemFileDtoCopyWith<_ItemFileDto> get copyWith => __$ItemFileDtoCopyWithImpl<_ItemFileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemFileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemFileDto&&(identical(other.id, id) || other.id == id)&&(identical(other.fileTitle, fileTitle) || other.fileTitle == fileTitle)&&(identical(other.fileAuthors, fileAuthors) || other.fileAuthors == fileAuthors)&&(identical(other.filePublishedYear, filePublishedYear) || other.filePublishedYear == filePublishedYear)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fileTitle,fileAuthors,filePublishedYear,url);

@override
String toString() {
  return 'ItemFileDto(id: $id, fileTitle: $fileTitle, fileAuthors: $fileAuthors, filePublishedYear: $filePublishedYear, url: $url)';
}


}

/// @nodoc
abstract mixin class _$ItemFileDtoCopyWith<$Res> implements $ItemFileDtoCopyWith<$Res> {
  factory _$ItemFileDtoCopyWith(_ItemFileDto value, $Res Function(_ItemFileDto) _then) = __$ItemFileDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String fileTitle, String? fileAuthors, int? filePublishedYear, String? url
});




}
/// @nodoc
class __$ItemFileDtoCopyWithImpl<$Res>
    implements _$ItemFileDtoCopyWith<$Res> {
  __$ItemFileDtoCopyWithImpl(this._self, this._then);

  final _ItemFileDto _self;
  final $Res Function(_ItemFileDto) _then;

/// Create a copy of ItemFileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fileTitle = null,Object? fileAuthors = freezed,Object? filePublishedYear = freezed,Object? url = freezed,}) {
  return _then(_ItemFileDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fileTitle: null == fileTitle ? _self.fileTitle : fileTitle // ignore: cast_nullable_to_non_nullable
as String,fileAuthors: freezed == fileAuthors ? _self.fileAuthors : fileAuthors // ignore: cast_nullable_to_non_nullable
as String?,filePublishedYear: freezed == filePublishedYear ? _self.filePublishedYear : filePublishedYear // ignore: cast_nullable_to_non_nullable
as int?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CriteriaItemRecordDto {

 CriteriaItemDto get item; List<ItemVariantDto> get variants; List<UrlLinkDto> get links; List<ItemFileDto> get files;
/// Create a copy of CriteriaItemRecordDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CriteriaItemRecordDtoCopyWith<CriteriaItemRecordDto> get copyWith => _$CriteriaItemRecordDtoCopyWithImpl<CriteriaItemRecordDto>(this as CriteriaItemRecordDto, _$identity);

  /// Serializes this CriteriaItemRecordDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CriteriaItemRecordDto&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other.variants, variants)&&const DeepCollectionEquality().equals(other.links, links)&&const DeepCollectionEquality().equals(other.files, files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(variants),const DeepCollectionEquality().hash(links),const DeepCollectionEquality().hash(files));

@override
String toString() {
  return 'CriteriaItemRecordDto(item: $item, variants: $variants, links: $links, files: $files)';
}


}

/// @nodoc
abstract mixin class $CriteriaItemRecordDtoCopyWith<$Res>  {
  factory $CriteriaItemRecordDtoCopyWith(CriteriaItemRecordDto value, $Res Function(CriteriaItemRecordDto) _then) = _$CriteriaItemRecordDtoCopyWithImpl;
@useResult
$Res call({
 CriteriaItemDto item, List<ItemVariantDto> variants, List<UrlLinkDto> links, List<ItemFileDto> files
});


$CriteriaItemDtoCopyWith<$Res> get item;

}
/// @nodoc
class _$CriteriaItemRecordDtoCopyWithImpl<$Res>
    implements $CriteriaItemRecordDtoCopyWith<$Res> {
  _$CriteriaItemRecordDtoCopyWithImpl(this._self, this._then);

  final CriteriaItemRecordDto _self;
  final $Res Function(CriteriaItemRecordDto) _then;

/// Create a copy of CriteriaItemRecordDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? variants = null,Object? links = null,Object? files = null,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as CriteriaItemDto,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<ItemVariantDto>,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as List<UrlLinkDto>,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<ItemFileDto>,
  ));
}
/// Create a copy of CriteriaItemRecordDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CriteriaItemDtoCopyWith<$Res> get item {
  
  return $CriteriaItemDtoCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// Adds pattern-matching-related methods to [CriteriaItemRecordDto].
extension CriteriaItemRecordDtoPatterns on CriteriaItemRecordDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CriteriaItemRecordDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CriteriaItemRecordDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CriteriaItemRecordDto value)  $default,){
final _that = this;
switch (_that) {
case _CriteriaItemRecordDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CriteriaItemRecordDto value)?  $default,){
final _that = this;
switch (_that) {
case _CriteriaItemRecordDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CriteriaItemDto item,  List<ItemVariantDto> variants,  List<UrlLinkDto> links,  List<ItemFileDto> files)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CriteriaItemRecordDto() when $default != null:
return $default(_that.item,_that.variants,_that.links,_that.files);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CriteriaItemDto item,  List<ItemVariantDto> variants,  List<UrlLinkDto> links,  List<ItemFileDto> files)  $default,) {final _that = this;
switch (_that) {
case _CriteriaItemRecordDto():
return $default(_that.item,_that.variants,_that.links,_that.files);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CriteriaItemDto item,  List<ItemVariantDto> variants,  List<UrlLinkDto> links,  List<ItemFileDto> files)?  $default,) {final _that = this;
switch (_that) {
case _CriteriaItemRecordDto() when $default != null:
return $default(_that.item,_that.variants,_that.links,_that.files);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CriteriaItemRecordDto implements CriteriaItemRecordDto {
  const _CriteriaItemRecordDto({required this.item, final  List<ItemVariantDto> variants = const <ItemVariantDto>[], final  List<UrlLinkDto> links = const <UrlLinkDto>[], final  List<ItemFileDto> files = const <ItemFileDto>[]}): _variants = variants,_links = links,_files = files;
  factory _CriteriaItemRecordDto.fromJson(Map<String, dynamic> json) => _$CriteriaItemRecordDtoFromJson(json);

@override final  CriteriaItemDto item;
 final  List<ItemVariantDto> _variants;
@override@JsonKey() List<ItemVariantDto> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

 final  List<UrlLinkDto> _links;
@override@JsonKey() List<UrlLinkDto> get links {
  if (_links is EqualUnmodifiableListView) return _links;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_links);
}

 final  List<ItemFileDto> _files;
@override@JsonKey() List<ItemFileDto> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}


/// Create a copy of CriteriaItemRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CriteriaItemRecordDtoCopyWith<_CriteriaItemRecordDto> get copyWith => __$CriteriaItemRecordDtoCopyWithImpl<_CriteriaItemRecordDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CriteriaItemRecordDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CriteriaItemRecordDto&&(identical(other.item, item) || other.item == item)&&const DeepCollectionEquality().equals(other._variants, _variants)&&const DeepCollectionEquality().equals(other._links, _links)&&const DeepCollectionEquality().equals(other._files, _files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,const DeepCollectionEquality().hash(_variants),const DeepCollectionEquality().hash(_links),const DeepCollectionEquality().hash(_files));

@override
String toString() {
  return 'CriteriaItemRecordDto(item: $item, variants: $variants, links: $links, files: $files)';
}


}

/// @nodoc
abstract mixin class _$CriteriaItemRecordDtoCopyWith<$Res> implements $CriteriaItemRecordDtoCopyWith<$Res> {
  factory _$CriteriaItemRecordDtoCopyWith(_CriteriaItemRecordDto value, $Res Function(_CriteriaItemRecordDto) _then) = __$CriteriaItemRecordDtoCopyWithImpl;
@override @useResult
$Res call({
 CriteriaItemDto item, List<ItemVariantDto> variants, List<UrlLinkDto> links, List<ItemFileDto> files
});


@override $CriteriaItemDtoCopyWith<$Res> get item;

}
/// @nodoc
class __$CriteriaItemRecordDtoCopyWithImpl<$Res>
    implements _$CriteriaItemRecordDtoCopyWith<$Res> {
  __$CriteriaItemRecordDtoCopyWithImpl(this._self, this._then);

  final _CriteriaItemRecordDto _self;
  final $Res Function(_CriteriaItemRecordDto) _then;

/// Create a copy of CriteriaItemRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? variants = null,Object? links = null,Object? files = null,}) {
  return _then(_CriteriaItemRecordDto(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as CriteriaItemDto,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<ItemVariantDto>,links: null == links ? _self._links : links // ignore: cast_nullable_to_non_nullable
as List<UrlLinkDto>,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<ItemFileDto>,
  ));
}

/// Create a copy of CriteriaItemRecordDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CriteriaItemDtoCopyWith<$Res> get item {
  
  return $CriteriaItemDtoCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}


/// @nodoc
mixin _$SaveItemDto {

 bool get checked; int get itemNumber; String get itemVariantId;
/// Create a copy of SaveItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveItemDtoCopyWith<SaveItemDto> get copyWith => _$SaveItemDtoCopyWithImpl<SaveItemDto>(this as SaveItemDto, _$identity);

  /// Serializes this SaveItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveItemDto&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.itemNumber, itemNumber) || other.itemNumber == itemNumber)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,checked,itemNumber,itemVariantId);

@override
String toString() {
  return 'SaveItemDto(checked: $checked, itemNumber: $itemNumber, itemVariantId: $itemVariantId)';
}


}

/// @nodoc
abstract mixin class $SaveItemDtoCopyWith<$Res>  {
  factory $SaveItemDtoCopyWith(SaveItemDto value, $Res Function(SaveItemDto) _then) = _$SaveItemDtoCopyWithImpl;
@useResult
$Res call({
 bool checked, int itemNumber, String itemVariantId
});




}
/// @nodoc
class _$SaveItemDtoCopyWithImpl<$Res>
    implements $SaveItemDtoCopyWith<$Res> {
  _$SaveItemDtoCopyWithImpl(this._self, this._then);

  final SaveItemDto _self;
  final $Res Function(SaveItemDto) _then;

/// Create a copy of SaveItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? checked = null,Object? itemNumber = null,Object? itemVariantId = null,}) {
  return _then(_self.copyWith(
checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,itemNumber: null == itemNumber ? _self.itemNumber : itemNumber // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveItemDto].
extension SaveItemDtoPatterns on SaveItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveItemDto value)  $default,){
final _that = this;
switch (_that) {
case _SaveItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _SaveItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool checked,  int itemNumber,  String itemVariantId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveItemDto() when $default != null:
return $default(_that.checked,_that.itemNumber,_that.itemVariantId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool checked,  int itemNumber,  String itemVariantId)  $default,) {final _that = this;
switch (_that) {
case _SaveItemDto():
return $default(_that.checked,_that.itemNumber,_that.itemVariantId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool checked,  int itemNumber,  String itemVariantId)?  $default,) {final _that = this;
switch (_that) {
case _SaveItemDto() when $default != null:
return $default(_that.checked,_that.itemNumber,_that.itemVariantId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveItemDto implements SaveItemDto {
  const _SaveItemDto({required this.checked, required this.itemNumber, required this.itemVariantId});
  factory _SaveItemDto.fromJson(Map<String, dynamic> json) => _$SaveItemDtoFromJson(json);

@override final  bool checked;
@override final  int itemNumber;
@override final  String itemVariantId;

/// Create a copy of SaveItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveItemDtoCopyWith<_SaveItemDto> get copyWith => __$SaveItemDtoCopyWithImpl<_SaveItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveItemDto&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.itemNumber, itemNumber) || other.itemNumber == itemNumber)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,checked,itemNumber,itemVariantId);

@override
String toString() {
  return 'SaveItemDto(checked: $checked, itemNumber: $itemNumber, itemVariantId: $itemVariantId)';
}


}

/// @nodoc
abstract mixin class _$SaveItemDtoCopyWith<$Res> implements $SaveItemDtoCopyWith<$Res> {
  factory _$SaveItemDtoCopyWith(_SaveItemDto value, $Res Function(_SaveItemDto) _then) = __$SaveItemDtoCopyWithImpl;
@override @useResult
$Res call({
 bool checked, int itemNumber, String itemVariantId
});




}
/// @nodoc
class __$SaveItemDtoCopyWithImpl<$Res>
    implements _$SaveItemDtoCopyWith<$Res> {
  __$SaveItemDtoCopyWithImpl(this._self, this._then);

  final _SaveItemDto _self;
  final $Res Function(_SaveItemDto) _then;

/// Create a copy of SaveItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? checked = null,Object? itemNumber = null,Object? itemVariantId = null,}) {
  return _then(_SaveItemDto(
checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,itemNumber: null == itemNumber ? _self.itemNumber : itemNumber // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SaveLinkDto {

 String get urlTitle; String get urlLink;
/// Create a copy of SaveLinkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveLinkDtoCopyWith<SaveLinkDto> get copyWith => _$SaveLinkDtoCopyWithImpl<SaveLinkDto>(this as SaveLinkDto, _$identity);

  /// Serializes this SaveLinkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveLinkDto&&(identical(other.urlTitle, urlTitle) || other.urlTitle == urlTitle)&&(identical(other.urlLink, urlLink) || other.urlLink == urlLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,urlTitle,urlLink);

@override
String toString() {
  return 'SaveLinkDto(urlTitle: $urlTitle, urlLink: $urlLink)';
}


}

/// @nodoc
abstract mixin class $SaveLinkDtoCopyWith<$Res>  {
  factory $SaveLinkDtoCopyWith(SaveLinkDto value, $Res Function(SaveLinkDto) _then) = _$SaveLinkDtoCopyWithImpl;
@useResult
$Res call({
 String urlTitle, String urlLink
});




}
/// @nodoc
class _$SaveLinkDtoCopyWithImpl<$Res>
    implements $SaveLinkDtoCopyWith<$Res> {
  _$SaveLinkDtoCopyWithImpl(this._self, this._then);

  final SaveLinkDto _self;
  final $Res Function(SaveLinkDto) _then;

/// Create a copy of SaveLinkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? urlTitle = null,Object? urlLink = null,}) {
  return _then(_self.copyWith(
urlTitle: null == urlTitle ? _self.urlTitle : urlTitle // ignore: cast_nullable_to_non_nullable
as String,urlLink: null == urlLink ? _self.urlLink : urlLink // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveLinkDto].
extension SaveLinkDtoPatterns on SaveLinkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveLinkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveLinkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveLinkDto value)  $default,){
final _that = this;
switch (_that) {
case _SaveLinkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveLinkDto value)?  $default,){
final _that = this;
switch (_that) {
case _SaveLinkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String urlTitle,  String urlLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveLinkDto() when $default != null:
return $default(_that.urlTitle,_that.urlLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String urlTitle,  String urlLink)  $default,) {final _that = this;
switch (_that) {
case _SaveLinkDto():
return $default(_that.urlTitle,_that.urlLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String urlTitle,  String urlLink)?  $default,) {final _that = this;
switch (_that) {
case _SaveLinkDto() when $default != null:
return $default(_that.urlTitle,_that.urlLink);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveLinkDto implements SaveLinkDto {
  const _SaveLinkDto({required this.urlTitle, required this.urlLink});
  factory _SaveLinkDto.fromJson(Map<String, dynamic> json) => _$SaveLinkDtoFromJson(json);

@override final  String urlTitle;
@override final  String urlLink;

/// Create a copy of SaveLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveLinkDtoCopyWith<_SaveLinkDto> get copyWith => __$SaveLinkDtoCopyWithImpl<_SaveLinkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveLinkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveLinkDto&&(identical(other.urlTitle, urlTitle) || other.urlTitle == urlTitle)&&(identical(other.urlLink, urlLink) || other.urlLink == urlLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,urlTitle,urlLink);

@override
String toString() {
  return 'SaveLinkDto(urlTitle: $urlTitle, urlLink: $urlLink)';
}


}

/// @nodoc
abstract mixin class _$SaveLinkDtoCopyWith<$Res> implements $SaveLinkDtoCopyWith<$Res> {
  factory _$SaveLinkDtoCopyWith(_SaveLinkDto value, $Res Function(_SaveLinkDto) _then) = __$SaveLinkDtoCopyWithImpl;
@override @useResult
$Res call({
 String urlTitle, String urlLink
});




}
/// @nodoc
class __$SaveLinkDtoCopyWithImpl<$Res>
    implements _$SaveLinkDtoCopyWith<$Res> {
  __$SaveLinkDtoCopyWithImpl(this._self, this._then);

  final _SaveLinkDto _self;
  final $Res Function(_SaveLinkDto) _then;

/// Create a copy of SaveLinkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? urlTitle = null,Object? urlLink = null,}) {
  return _then(_SaveLinkDto(
urlTitle: null == urlTitle ? _self.urlTitle : urlTitle // ignore: cast_nullable_to_non_nullable
as String,urlLink: null == urlLink ? _self.urlLink : urlLink // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SaveTestDto {

 String get testName; String get note; String get createDateTime; bool get inArchive;
/// Create a copy of SaveTestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveTestDtoCopyWith<SaveTestDto> get copyWith => _$SaveTestDtoCopyWithImpl<SaveTestDto>(this as SaveTestDto, _$identity);

  /// Serializes this SaveTestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveTestDto&&(identical(other.testName, testName) || other.testName == testName)&&(identical(other.note, note) || other.note == note)&&(identical(other.createDateTime, createDateTime) || other.createDateTime == createDateTime)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,testName,note,createDateTime,inArchive);

@override
String toString() {
  return 'SaveTestDto(testName: $testName, note: $note, createDateTime: $createDateTime, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class $SaveTestDtoCopyWith<$Res>  {
  factory $SaveTestDtoCopyWith(SaveTestDto value, $Res Function(SaveTestDto) _then) = _$SaveTestDtoCopyWithImpl;
@useResult
$Res call({
 String testName, String note, String createDateTime, bool inArchive
});




}
/// @nodoc
class _$SaveTestDtoCopyWithImpl<$Res>
    implements $SaveTestDtoCopyWith<$Res> {
  _$SaveTestDtoCopyWithImpl(this._self, this._then);

  final SaveTestDto _self;
  final $Res Function(SaveTestDto) _then;

/// Create a copy of SaveTestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? testName = null,Object? note = null,Object? createDateTime = null,Object? inArchive = null,}) {
  return _then(_self.copyWith(
testName: null == testName ? _self.testName : testName // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createDateTime: null == createDateTime ? _self.createDateTime : createDateTime // ignore: cast_nullable_to_non_nullable
as String,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveTestDto].
extension SaveTestDtoPatterns on SaveTestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveTestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveTestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveTestDto value)  $default,){
final _that = this;
switch (_that) {
case _SaveTestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveTestDto value)?  $default,){
final _that = this;
switch (_that) {
case _SaveTestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String testName,  String note,  String createDateTime,  bool inArchive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveTestDto() when $default != null:
return $default(_that.testName,_that.note,_that.createDateTime,_that.inArchive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String testName,  String note,  String createDateTime,  bool inArchive)  $default,) {final _that = this;
switch (_that) {
case _SaveTestDto():
return $default(_that.testName,_that.note,_that.createDateTime,_that.inArchive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String testName,  String note,  String createDateTime,  bool inArchive)?  $default,) {final _that = this;
switch (_that) {
case _SaveTestDto() when $default != null:
return $default(_that.testName,_that.note,_that.createDateTime,_that.inArchive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveTestDto implements SaveTestDto {
  const _SaveTestDto({required this.testName, required this.note, required this.createDateTime, required this.inArchive});
  factory _SaveTestDto.fromJson(Map<String, dynamic> json) => _$SaveTestDtoFromJson(json);

@override final  String testName;
@override final  String note;
@override final  String createDateTime;
@override final  bool inArchive;

/// Create a copy of SaveTestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveTestDtoCopyWith<_SaveTestDto> get copyWith => __$SaveTestDtoCopyWithImpl<_SaveTestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveTestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveTestDto&&(identical(other.testName, testName) || other.testName == testName)&&(identical(other.note, note) || other.note == note)&&(identical(other.createDateTime, createDateTime) || other.createDateTime == createDateTime)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,testName,note,createDateTime,inArchive);

@override
String toString() {
  return 'SaveTestDto(testName: $testName, note: $note, createDateTime: $createDateTime, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class _$SaveTestDtoCopyWith<$Res> implements $SaveTestDtoCopyWith<$Res> {
  factory _$SaveTestDtoCopyWith(_SaveTestDto value, $Res Function(_SaveTestDto) _then) = __$SaveTestDtoCopyWithImpl;
@override @useResult
$Res call({
 String testName, String note, String createDateTime, bool inArchive
});




}
/// @nodoc
class __$SaveTestDtoCopyWithImpl<$Res>
    implements _$SaveTestDtoCopyWith<$Res> {
  __$SaveTestDtoCopyWithImpl(this._self, this._then);

  final _SaveTestDto _self;
  final $Res Function(_SaveTestDto) _then;

/// Create a copy of SaveTestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? testName = null,Object? note = null,Object? createDateTime = null,Object? inArchive = null,}) {
  return _then(_SaveTestDto(
testName: null == testName ? _self.testName : testName // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createDateTime: null == createDateTime ? _self.createDateTime : createDateTime // ignore: cast_nullable_to_non_nullable
as String,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SaveThemeDto {

 String get themeName; bool get inArchive;
/// Create a copy of SaveThemeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveThemeDtoCopyWith<SaveThemeDto> get copyWith => _$SaveThemeDtoCopyWithImpl<SaveThemeDto>(this as SaveThemeDto, _$identity);

  /// Serializes this SaveThemeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveThemeDto&&(identical(other.themeName, themeName) || other.themeName == themeName)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeName,inArchive);

@override
String toString() {
  return 'SaveThemeDto(themeName: $themeName, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class $SaveThemeDtoCopyWith<$Res>  {
  factory $SaveThemeDtoCopyWith(SaveThemeDto value, $Res Function(SaveThemeDto) _then) = _$SaveThemeDtoCopyWithImpl;
@useResult
$Res call({
 String themeName, bool inArchive
});




}
/// @nodoc
class _$SaveThemeDtoCopyWithImpl<$Res>
    implements $SaveThemeDtoCopyWith<$Res> {
  _$SaveThemeDtoCopyWithImpl(this._self, this._then);

  final SaveThemeDto _self;
  final $Res Function(SaveThemeDto) _then;

/// Create a copy of SaveThemeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeName = null,Object? inArchive = null,}) {
  return _then(_self.copyWith(
themeName: null == themeName ? _self.themeName : themeName // ignore: cast_nullable_to_non_nullable
as String,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveThemeDto].
extension SaveThemeDtoPatterns on SaveThemeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveThemeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveThemeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveThemeDto value)  $default,){
final _that = this;
switch (_that) {
case _SaveThemeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveThemeDto value)?  $default,){
final _that = this;
switch (_that) {
case _SaveThemeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String themeName,  bool inArchive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveThemeDto() when $default != null:
return $default(_that.themeName,_that.inArchive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String themeName,  bool inArchive)  $default,) {final _that = this;
switch (_that) {
case _SaveThemeDto():
return $default(_that.themeName,_that.inArchive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String themeName,  bool inArchive)?  $default,) {final _that = this;
switch (_that) {
case _SaveThemeDto() when $default != null:
return $default(_that.themeName,_that.inArchive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveThemeDto implements SaveThemeDto {
  const _SaveThemeDto({required this.themeName, required this.inArchive});
  factory _SaveThemeDto.fromJson(Map<String, dynamic> json) => _$SaveThemeDtoFromJson(json);

@override final  String themeName;
@override final  bool inArchive;

/// Create a copy of SaveThemeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveThemeDtoCopyWith<_SaveThemeDto> get copyWith => __$SaveThemeDtoCopyWithImpl<_SaveThemeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveThemeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveThemeDto&&(identical(other.themeName, themeName) || other.themeName == themeName)&&(identical(other.inArchive, inArchive) || other.inArchive == inArchive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeName,inArchive);

@override
String toString() {
  return 'SaveThemeDto(themeName: $themeName, inArchive: $inArchive)';
}


}

/// @nodoc
abstract mixin class _$SaveThemeDtoCopyWith<$Res> implements $SaveThemeDtoCopyWith<$Res> {
  factory _$SaveThemeDtoCopyWith(_SaveThemeDto value, $Res Function(_SaveThemeDto) _then) = __$SaveThemeDtoCopyWithImpl;
@override @useResult
$Res call({
 String themeName, bool inArchive
});




}
/// @nodoc
class __$SaveThemeDtoCopyWithImpl<$Res>
    implements _$SaveThemeDtoCopyWith<$Res> {
  __$SaveThemeDtoCopyWithImpl(this._self, this._then);

  final _SaveThemeDto _self;
  final $Res Function(_SaveThemeDto) _then;

/// Create a copy of SaveThemeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeName = null,Object? inArchive = null,}) {
  return _then(_SaveThemeDto(
themeName: null == themeName ? _self.themeName : themeName // ignore: cast_nullable_to_non_nullable
as String,inArchive: null == inArchive ? _self.inArchive : inArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SaveQuestionDto {

 String get question; List<String> get answers; int get rightAnswerNumber;
/// Create a copy of SaveQuestionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveQuestionDtoCopyWith<SaveQuestionDto> get copyWith => _$SaveQuestionDtoCopyWithImpl<SaveQuestionDto>(this as SaveQuestionDto, _$identity);

  /// Serializes this SaveQuestionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveQuestionDto&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.rightAnswerNumber, rightAnswerNumber) || other.rightAnswerNumber == rightAnswerNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,const DeepCollectionEquality().hash(answers),rightAnswerNumber);

@override
String toString() {
  return 'SaveQuestionDto(question: $question, answers: $answers, rightAnswerNumber: $rightAnswerNumber)';
}


}

/// @nodoc
abstract mixin class $SaveQuestionDtoCopyWith<$Res>  {
  factory $SaveQuestionDtoCopyWith(SaveQuestionDto value, $Res Function(SaveQuestionDto) _then) = _$SaveQuestionDtoCopyWithImpl;
@useResult
$Res call({
 String question, List<String> answers, int rightAnswerNumber
});




}
/// @nodoc
class _$SaveQuestionDtoCopyWithImpl<$Res>
    implements $SaveQuestionDtoCopyWith<$Res> {
  _$SaveQuestionDtoCopyWithImpl(this._self, this._then);

  final SaveQuestionDto _self;
  final $Res Function(SaveQuestionDto) _then;

/// Create a copy of SaveQuestionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? answers = null,Object? rightAnswerNumber = null,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<String>,rightAnswerNumber: null == rightAnswerNumber ? _self.rightAnswerNumber : rightAnswerNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveQuestionDto].
extension SaveQuestionDtoPatterns on SaveQuestionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveQuestionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveQuestionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveQuestionDto value)  $default,){
final _that = this;
switch (_that) {
case _SaveQuestionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveQuestionDto value)?  $default,){
final _that = this;
switch (_that) {
case _SaveQuestionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  List<String> answers,  int rightAnswerNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveQuestionDto() when $default != null:
return $default(_that.question,_that.answers,_that.rightAnswerNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  List<String> answers,  int rightAnswerNumber)  $default,) {final _that = this;
switch (_that) {
case _SaveQuestionDto():
return $default(_that.question,_that.answers,_that.rightAnswerNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  List<String> answers,  int rightAnswerNumber)?  $default,) {final _that = this;
switch (_that) {
case _SaveQuestionDto() when $default != null:
return $default(_that.question,_that.answers,_that.rightAnswerNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveQuestionDto implements SaveQuestionDto {
  const _SaveQuestionDto({required this.question, required final  List<String> answers, required this.rightAnswerNumber}): _answers = answers;
  factory _SaveQuestionDto.fromJson(Map<String, dynamic> json) => _$SaveQuestionDtoFromJson(json);

@override final  String question;
 final  List<String> _answers;
@override List<String> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

@override final  int rightAnswerNumber;

/// Create a copy of SaveQuestionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveQuestionDtoCopyWith<_SaveQuestionDto> get copyWith => __$SaveQuestionDtoCopyWithImpl<_SaveQuestionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveQuestionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveQuestionDto&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.rightAnswerNumber, rightAnswerNumber) || other.rightAnswerNumber == rightAnswerNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,const DeepCollectionEquality().hash(_answers),rightAnswerNumber);

@override
String toString() {
  return 'SaveQuestionDto(question: $question, answers: $answers, rightAnswerNumber: $rightAnswerNumber)';
}


}

/// @nodoc
abstract mixin class _$SaveQuestionDtoCopyWith<$Res> implements $SaveQuestionDtoCopyWith<$Res> {
  factory _$SaveQuestionDtoCopyWith(_SaveQuestionDto value, $Res Function(_SaveQuestionDto) _then) = __$SaveQuestionDtoCopyWithImpl;
@override @useResult
$Res call({
 String question, List<String> answers, int rightAnswerNumber
});




}
/// @nodoc
class __$SaveQuestionDtoCopyWithImpl<$Res>
    implements _$SaveQuestionDtoCopyWith<$Res> {
  __$SaveQuestionDtoCopyWithImpl(this._self, this._then);

  final _SaveQuestionDto _self;
  final $Res Function(_SaveQuestionDto) _then;

/// Create a copy of SaveQuestionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? answers = null,Object? rightAnswerNumber = null,}) {
  return _then(_SaveQuestionDto(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<String>,rightAnswerNumber: null == rightAnswerNumber ? _self.rightAnswerNumber : rightAnswerNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
