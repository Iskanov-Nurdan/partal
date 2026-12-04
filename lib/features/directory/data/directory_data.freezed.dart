// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'directory_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupTeacherDto {

 String get employeeFio; String get subjectName; String? get examTypeName; String? get email; String? get phone;
/// Create a copy of GroupTeacherDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupTeacherDtoCopyWith<GroupTeacherDto> get copyWith => _$GroupTeacherDtoCopyWithImpl<GroupTeacherDto>(this as GroupTeacherDto, _$identity);

  /// Serializes this GroupTeacherDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupTeacherDto&&(identical(other.employeeFio, employeeFio) || other.employeeFio == employeeFio)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.examTypeName, examTypeName) || other.examTypeName == examTypeName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeFio,subjectName,examTypeName,email,phone);

@override
String toString() {
  return 'GroupTeacherDto(employeeFio: $employeeFio, subjectName: $subjectName, examTypeName: $examTypeName, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $GroupTeacherDtoCopyWith<$Res>  {
  factory $GroupTeacherDtoCopyWith(GroupTeacherDto value, $Res Function(GroupTeacherDto) _then) = _$GroupTeacherDtoCopyWithImpl;
@useResult
$Res call({
 String employeeFio, String subjectName, String? examTypeName, String? email, String? phone
});




}
/// @nodoc
class _$GroupTeacherDtoCopyWithImpl<$Res>
    implements $GroupTeacherDtoCopyWith<$Res> {
  _$GroupTeacherDtoCopyWithImpl(this._self, this._then);

  final GroupTeacherDto _self;
  final $Res Function(GroupTeacherDto) _then;

/// Create a copy of GroupTeacherDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeFio = null,Object? subjectName = null,Object? examTypeName = freezed,Object? email = freezed,Object? phone = freezed,}) {
  return _then(_self.copyWith(
employeeFio: null == employeeFio ? _self.employeeFio : employeeFio // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,examTypeName: freezed == examTypeName ? _self.examTypeName : examTypeName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupTeacherDto].
extension GroupTeacherDtoPatterns on GroupTeacherDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupTeacherDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupTeacherDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupTeacherDto value)  $default,){
final _that = this;
switch (_that) {
case _GroupTeacherDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupTeacherDto value)?  $default,){
final _that = this;
switch (_that) {
case _GroupTeacherDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeFio,  String subjectName,  String? examTypeName,  String? email,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupTeacherDto() when $default != null:
return $default(_that.employeeFio,_that.subjectName,_that.examTypeName,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeFio,  String subjectName,  String? examTypeName,  String? email,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _GroupTeacherDto():
return $default(_that.employeeFio,_that.subjectName,_that.examTypeName,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeFio,  String subjectName,  String? examTypeName,  String? email,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _GroupTeacherDto() when $default != null:
return $default(_that.employeeFio,_that.subjectName,_that.examTypeName,_that.email,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupTeacherDto implements GroupTeacherDto {
  const _GroupTeacherDto({required this.employeeFio, required this.subjectName, this.examTypeName, this.email, this.phone});
  factory _GroupTeacherDto.fromJson(Map<String, dynamic> json) => _$GroupTeacherDtoFromJson(json);

@override final  String employeeFio;
@override final  String subjectName;
@override final  String? examTypeName;
@override final  String? email;
@override final  String? phone;

/// Create a copy of GroupTeacherDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupTeacherDtoCopyWith<_GroupTeacherDto> get copyWith => __$GroupTeacherDtoCopyWithImpl<_GroupTeacherDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupTeacherDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupTeacherDto&&(identical(other.employeeFio, employeeFio) || other.employeeFio == employeeFio)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.examTypeName, examTypeName) || other.examTypeName == examTypeName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeFio,subjectName,examTypeName,email,phone);

@override
String toString() {
  return 'GroupTeacherDto(employeeFio: $employeeFio, subjectName: $subjectName, examTypeName: $examTypeName, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$GroupTeacherDtoCopyWith<$Res> implements $GroupTeacherDtoCopyWith<$Res> {
  factory _$GroupTeacherDtoCopyWith(_GroupTeacherDto value, $Res Function(_GroupTeacherDto) _then) = __$GroupTeacherDtoCopyWithImpl;
@override @useResult
$Res call({
 String employeeFio, String subjectName, String? examTypeName, String? email, String? phone
});




}
/// @nodoc
class __$GroupTeacherDtoCopyWithImpl<$Res>
    implements _$GroupTeacherDtoCopyWith<$Res> {
  __$GroupTeacherDtoCopyWithImpl(this._self, this._then);

  final _GroupTeacherDto _self;
  final $Res Function(_GroupTeacherDto) _then;

/// Create a copy of GroupTeacherDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeFio = null,Object? subjectName = null,Object? examTypeName = freezed,Object? email = freezed,Object? phone = freezed,}) {
  return _then(_GroupTeacherDto(
employeeFio: null == employeeFio ? _self.employeeFio : employeeFio // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,examTypeName: freezed == examTypeName ? _self.examTypeName : examTypeName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ClassmateDto {

 String get studentId; String get studentFio; String? get email; String? get phone; String? get photoUrl;
/// Create a copy of ClassmateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassmateDtoCopyWith<ClassmateDto> get copyWith => _$ClassmateDtoCopyWithImpl<ClassmateDto>(this as ClassmateDto, _$identity);

  /// Serializes this ClassmateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassmateDto&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.studentFio, studentFio) || other.studentFio == studentFio)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,studentFio,email,phone,photoUrl);

@override
String toString() {
  return 'ClassmateDto(studentId: $studentId, studentFio: $studentFio, email: $email, phone: $phone, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class $ClassmateDtoCopyWith<$Res>  {
  factory $ClassmateDtoCopyWith(ClassmateDto value, $Res Function(ClassmateDto) _then) = _$ClassmateDtoCopyWithImpl;
@useResult
$Res call({
 String studentId, String studentFio, String? email, String? phone, String? photoUrl
});




}
/// @nodoc
class _$ClassmateDtoCopyWithImpl<$Res>
    implements $ClassmateDtoCopyWith<$Res> {
  _$ClassmateDtoCopyWithImpl(this._self, this._then);

  final ClassmateDto _self;
  final $Res Function(ClassmateDto) _then;

/// Create a copy of ClassmateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? studentFio = null,Object? email = freezed,Object? phone = freezed,Object? photoUrl = freezed,}) {
  return _then(_self.copyWith(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,studentFio: null == studentFio ? _self.studentFio : studentFio // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClassmateDto].
extension ClassmateDtoPatterns on ClassmateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClassmateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClassmateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClassmateDto value)  $default,){
final _that = this;
switch (_that) {
case _ClassmateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClassmateDto value)?  $default,){
final _that = this;
switch (_that) {
case _ClassmateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String studentId,  String studentFio,  String? email,  String? phone,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClassmateDto() when $default != null:
return $default(_that.studentId,_that.studentFio,_that.email,_that.phone,_that.photoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String studentId,  String studentFio,  String? email,  String? phone,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _ClassmateDto():
return $default(_that.studentId,_that.studentFio,_that.email,_that.phone,_that.photoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String studentId,  String studentFio,  String? email,  String? phone,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _ClassmateDto() when $default != null:
return $default(_that.studentId,_that.studentFio,_that.email,_that.phone,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClassmateDto implements ClassmateDto {
  const _ClassmateDto({required this.studentId, required this.studentFio, this.email, this.phone, this.photoUrl});
  factory _ClassmateDto.fromJson(Map<String, dynamic> json) => _$ClassmateDtoFromJson(json);

@override final  String studentId;
@override final  String studentFio;
@override final  String? email;
@override final  String? phone;
@override final  String? photoUrl;

/// Create a copy of ClassmateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassmateDtoCopyWith<_ClassmateDto> get copyWith => __$ClassmateDtoCopyWithImpl<_ClassmateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClassmateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassmateDto&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.studentFio, studentFio) || other.studentFio == studentFio)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,studentFio,email,phone,photoUrl);

@override
String toString() {
  return 'ClassmateDto(studentId: $studentId, studentFio: $studentFio, email: $email, phone: $phone, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$ClassmateDtoCopyWith<$Res> implements $ClassmateDtoCopyWith<$Res> {
  factory _$ClassmateDtoCopyWith(_ClassmateDto value, $Res Function(_ClassmateDto) _then) = __$ClassmateDtoCopyWithImpl;
@override @useResult
$Res call({
 String studentId, String studentFio, String? email, String? phone, String? photoUrl
});




}
/// @nodoc
class __$ClassmateDtoCopyWithImpl<$Res>
    implements _$ClassmateDtoCopyWith<$Res> {
  __$ClassmateDtoCopyWithImpl(this._self, this._then);

  final _ClassmateDto _self;
  final $Res Function(_ClassmateDto) _then;

/// Create a copy of ClassmateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? studentFio = null,Object? email = freezed,Object? phone = freezed,Object? photoUrl = freezed,}) {
  return _then(_ClassmateDto(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,studentFio: null == studentFio ? _self.studentFio : studentFio // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
