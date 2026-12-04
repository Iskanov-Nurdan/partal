// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grades_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SemesterDto {

 String get id; String get name; bool get isCurrent;
/// Create a copy of SemesterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SemesterDtoCopyWith<SemesterDto> get copyWith => _$SemesterDtoCopyWithImpl<SemesterDto>(this as SemesterDto, _$identity);

  /// Serializes this SemesterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SemesterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isCurrent);

@override
String toString() {
  return 'SemesterDto(id: $id, name: $name, isCurrent: $isCurrent)';
}


}

/// @nodoc
abstract mixin class $SemesterDtoCopyWith<$Res>  {
  factory $SemesterDtoCopyWith(SemesterDto value, $Res Function(SemesterDto) _then) = _$SemesterDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool isCurrent
});




}
/// @nodoc
class _$SemesterDtoCopyWithImpl<$Res>
    implements $SemesterDtoCopyWith<$Res> {
  _$SemesterDtoCopyWithImpl(this._self, this._then);

  final SemesterDto _self;
  final $Res Function(SemesterDto) _then;

/// Create a copy of SemesterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? isCurrent = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SemesterDto].
extension SemesterDtoPatterns on SemesterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SemesterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SemesterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SemesterDto value)  $default,){
final _that = this;
switch (_that) {
case _SemesterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SemesterDto value)?  $default,){
final _that = this;
switch (_that) {
case _SemesterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool isCurrent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SemesterDto() when $default != null:
return $default(_that.id,_that.name,_that.isCurrent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool isCurrent)  $default,) {final _that = this;
switch (_that) {
case _SemesterDto():
return $default(_that.id,_that.name,_that.isCurrent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool isCurrent)?  $default,) {final _that = this;
switch (_that) {
case _SemesterDto() when $default != null:
return $default(_that.id,_that.name,_that.isCurrent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SemesterDto implements SemesterDto {
  const _SemesterDto({required this.id, required this.name, this.isCurrent = false});
  factory _SemesterDto.fromJson(Map<String, dynamic> json) => _$SemesterDtoFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey() final  bool isCurrent;

/// Create a copy of SemesterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SemesterDtoCopyWith<_SemesterDto> get copyWith => __$SemesterDtoCopyWithImpl<_SemesterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SemesterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SemesterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isCurrent);

@override
String toString() {
  return 'SemesterDto(id: $id, name: $name, isCurrent: $isCurrent)';
}


}

/// @nodoc
abstract mixin class _$SemesterDtoCopyWith<$Res> implements $SemesterDtoCopyWith<$Res> {
  factory _$SemesterDtoCopyWith(_SemesterDto value, $Res Function(_SemesterDto) _then) = __$SemesterDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool isCurrent
});




}
/// @nodoc
class __$SemesterDtoCopyWithImpl<$Res>
    implements _$SemesterDtoCopyWith<$Res> {
  __$SemesterDtoCopyWithImpl(this._self, this._then);

  final _SemesterDto _self;
  final $Res Function(_SemesterDto) _then;

/// Create a copy of SemesterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? isCurrent = null,}) {
  return _then(_SemesterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MarkDto {

 String get subjectName; String? get examTypeName; double? get mark1; double? get mark2; double? get rExam; double? get ball; String? get estimationName; bool get nbDopusk;
/// Create a copy of MarkDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkDtoCopyWith<MarkDto> get copyWith => _$MarkDtoCopyWithImpl<MarkDto>(this as MarkDto, _$identity);

  /// Serializes this MarkDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkDto&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.examTypeName, examTypeName) || other.examTypeName == examTypeName)&&(identical(other.mark1, mark1) || other.mark1 == mark1)&&(identical(other.mark2, mark2) || other.mark2 == mark2)&&(identical(other.rExam, rExam) || other.rExam == rExam)&&(identical(other.ball, ball) || other.ball == ball)&&(identical(other.estimationName, estimationName) || other.estimationName == estimationName)&&(identical(other.nbDopusk, nbDopusk) || other.nbDopusk == nbDopusk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectName,examTypeName,mark1,mark2,rExam,ball,estimationName,nbDopusk);

@override
String toString() {
  return 'MarkDto(subjectName: $subjectName, examTypeName: $examTypeName, mark1: $mark1, mark2: $mark2, rExam: $rExam, ball: $ball, estimationName: $estimationName, nbDopusk: $nbDopusk)';
}


}

/// @nodoc
abstract mixin class $MarkDtoCopyWith<$Res>  {
  factory $MarkDtoCopyWith(MarkDto value, $Res Function(MarkDto) _then) = _$MarkDtoCopyWithImpl;
@useResult
$Res call({
 String subjectName, String? examTypeName, double? mark1, double? mark2, double? rExam, double? ball, String? estimationName, bool nbDopusk
});




}
/// @nodoc
class _$MarkDtoCopyWithImpl<$Res>
    implements $MarkDtoCopyWith<$Res> {
  _$MarkDtoCopyWithImpl(this._self, this._then);

  final MarkDto _self;
  final $Res Function(MarkDto) _then;

/// Create a copy of MarkDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjectName = null,Object? examTypeName = freezed,Object? mark1 = freezed,Object? mark2 = freezed,Object? rExam = freezed,Object? ball = freezed,Object? estimationName = freezed,Object? nbDopusk = null,}) {
  return _then(_self.copyWith(
subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,examTypeName: freezed == examTypeName ? _self.examTypeName : examTypeName // ignore: cast_nullable_to_non_nullable
as String?,mark1: freezed == mark1 ? _self.mark1 : mark1 // ignore: cast_nullable_to_non_nullable
as double?,mark2: freezed == mark2 ? _self.mark2 : mark2 // ignore: cast_nullable_to_non_nullable
as double?,rExam: freezed == rExam ? _self.rExam : rExam // ignore: cast_nullable_to_non_nullable
as double?,ball: freezed == ball ? _self.ball : ball // ignore: cast_nullable_to_non_nullable
as double?,estimationName: freezed == estimationName ? _self.estimationName : estimationName // ignore: cast_nullable_to_non_nullable
as String?,nbDopusk: null == nbDopusk ? _self.nbDopusk : nbDopusk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkDto].
extension MarkDtoPatterns on MarkDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkDto value)  $default,){
final _that = this;
switch (_that) {
case _MarkDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkDto value)?  $default,){
final _that = this;
switch (_that) {
case _MarkDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subjectName,  String? examTypeName,  double? mark1,  double? mark2,  double? rExam,  double? ball,  String? estimationName,  bool nbDopusk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkDto() when $default != null:
return $default(_that.subjectName,_that.examTypeName,_that.mark1,_that.mark2,_that.rExam,_that.ball,_that.estimationName,_that.nbDopusk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subjectName,  String? examTypeName,  double? mark1,  double? mark2,  double? rExam,  double? ball,  String? estimationName,  bool nbDopusk)  $default,) {final _that = this;
switch (_that) {
case _MarkDto():
return $default(_that.subjectName,_that.examTypeName,_that.mark1,_that.mark2,_that.rExam,_that.ball,_that.estimationName,_that.nbDopusk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subjectName,  String? examTypeName,  double? mark1,  double? mark2,  double? rExam,  double? ball,  String? estimationName,  bool nbDopusk)?  $default,) {final _that = this;
switch (_that) {
case _MarkDto() when $default != null:
return $default(_that.subjectName,_that.examTypeName,_that.mark1,_that.mark2,_that.rExam,_that.ball,_that.estimationName,_that.nbDopusk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkDto implements MarkDto {
  const _MarkDto({required this.subjectName, this.examTypeName, this.mark1, this.mark2, this.rExam, this.ball, this.estimationName, this.nbDopusk = true});
  factory _MarkDto.fromJson(Map<String, dynamic> json) => _$MarkDtoFromJson(json);

@override final  String subjectName;
@override final  String? examTypeName;
@override final  double? mark1;
@override final  double? mark2;
@override final  double? rExam;
@override final  double? ball;
@override final  String? estimationName;
@override@JsonKey() final  bool nbDopusk;

/// Create a copy of MarkDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkDtoCopyWith<_MarkDto> get copyWith => __$MarkDtoCopyWithImpl<_MarkDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkDto&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.examTypeName, examTypeName) || other.examTypeName == examTypeName)&&(identical(other.mark1, mark1) || other.mark1 == mark1)&&(identical(other.mark2, mark2) || other.mark2 == mark2)&&(identical(other.rExam, rExam) || other.rExam == rExam)&&(identical(other.ball, ball) || other.ball == ball)&&(identical(other.estimationName, estimationName) || other.estimationName == estimationName)&&(identical(other.nbDopusk, nbDopusk) || other.nbDopusk == nbDopusk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectName,examTypeName,mark1,mark2,rExam,ball,estimationName,nbDopusk);

@override
String toString() {
  return 'MarkDto(subjectName: $subjectName, examTypeName: $examTypeName, mark1: $mark1, mark2: $mark2, rExam: $rExam, ball: $ball, estimationName: $estimationName, nbDopusk: $nbDopusk)';
}


}

/// @nodoc
abstract mixin class _$MarkDtoCopyWith<$Res> implements $MarkDtoCopyWith<$Res> {
  factory _$MarkDtoCopyWith(_MarkDto value, $Res Function(_MarkDto) _then) = __$MarkDtoCopyWithImpl;
@override @useResult
$Res call({
 String subjectName, String? examTypeName, double? mark1, double? mark2, double? rExam, double? ball, String? estimationName, bool nbDopusk
});




}
/// @nodoc
class __$MarkDtoCopyWithImpl<$Res>
    implements _$MarkDtoCopyWith<$Res> {
  __$MarkDtoCopyWithImpl(this._self, this._then);

  final _MarkDto _self;
  final $Res Function(_MarkDto) _then;

/// Create a copy of MarkDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjectName = null,Object? examTypeName = freezed,Object? mark1 = freezed,Object? mark2 = freezed,Object? rExam = freezed,Object? ball = freezed,Object? estimationName = freezed,Object? nbDopusk = null,}) {
  return _then(_MarkDto(
subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,examTypeName: freezed == examTypeName ? _self.examTypeName : examTypeName // ignore: cast_nullable_to_non_nullable
as String?,mark1: freezed == mark1 ? _self.mark1 : mark1 // ignore: cast_nullable_to_non_nullable
as double?,mark2: freezed == mark2 ? _self.mark2 : mark2 // ignore: cast_nullable_to_non_nullable
as double?,rExam: freezed == rExam ? _self.rExam : rExam // ignore: cast_nullable_to_non_nullable
as double?,ball: freezed == ball ? _self.ball : ball // ignore: cast_nullable_to_non_nullable
as double?,estimationName: freezed == estimationName ? _self.estimationName : estimationName // ignore: cast_nullable_to_non_nullable
as String?,nbDopusk: null == nbDopusk ? _self.nbDopusk : nbDopusk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ElbookDto {

 List<MarkDto> get markMagList;
/// Create a copy of ElbookDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ElbookDtoCopyWith<ElbookDto> get copyWith => _$ElbookDtoCopyWithImpl<ElbookDto>(this as ElbookDto, _$identity);

  /// Serializes this ElbookDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ElbookDto&&const DeepCollectionEquality().equals(other.markMagList, markMagList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(markMagList));

@override
String toString() {
  return 'ElbookDto(markMagList: $markMagList)';
}


}

/// @nodoc
abstract mixin class $ElbookDtoCopyWith<$Res>  {
  factory $ElbookDtoCopyWith(ElbookDto value, $Res Function(ElbookDto) _then) = _$ElbookDtoCopyWithImpl;
@useResult
$Res call({
 List<MarkDto> markMagList
});




}
/// @nodoc
class _$ElbookDtoCopyWithImpl<$Res>
    implements $ElbookDtoCopyWith<$Res> {
  _$ElbookDtoCopyWithImpl(this._self, this._then);

  final ElbookDto _self;
  final $Res Function(ElbookDto) _then;

/// Create a copy of ElbookDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? markMagList = null,}) {
  return _then(_self.copyWith(
markMagList: null == markMagList ? _self.markMagList : markMagList // ignore: cast_nullable_to_non_nullable
as List<MarkDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ElbookDto].
extension ElbookDtoPatterns on ElbookDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ElbookDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ElbookDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ElbookDto value)  $default,){
final _that = this;
switch (_that) {
case _ElbookDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ElbookDto value)?  $default,){
final _that = this;
switch (_that) {
case _ElbookDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MarkDto> markMagList)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ElbookDto() when $default != null:
return $default(_that.markMagList);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MarkDto> markMagList)  $default,) {final _that = this;
switch (_that) {
case _ElbookDto():
return $default(_that.markMagList);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MarkDto> markMagList)?  $default,) {final _that = this;
switch (_that) {
case _ElbookDto() when $default != null:
return $default(_that.markMagList);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ElbookDto implements ElbookDto {
  const _ElbookDto({final  List<MarkDto> markMagList = const <MarkDto>[]}): _markMagList = markMagList;
  factory _ElbookDto.fromJson(Map<String, dynamic> json) => _$ElbookDtoFromJson(json);

 final  List<MarkDto> _markMagList;
@override@JsonKey() List<MarkDto> get markMagList {
  if (_markMagList is EqualUnmodifiableListView) return _markMagList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_markMagList);
}


/// Create a copy of ElbookDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ElbookDtoCopyWith<_ElbookDto> get copyWith => __$ElbookDtoCopyWithImpl<_ElbookDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ElbookDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ElbookDto&&const DeepCollectionEquality().equals(other._markMagList, _markMagList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_markMagList));

@override
String toString() {
  return 'ElbookDto(markMagList: $markMagList)';
}


}

/// @nodoc
abstract mixin class _$ElbookDtoCopyWith<$Res> implements $ElbookDtoCopyWith<$Res> {
  factory _$ElbookDtoCopyWith(_ElbookDto value, $Res Function(_ElbookDto) _then) = __$ElbookDtoCopyWithImpl;
@override @useResult
$Res call({
 List<MarkDto> markMagList
});




}
/// @nodoc
class __$ElbookDtoCopyWithImpl<$Res>
    implements _$ElbookDtoCopyWith<$Res> {
  __$ElbookDtoCopyWithImpl(this._self, this._then);

  final _ElbookDto _self;
  final $Res Function(_ElbookDto) _then;

/// Create a copy of ElbookDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? markMagList = null,}) {
  return _then(_ElbookDto(
markMagList: null == markMagList ? _self._markMagList : markMagList // ignore: cast_nullable_to_non_nullable
as List<MarkDto>,
  ));
}


}


/// @nodoc
mixin _$DopuskDto {

 bool get dopusk; bool get academDopusk; bool get contractDopusk; String? get msg; List<String> get subjects;
/// Create a copy of DopuskDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DopuskDtoCopyWith<DopuskDto> get copyWith => _$DopuskDtoCopyWithImpl<DopuskDto>(this as DopuskDto, _$identity);

  /// Serializes this DopuskDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DopuskDto&&(identical(other.dopusk, dopusk) || other.dopusk == dopusk)&&(identical(other.academDopusk, academDopusk) || other.academDopusk == academDopusk)&&(identical(other.contractDopusk, contractDopusk) || other.contractDopusk == contractDopusk)&&(identical(other.msg, msg) || other.msg == msg)&&const DeepCollectionEquality().equals(other.subjects, subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dopusk,academDopusk,contractDopusk,msg,const DeepCollectionEquality().hash(subjects));

@override
String toString() {
  return 'DopuskDto(dopusk: $dopusk, academDopusk: $academDopusk, contractDopusk: $contractDopusk, msg: $msg, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class $DopuskDtoCopyWith<$Res>  {
  factory $DopuskDtoCopyWith(DopuskDto value, $Res Function(DopuskDto) _then) = _$DopuskDtoCopyWithImpl;
@useResult
$Res call({
 bool dopusk, bool academDopusk, bool contractDopusk, String? msg, List<String> subjects
});




}
/// @nodoc
class _$DopuskDtoCopyWithImpl<$Res>
    implements $DopuskDtoCopyWith<$Res> {
  _$DopuskDtoCopyWithImpl(this._self, this._then);

  final DopuskDto _self;
  final $Res Function(DopuskDto) _then;

/// Create a copy of DopuskDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dopusk = null,Object? academDopusk = null,Object? contractDopusk = null,Object? msg = freezed,Object? subjects = null,}) {
  return _then(_self.copyWith(
dopusk: null == dopusk ? _self.dopusk : dopusk // ignore: cast_nullable_to_non_nullable
as bool,academDopusk: null == academDopusk ? _self.academDopusk : academDopusk // ignore: cast_nullable_to_non_nullable
as bool,contractDopusk: null == contractDopusk ? _self.contractDopusk : contractDopusk // ignore: cast_nullable_to_non_nullable
as bool,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DopuskDto].
extension DopuskDtoPatterns on DopuskDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DopuskDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DopuskDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DopuskDto value)  $default,){
final _that = this;
switch (_that) {
case _DopuskDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DopuskDto value)?  $default,){
final _that = this;
switch (_that) {
case _DopuskDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool dopusk,  bool academDopusk,  bool contractDopusk,  String? msg,  List<String> subjects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DopuskDto() when $default != null:
return $default(_that.dopusk,_that.academDopusk,_that.contractDopusk,_that.msg,_that.subjects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool dopusk,  bool academDopusk,  bool contractDopusk,  String? msg,  List<String> subjects)  $default,) {final _that = this;
switch (_that) {
case _DopuskDto():
return $default(_that.dopusk,_that.academDopusk,_that.contractDopusk,_that.msg,_that.subjects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool dopusk,  bool academDopusk,  bool contractDopusk,  String? msg,  List<String> subjects)?  $default,) {final _that = this;
switch (_that) {
case _DopuskDto() when $default != null:
return $default(_that.dopusk,_that.academDopusk,_that.contractDopusk,_that.msg,_that.subjects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DopuskDto implements DopuskDto {
  const _DopuskDto({required this.dopusk, required this.academDopusk, required this.contractDopusk, this.msg, final  List<String> subjects = const <String>[]}): _subjects = subjects;
  factory _DopuskDto.fromJson(Map<String, dynamic> json) => _$DopuskDtoFromJson(json);

@override final  bool dopusk;
@override final  bool academDopusk;
@override final  bool contractDopusk;
@override final  String? msg;
 final  List<String> _subjects;
@override@JsonKey() List<String> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}


/// Create a copy of DopuskDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DopuskDtoCopyWith<_DopuskDto> get copyWith => __$DopuskDtoCopyWithImpl<_DopuskDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DopuskDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DopuskDto&&(identical(other.dopusk, dopusk) || other.dopusk == dopusk)&&(identical(other.academDopusk, academDopusk) || other.academDopusk == academDopusk)&&(identical(other.contractDopusk, contractDopusk) || other.contractDopusk == contractDopusk)&&(identical(other.msg, msg) || other.msg == msg)&&const DeepCollectionEquality().equals(other._subjects, _subjects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dopusk,academDopusk,contractDopusk,msg,const DeepCollectionEquality().hash(_subjects));

@override
String toString() {
  return 'DopuskDto(dopusk: $dopusk, academDopusk: $academDopusk, contractDopusk: $contractDopusk, msg: $msg, subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class _$DopuskDtoCopyWith<$Res> implements $DopuskDtoCopyWith<$Res> {
  factory _$DopuskDtoCopyWith(_DopuskDto value, $Res Function(_DopuskDto) _then) = __$DopuskDtoCopyWithImpl;
@override @useResult
$Res call({
 bool dopusk, bool academDopusk, bool contractDopusk, String? msg, List<String> subjects
});




}
/// @nodoc
class __$DopuskDtoCopyWithImpl<$Res>
    implements _$DopuskDtoCopyWith<$Res> {
  __$DopuskDtoCopyWithImpl(this._self, this._then);

  final _DopuskDto _self;
  final $Res Function(_DopuskDto) _then;

/// Create a copy of DopuskDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dopusk = null,Object? academDopusk = null,Object? contractDopusk = null,Object? msg = freezed,Object? subjects = null,}) {
  return _then(_DopuskDto(
dopusk: null == dopusk ? _self.dopusk : dopusk // ignore: cast_nullable_to_non_nullable
as bool,academDopusk: null == academDopusk ? _self.academDopusk : academDopusk // ignore: cast_nullable_to_non_nullable
as bool,contractDopusk: null == contractDopusk ? _self.contractDopusk : contractDopusk // ignore: cast_nullable_to_non_nullable
as bool,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
