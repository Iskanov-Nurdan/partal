// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JournalGroupDto {

 String get groupId; String get groupName; int? get studentsCount;
/// Create a copy of JournalGroupDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalGroupDtoCopyWith<JournalGroupDto> get copyWith => _$JournalGroupDtoCopyWithImpl<JournalGroupDto>(this as JournalGroupDto, _$identity);

  /// Serializes this JournalGroupDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalGroupDto&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.studentsCount, studentsCount) || other.studentsCount == studentsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,groupId,groupName,studentsCount);

@override
String toString() {
  return 'JournalGroupDto(groupId: $groupId, groupName: $groupName, studentsCount: $studentsCount)';
}


}

/// @nodoc
abstract mixin class $JournalGroupDtoCopyWith<$Res>  {
  factory $JournalGroupDtoCopyWith(JournalGroupDto value, $Res Function(JournalGroupDto) _then) = _$JournalGroupDtoCopyWithImpl;
@useResult
$Res call({
 String groupId, String groupName, int? studentsCount
});




}
/// @nodoc
class _$JournalGroupDtoCopyWithImpl<$Res>
    implements $JournalGroupDtoCopyWith<$Res> {
  _$JournalGroupDtoCopyWithImpl(this._self, this._then);

  final JournalGroupDto _self;
  final $Res Function(JournalGroupDto) _then;

/// Create a copy of JournalGroupDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groupId = null,Object? groupName = null,Object? studentsCount = freezed,}) {
  return _then(_self.copyWith(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,studentsCount: freezed == studentsCount ? _self.studentsCount : studentsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalGroupDto].
extension JournalGroupDtoPatterns on JournalGroupDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalGroupDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalGroupDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalGroupDto value)  $default,){
final _that = this;
switch (_that) {
case _JournalGroupDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalGroupDto value)?  $default,){
final _that = this;
switch (_that) {
case _JournalGroupDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String groupId,  String groupName,  int? studentsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalGroupDto() when $default != null:
return $default(_that.groupId,_that.groupName,_that.studentsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String groupId,  String groupName,  int? studentsCount)  $default,) {final _that = this;
switch (_that) {
case _JournalGroupDto():
return $default(_that.groupId,_that.groupName,_that.studentsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String groupId,  String groupName,  int? studentsCount)?  $default,) {final _that = this;
switch (_that) {
case _JournalGroupDto() when $default != null:
return $default(_that.groupId,_that.groupName,_that.studentsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JournalGroupDto implements JournalGroupDto {
  const _JournalGroupDto({required this.groupId, required this.groupName, this.studentsCount});
  factory _JournalGroupDto.fromJson(Map<String, dynamic> json) => _$JournalGroupDtoFromJson(json);

@override final  String groupId;
@override final  String groupName;
@override final  int? studentsCount;

/// Create a copy of JournalGroupDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalGroupDtoCopyWith<_JournalGroupDto> get copyWith => __$JournalGroupDtoCopyWithImpl<_JournalGroupDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JournalGroupDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalGroupDto&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.studentsCount, studentsCount) || other.studentsCount == studentsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,groupId,groupName,studentsCount);

@override
String toString() {
  return 'JournalGroupDto(groupId: $groupId, groupName: $groupName, studentsCount: $studentsCount)';
}


}

/// @nodoc
abstract mixin class _$JournalGroupDtoCopyWith<$Res> implements $JournalGroupDtoCopyWith<$Res> {
  factory _$JournalGroupDtoCopyWith(_JournalGroupDto value, $Res Function(_JournalGroupDto) _then) = __$JournalGroupDtoCopyWithImpl;
@override @useResult
$Res call({
 String groupId, String groupName, int? studentsCount
});




}
/// @nodoc
class __$JournalGroupDtoCopyWithImpl<$Res>
    implements _$JournalGroupDtoCopyWith<$Res> {
  __$JournalGroupDtoCopyWithImpl(this._self, this._then);

  final _JournalGroupDto _self;
  final $Res Function(_JournalGroupDto) _then;

/// Create a copy of JournalGroupDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groupId = null,Object? groupName = null,Object? studentsCount = freezed,}) {
  return _then(_JournalGroupDto(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,studentsCount: freezed == studentsCount ? _self.studentsCount : studentsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$JournalSubjectDto {

 String get subjectId; String get subjectName; List<JournalGroupDto> get groups;
/// Create a copy of JournalSubjectDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalSubjectDtoCopyWith<JournalSubjectDto> get copyWith => _$JournalSubjectDtoCopyWithImpl<JournalSubjectDto>(this as JournalSubjectDto, _$identity);

  /// Serializes this JournalSubjectDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalSubjectDto&&(identical(other.subjectId, subjectId) || other.subjectId == subjectId)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&const DeepCollectionEquality().equals(other.groups, groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectId,subjectName,const DeepCollectionEquality().hash(groups));

@override
String toString() {
  return 'JournalSubjectDto(subjectId: $subjectId, subjectName: $subjectName, groups: $groups)';
}


}

/// @nodoc
abstract mixin class $JournalSubjectDtoCopyWith<$Res>  {
  factory $JournalSubjectDtoCopyWith(JournalSubjectDto value, $Res Function(JournalSubjectDto) _then) = _$JournalSubjectDtoCopyWithImpl;
@useResult
$Res call({
 String subjectId, String subjectName, List<JournalGroupDto> groups
});




}
/// @nodoc
class _$JournalSubjectDtoCopyWithImpl<$Res>
    implements $JournalSubjectDtoCopyWith<$Res> {
  _$JournalSubjectDtoCopyWithImpl(this._self, this._then);

  final JournalSubjectDto _self;
  final $Res Function(JournalSubjectDto) _then;

/// Create a copy of JournalSubjectDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjectId = null,Object? subjectName = null,Object? groups = null,}) {
  return _then(_self.copyWith(
subjectId: null == subjectId ? _self.subjectId : subjectId // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<JournalGroupDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalSubjectDto].
extension JournalSubjectDtoPatterns on JournalSubjectDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalSubjectDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalSubjectDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalSubjectDto value)  $default,){
final _that = this;
switch (_that) {
case _JournalSubjectDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalSubjectDto value)?  $default,){
final _that = this;
switch (_that) {
case _JournalSubjectDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subjectId,  String subjectName,  List<JournalGroupDto> groups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalSubjectDto() when $default != null:
return $default(_that.subjectId,_that.subjectName,_that.groups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subjectId,  String subjectName,  List<JournalGroupDto> groups)  $default,) {final _that = this;
switch (_that) {
case _JournalSubjectDto():
return $default(_that.subjectId,_that.subjectName,_that.groups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subjectId,  String subjectName,  List<JournalGroupDto> groups)?  $default,) {final _that = this;
switch (_that) {
case _JournalSubjectDto() when $default != null:
return $default(_that.subjectId,_that.subjectName,_that.groups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JournalSubjectDto implements JournalSubjectDto {
  const _JournalSubjectDto({required this.subjectId, required this.subjectName, final  List<JournalGroupDto> groups = const <JournalGroupDto>[]}): _groups = groups;
  factory _JournalSubjectDto.fromJson(Map<String, dynamic> json) => _$JournalSubjectDtoFromJson(json);

@override final  String subjectId;
@override final  String subjectName;
 final  List<JournalGroupDto> _groups;
@override@JsonKey() List<JournalGroupDto> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of JournalSubjectDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalSubjectDtoCopyWith<_JournalSubjectDto> get copyWith => __$JournalSubjectDtoCopyWithImpl<_JournalSubjectDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JournalSubjectDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalSubjectDto&&(identical(other.subjectId, subjectId) || other.subjectId == subjectId)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&const DeepCollectionEquality().equals(other._groups, _groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectId,subjectName,const DeepCollectionEquality().hash(_groups));

@override
String toString() {
  return 'JournalSubjectDto(subjectId: $subjectId, subjectName: $subjectName, groups: $groups)';
}


}

/// @nodoc
abstract mixin class _$JournalSubjectDtoCopyWith<$Res> implements $JournalSubjectDtoCopyWith<$Res> {
  factory _$JournalSubjectDtoCopyWith(_JournalSubjectDto value, $Res Function(_JournalSubjectDto) _then) = __$JournalSubjectDtoCopyWithImpl;
@override @useResult
$Res call({
 String subjectId, String subjectName, List<JournalGroupDto> groups
});




}
/// @nodoc
class __$JournalSubjectDtoCopyWithImpl<$Res>
    implements _$JournalSubjectDtoCopyWith<$Res> {
  __$JournalSubjectDtoCopyWithImpl(this._self, this._then);

  final _JournalSubjectDto _self;
  final $Res Function(_JournalSubjectDto) _then;

/// Create a copy of JournalSubjectDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjectId = null,Object? subjectName = null,Object? groups = null,}) {
  return _then(_JournalSubjectDto(
subjectId: null == subjectId ? _self.subjectId : subjectId // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<JournalGroupDto>,
  ));
}


}


/// @nodoc
mixin _$JournalLessonDto {

 String get id; DateTime get date; String? get topic; String? get lessonType;
/// Create a copy of JournalLessonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalLessonDtoCopyWith<JournalLessonDto> get copyWith => _$JournalLessonDtoCopyWithImpl<JournalLessonDto>(this as JournalLessonDto, _$identity);

  /// Serializes this JournalLessonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalLessonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.lessonType, lessonType) || other.lessonType == lessonType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,date,topic,lessonType);

@override
String toString() {
  return 'JournalLessonDto(id: $id, date: $date, topic: $topic, lessonType: $lessonType)';
}


}

/// @nodoc
abstract mixin class $JournalLessonDtoCopyWith<$Res>  {
  factory $JournalLessonDtoCopyWith(JournalLessonDto value, $Res Function(JournalLessonDto) _then) = _$JournalLessonDtoCopyWithImpl;
@useResult
$Res call({
 String id, DateTime date, String? topic, String? lessonType
});




}
/// @nodoc
class _$JournalLessonDtoCopyWithImpl<$Res>
    implements $JournalLessonDtoCopyWith<$Res> {
  _$JournalLessonDtoCopyWithImpl(this._self, this._then);

  final JournalLessonDto _self;
  final $Res Function(JournalLessonDto) _then;

/// Create a copy of JournalLessonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? topic = freezed,Object? lessonType = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,lessonType: freezed == lessonType ? _self.lessonType : lessonType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalLessonDto].
extension JournalLessonDtoPatterns on JournalLessonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalLessonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalLessonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalLessonDto value)  $default,){
final _that = this;
switch (_that) {
case _JournalLessonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalLessonDto value)?  $default,){
final _that = this;
switch (_that) {
case _JournalLessonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime date,  String? topic,  String? lessonType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalLessonDto() when $default != null:
return $default(_that.id,_that.date,_that.topic,_that.lessonType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime date,  String? topic,  String? lessonType)  $default,) {final _that = this;
switch (_that) {
case _JournalLessonDto():
return $default(_that.id,_that.date,_that.topic,_that.lessonType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime date,  String? topic,  String? lessonType)?  $default,) {final _that = this;
switch (_that) {
case _JournalLessonDto() when $default != null:
return $default(_that.id,_that.date,_that.topic,_that.lessonType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JournalLessonDto implements JournalLessonDto {
  const _JournalLessonDto({required this.id, required this.date, this.topic, this.lessonType});
  factory _JournalLessonDto.fromJson(Map<String, dynamic> json) => _$JournalLessonDtoFromJson(json);

@override final  String id;
@override final  DateTime date;
@override final  String? topic;
@override final  String? lessonType;

/// Create a copy of JournalLessonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalLessonDtoCopyWith<_JournalLessonDto> get copyWith => __$JournalLessonDtoCopyWithImpl<_JournalLessonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JournalLessonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalLessonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.lessonType, lessonType) || other.lessonType == lessonType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,date,topic,lessonType);

@override
String toString() {
  return 'JournalLessonDto(id: $id, date: $date, topic: $topic, lessonType: $lessonType)';
}


}

/// @nodoc
abstract mixin class _$JournalLessonDtoCopyWith<$Res> implements $JournalLessonDtoCopyWith<$Res> {
  factory _$JournalLessonDtoCopyWith(_JournalLessonDto value, $Res Function(_JournalLessonDto) _then) = __$JournalLessonDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime date, String? topic, String? lessonType
});




}
/// @nodoc
class __$JournalLessonDtoCopyWithImpl<$Res>
    implements _$JournalLessonDtoCopyWith<$Res> {
  __$JournalLessonDtoCopyWithImpl(this._self, this._then);

  final _JournalLessonDto _self;
  final $Res Function(_JournalLessonDto) _then;

/// Create a copy of JournalLessonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? topic = freezed,Object? lessonType = freezed,}) {
  return _then(_JournalLessonDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,lessonType: freezed == lessonType ? _self.lessonType : lessonType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$JournalStudentDto {

 String get id; String get fio; Map<String, String> get marks; Map<String, String> get workedOff;
/// Create a copy of JournalStudentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalStudentDtoCopyWith<JournalStudentDto> get copyWith => _$JournalStudentDtoCopyWithImpl<JournalStudentDto>(this as JournalStudentDto, _$identity);

  /// Serializes this JournalStudentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalStudentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.fio, fio) || other.fio == fio)&&const DeepCollectionEquality().equals(other.marks, marks)&&const DeepCollectionEquality().equals(other.workedOff, workedOff));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fio,const DeepCollectionEquality().hash(marks),const DeepCollectionEquality().hash(workedOff));

@override
String toString() {
  return 'JournalStudentDto(id: $id, fio: $fio, marks: $marks, workedOff: $workedOff)';
}


}

/// @nodoc
abstract mixin class $JournalStudentDtoCopyWith<$Res>  {
  factory $JournalStudentDtoCopyWith(JournalStudentDto value, $Res Function(JournalStudentDto) _then) = _$JournalStudentDtoCopyWithImpl;
@useResult
$Res call({
 String id, String fio, Map<String, String> marks, Map<String, String> workedOff
});




}
/// @nodoc
class _$JournalStudentDtoCopyWithImpl<$Res>
    implements $JournalStudentDtoCopyWith<$Res> {
  _$JournalStudentDtoCopyWithImpl(this._self, this._then);

  final JournalStudentDto _self;
  final $Res Function(JournalStudentDto) _then;

/// Create a copy of JournalStudentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fio = null,Object? marks = null,Object? workedOff = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fio: null == fio ? _self.fio : fio // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as Map<String, String>,workedOff: null == workedOff ? _self.workedOff : workedOff // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalStudentDto].
extension JournalStudentDtoPatterns on JournalStudentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalStudentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalStudentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalStudentDto value)  $default,){
final _that = this;
switch (_that) {
case _JournalStudentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalStudentDto value)?  $default,){
final _that = this;
switch (_that) {
case _JournalStudentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fio,  Map<String, String> marks,  Map<String, String> workedOff)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalStudentDto() when $default != null:
return $default(_that.id,_that.fio,_that.marks,_that.workedOff);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fio,  Map<String, String> marks,  Map<String, String> workedOff)  $default,) {final _that = this;
switch (_that) {
case _JournalStudentDto():
return $default(_that.id,_that.fio,_that.marks,_that.workedOff);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fio,  Map<String, String> marks,  Map<String, String> workedOff)?  $default,) {final _that = this;
switch (_that) {
case _JournalStudentDto() when $default != null:
return $default(_that.id,_that.fio,_that.marks,_that.workedOff);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JournalStudentDto extends JournalStudentDto {
  const _JournalStudentDto({required this.id, required this.fio, final  Map<String, String> marks = const <String, String>{}, final  Map<String, String> workedOff = const <String, String>{}}): _marks = marks,_workedOff = workedOff,super._();
  factory _JournalStudentDto.fromJson(Map<String, dynamic> json) => _$JournalStudentDtoFromJson(json);

@override final  String id;
@override final  String fio;
 final  Map<String, String> _marks;
@override@JsonKey() Map<String, String> get marks {
  if (_marks is EqualUnmodifiableMapView) return _marks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_marks);
}

 final  Map<String, String> _workedOff;
@override@JsonKey() Map<String, String> get workedOff {
  if (_workedOff is EqualUnmodifiableMapView) return _workedOff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_workedOff);
}


/// Create a copy of JournalStudentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalStudentDtoCopyWith<_JournalStudentDto> get copyWith => __$JournalStudentDtoCopyWithImpl<_JournalStudentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JournalStudentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalStudentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.fio, fio) || other.fio == fio)&&const DeepCollectionEquality().equals(other._marks, _marks)&&const DeepCollectionEquality().equals(other._workedOff, _workedOff));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fio,const DeepCollectionEquality().hash(_marks),const DeepCollectionEquality().hash(_workedOff));

@override
String toString() {
  return 'JournalStudentDto(id: $id, fio: $fio, marks: $marks, workedOff: $workedOff)';
}


}

/// @nodoc
abstract mixin class _$JournalStudentDtoCopyWith<$Res> implements $JournalStudentDtoCopyWith<$Res> {
  factory _$JournalStudentDtoCopyWith(_JournalStudentDto value, $Res Function(_JournalStudentDto) _then) = __$JournalStudentDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String fio, Map<String, String> marks, Map<String, String> workedOff
});




}
/// @nodoc
class __$JournalStudentDtoCopyWithImpl<$Res>
    implements _$JournalStudentDtoCopyWith<$Res> {
  __$JournalStudentDtoCopyWithImpl(this._self, this._then);

  final _JournalStudentDto _self;
  final $Res Function(_JournalStudentDto) _then;

/// Create a copy of JournalStudentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fio = null,Object? marks = null,Object? workedOff = null,}) {
  return _then(_JournalStudentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fio: null == fio ? _self.fio : fio // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self._marks : marks // ignore: cast_nullable_to_non_nullable
as Map<String, String>,workedOff: null == workedOff ? _self._workedOff : workedOff // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}


/// @nodoc
mixin _$JournalDto {

 List<JournalLessonDto> get lessons; List<JournalStudentDto> get students;
/// Create a copy of JournalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalDtoCopyWith<JournalDto> get copyWith => _$JournalDtoCopyWithImpl<JournalDto>(this as JournalDto, _$identity);

  /// Serializes this JournalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalDto&&const DeepCollectionEquality().equals(other.lessons, lessons)&&const DeepCollectionEquality().equals(other.students, students));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(lessons),const DeepCollectionEquality().hash(students));

@override
String toString() {
  return 'JournalDto(lessons: $lessons, students: $students)';
}


}

/// @nodoc
abstract mixin class $JournalDtoCopyWith<$Res>  {
  factory $JournalDtoCopyWith(JournalDto value, $Res Function(JournalDto) _then) = _$JournalDtoCopyWithImpl;
@useResult
$Res call({
 List<JournalLessonDto> lessons, List<JournalStudentDto> students
});




}
/// @nodoc
class _$JournalDtoCopyWithImpl<$Res>
    implements $JournalDtoCopyWith<$Res> {
  _$JournalDtoCopyWithImpl(this._self, this._then);

  final JournalDto _self;
  final $Res Function(JournalDto) _then;

/// Create a copy of JournalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessons = null,Object? students = null,}) {
  return _then(_self.copyWith(
lessons: null == lessons ? _self.lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<JournalLessonDto>,students: null == students ? _self.students : students // ignore: cast_nullable_to_non_nullable
as List<JournalStudentDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalDto].
extension JournalDtoPatterns on JournalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalDto value)  $default,){
final _that = this;
switch (_that) {
case _JournalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalDto value)?  $default,){
final _that = this;
switch (_that) {
case _JournalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<JournalLessonDto> lessons,  List<JournalStudentDto> students)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalDto() when $default != null:
return $default(_that.lessons,_that.students);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<JournalLessonDto> lessons,  List<JournalStudentDto> students)  $default,) {final _that = this;
switch (_that) {
case _JournalDto():
return $default(_that.lessons,_that.students);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<JournalLessonDto> lessons,  List<JournalStudentDto> students)?  $default,) {final _that = this;
switch (_that) {
case _JournalDto() when $default != null:
return $default(_that.lessons,_that.students);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JournalDto implements JournalDto {
  const _JournalDto({final  List<JournalLessonDto> lessons = const <JournalLessonDto>[], final  List<JournalStudentDto> students = const <JournalStudentDto>[]}): _lessons = lessons,_students = students;
  factory _JournalDto.fromJson(Map<String, dynamic> json) => _$JournalDtoFromJson(json);

 final  List<JournalLessonDto> _lessons;
@override@JsonKey() List<JournalLessonDto> get lessons {
  if (_lessons is EqualUnmodifiableListView) return _lessons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lessons);
}

 final  List<JournalStudentDto> _students;
@override@JsonKey() List<JournalStudentDto> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}


/// Create a copy of JournalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalDtoCopyWith<_JournalDto> get copyWith => __$JournalDtoCopyWithImpl<_JournalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JournalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalDto&&const DeepCollectionEquality().equals(other._lessons, _lessons)&&const DeepCollectionEquality().equals(other._students, _students));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_lessons),const DeepCollectionEquality().hash(_students));

@override
String toString() {
  return 'JournalDto(lessons: $lessons, students: $students)';
}


}

/// @nodoc
abstract mixin class _$JournalDtoCopyWith<$Res> implements $JournalDtoCopyWith<$Res> {
  factory _$JournalDtoCopyWith(_JournalDto value, $Res Function(_JournalDto) _then) = __$JournalDtoCopyWithImpl;
@override @useResult
$Res call({
 List<JournalLessonDto> lessons, List<JournalStudentDto> students
});




}
/// @nodoc
class __$JournalDtoCopyWithImpl<$Res>
    implements _$JournalDtoCopyWith<$Res> {
  __$JournalDtoCopyWithImpl(this._self, this._then);

  final _JournalDto _self;
  final $Res Function(_JournalDto) _then;

/// Create a copy of JournalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessons = null,Object? students = null,}) {
  return _then(_JournalDto(
lessons: null == lessons ? _self._lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<JournalLessonDto>,students: null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<JournalStudentDto>,
  ));
}


}


/// @nodoc
mixin _$VedomostRowDto {

 String get studentId; String get studentFio; double? get mark1; double? get mark2; double? get rExam; double? get ball; String? get estimationName; bool get nbDopusk;
/// Create a copy of VedomostRowDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VedomostRowDtoCopyWith<VedomostRowDto> get copyWith => _$VedomostRowDtoCopyWithImpl<VedomostRowDto>(this as VedomostRowDto, _$identity);

  /// Serializes this VedomostRowDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VedomostRowDto&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.studentFio, studentFio) || other.studentFio == studentFio)&&(identical(other.mark1, mark1) || other.mark1 == mark1)&&(identical(other.mark2, mark2) || other.mark2 == mark2)&&(identical(other.rExam, rExam) || other.rExam == rExam)&&(identical(other.ball, ball) || other.ball == ball)&&(identical(other.estimationName, estimationName) || other.estimationName == estimationName)&&(identical(other.nbDopusk, nbDopusk) || other.nbDopusk == nbDopusk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,studentFio,mark1,mark2,rExam,ball,estimationName,nbDopusk);

@override
String toString() {
  return 'VedomostRowDto(studentId: $studentId, studentFio: $studentFio, mark1: $mark1, mark2: $mark2, rExam: $rExam, ball: $ball, estimationName: $estimationName, nbDopusk: $nbDopusk)';
}


}

/// @nodoc
abstract mixin class $VedomostRowDtoCopyWith<$Res>  {
  factory $VedomostRowDtoCopyWith(VedomostRowDto value, $Res Function(VedomostRowDto) _then) = _$VedomostRowDtoCopyWithImpl;
@useResult
$Res call({
 String studentId, String studentFio, double? mark1, double? mark2, double? rExam, double? ball, String? estimationName, bool nbDopusk
});




}
/// @nodoc
class _$VedomostRowDtoCopyWithImpl<$Res>
    implements $VedomostRowDtoCopyWith<$Res> {
  _$VedomostRowDtoCopyWithImpl(this._self, this._then);

  final VedomostRowDto _self;
  final $Res Function(VedomostRowDto) _then;

/// Create a copy of VedomostRowDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? studentFio = null,Object? mark1 = freezed,Object? mark2 = freezed,Object? rExam = freezed,Object? ball = freezed,Object? estimationName = freezed,Object? nbDopusk = null,}) {
  return _then(_self.copyWith(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,studentFio: null == studentFio ? _self.studentFio : studentFio // ignore: cast_nullable_to_non_nullable
as String,mark1: freezed == mark1 ? _self.mark1 : mark1 // ignore: cast_nullable_to_non_nullable
as double?,mark2: freezed == mark2 ? _self.mark2 : mark2 // ignore: cast_nullable_to_non_nullable
as double?,rExam: freezed == rExam ? _self.rExam : rExam // ignore: cast_nullable_to_non_nullable
as double?,ball: freezed == ball ? _self.ball : ball // ignore: cast_nullable_to_non_nullable
as double?,estimationName: freezed == estimationName ? _self.estimationName : estimationName // ignore: cast_nullable_to_non_nullable
as String?,nbDopusk: null == nbDopusk ? _self.nbDopusk : nbDopusk // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VedomostRowDto].
extension VedomostRowDtoPatterns on VedomostRowDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VedomostRowDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VedomostRowDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VedomostRowDto value)  $default,){
final _that = this;
switch (_that) {
case _VedomostRowDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VedomostRowDto value)?  $default,){
final _that = this;
switch (_that) {
case _VedomostRowDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String studentId,  String studentFio,  double? mark1,  double? mark2,  double? rExam,  double? ball,  String? estimationName,  bool nbDopusk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VedomostRowDto() when $default != null:
return $default(_that.studentId,_that.studentFio,_that.mark1,_that.mark2,_that.rExam,_that.ball,_that.estimationName,_that.nbDopusk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String studentId,  String studentFio,  double? mark1,  double? mark2,  double? rExam,  double? ball,  String? estimationName,  bool nbDopusk)  $default,) {final _that = this;
switch (_that) {
case _VedomostRowDto():
return $default(_that.studentId,_that.studentFio,_that.mark1,_that.mark2,_that.rExam,_that.ball,_that.estimationName,_that.nbDopusk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String studentId,  String studentFio,  double? mark1,  double? mark2,  double? rExam,  double? ball,  String? estimationName,  bool nbDopusk)?  $default,) {final _that = this;
switch (_that) {
case _VedomostRowDto() when $default != null:
return $default(_that.studentId,_that.studentFio,_that.mark1,_that.mark2,_that.rExam,_that.ball,_that.estimationName,_that.nbDopusk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VedomostRowDto implements VedomostRowDto {
  const _VedomostRowDto({required this.studentId, required this.studentFio, this.mark1, this.mark2, this.rExam, this.ball, this.estimationName, this.nbDopusk = true});
  factory _VedomostRowDto.fromJson(Map<String, dynamic> json) => _$VedomostRowDtoFromJson(json);

@override final  String studentId;
@override final  String studentFio;
@override final  double? mark1;
@override final  double? mark2;
@override final  double? rExam;
@override final  double? ball;
@override final  String? estimationName;
@override@JsonKey() final  bool nbDopusk;

/// Create a copy of VedomostRowDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VedomostRowDtoCopyWith<_VedomostRowDto> get copyWith => __$VedomostRowDtoCopyWithImpl<_VedomostRowDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VedomostRowDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VedomostRowDto&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.studentFio, studentFio) || other.studentFio == studentFio)&&(identical(other.mark1, mark1) || other.mark1 == mark1)&&(identical(other.mark2, mark2) || other.mark2 == mark2)&&(identical(other.rExam, rExam) || other.rExam == rExam)&&(identical(other.ball, ball) || other.ball == ball)&&(identical(other.estimationName, estimationName) || other.estimationName == estimationName)&&(identical(other.nbDopusk, nbDopusk) || other.nbDopusk == nbDopusk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,studentFio,mark1,mark2,rExam,ball,estimationName,nbDopusk);

@override
String toString() {
  return 'VedomostRowDto(studentId: $studentId, studentFio: $studentFio, mark1: $mark1, mark2: $mark2, rExam: $rExam, ball: $ball, estimationName: $estimationName, nbDopusk: $nbDopusk)';
}


}

/// @nodoc
abstract mixin class _$VedomostRowDtoCopyWith<$Res> implements $VedomostRowDtoCopyWith<$Res> {
  factory _$VedomostRowDtoCopyWith(_VedomostRowDto value, $Res Function(_VedomostRowDto) _then) = __$VedomostRowDtoCopyWithImpl;
@override @useResult
$Res call({
 String studentId, String studentFio, double? mark1, double? mark2, double? rExam, double? ball, String? estimationName, bool nbDopusk
});




}
/// @nodoc
class __$VedomostRowDtoCopyWithImpl<$Res>
    implements _$VedomostRowDtoCopyWith<$Res> {
  __$VedomostRowDtoCopyWithImpl(this._self, this._then);

  final _VedomostRowDto _self;
  final $Res Function(_VedomostRowDto) _then;

/// Create a copy of VedomostRowDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? studentFio = null,Object? mark1 = freezed,Object? mark2 = freezed,Object? rExam = freezed,Object? ball = freezed,Object? estimationName = freezed,Object? nbDopusk = null,}) {
  return _then(_VedomostRowDto(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,studentFio: null == studentFio ? _self.studentFio : studentFio // ignore: cast_nullable_to_non_nullable
as String,mark1: freezed == mark1 ? _self.mark1 : mark1 // ignore: cast_nullable_to_non_nullable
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
mixin _$VedomostDto {

 String? get examTypeName; List<VedomostRowDto> get rows;
/// Create a copy of VedomostDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VedomostDtoCopyWith<VedomostDto> get copyWith => _$VedomostDtoCopyWithImpl<VedomostDto>(this as VedomostDto, _$identity);

  /// Serializes this VedomostDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VedomostDto&&(identical(other.examTypeName, examTypeName) || other.examTypeName == examTypeName)&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,examTypeName,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'VedomostDto(examTypeName: $examTypeName, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $VedomostDtoCopyWith<$Res>  {
  factory $VedomostDtoCopyWith(VedomostDto value, $Res Function(VedomostDto) _then) = _$VedomostDtoCopyWithImpl;
@useResult
$Res call({
 String? examTypeName, List<VedomostRowDto> rows
});




}
/// @nodoc
class _$VedomostDtoCopyWithImpl<$Res>
    implements $VedomostDtoCopyWith<$Res> {
  _$VedomostDtoCopyWithImpl(this._self, this._then);

  final VedomostDto _self;
  final $Res Function(VedomostDto) _then;

/// Create a copy of VedomostDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examTypeName = freezed,Object? rows = null,}) {
  return _then(_self.copyWith(
examTypeName: freezed == examTypeName ? _self.examTypeName : examTypeName // ignore: cast_nullable_to_non_nullable
as String?,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<VedomostRowDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [VedomostDto].
extension VedomostDtoPatterns on VedomostDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VedomostDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VedomostDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VedomostDto value)  $default,){
final _that = this;
switch (_that) {
case _VedomostDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VedomostDto value)?  $default,){
final _that = this;
switch (_that) {
case _VedomostDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? examTypeName,  List<VedomostRowDto> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VedomostDto() when $default != null:
return $default(_that.examTypeName,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? examTypeName,  List<VedomostRowDto> rows)  $default,) {final _that = this;
switch (_that) {
case _VedomostDto():
return $default(_that.examTypeName,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? examTypeName,  List<VedomostRowDto> rows)?  $default,) {final _that = this;
switch (_that) {
case _VedomostDto() when $default != null:
return $default(_that.examTypeName,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VedomostDto implements VedomostDto {
  const _VedomostDto({this.examTypeName, final  List<VedomostRowDto> rows = const <VedomostRowDto>[]}): _rows = rows;
  factory _VedomostDto.fromJson(Map<String, dynamic> json) => _$VedomostDtoFromJson(json);

@override final  String? examTypeName;
 final  List<VedomostRowDto> _rows;
@override@JsonKey() List<VedomostRowDto> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of VedomostDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VedomostDtoCopyWith<_VedomostDto> get copyWith => __$VedomostDtoCopyWithImpl<_VedomostDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VedomostDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VedomostDto&&(identical(other.examTypeName, examTypeName) || other.examTypeName == examTypeName)&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,examTypeName,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'VedomostDto(examTypeName: $examTypeName, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$VedomostDtoCopyWith<$Res> implements $VedomostDtoCopyWith<$Res> {
  factory _$VedomostDtoCopyWith(_VedomostDto value, $Res Function(_VedomostDto) _then) = __$VedomostDtoCopyWithImpl;
@override @useResult
$Res call({
 String? examTypeName, List<VedomostRowDto> rows
});




}
/// @nodoc
class __$VedomostDtoCopyWithImpl<$Res>
    implements _$VedomostDtoCopyWith<$Res> {
  __$VedomostDtoCopyWithImpl(this._self, this._then);

  final _VedomostDto _self;
  final $Res Function(_VedomostDto) _then;

/// Create a copy of VedomostDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examTypeName = freezed,Object? rows = null,}) {
  return _then(_VedomostDto(
examTypeName: freezed == examTypeName ? _self.examTypeName : examTypeName // ignore: cast_nullable_to_non_nullable
as String?,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<VedomostRowDto>,
  ));
}


}


/// @nodoc
mixin _$OtrabotkaDto {

 String get id; String get studentFio; String get groupName; String get subjectName; DateTime get missedDate; String? get lessonType;/// pending / done.
 String get status; String? get mark; DateTime? get doneDate;
/// Create a copy of OtrabotkaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtrabotkaDtoCopyWith<OtrabotkaDto> get copyWith => _$OtrabotkaDtoCopyWithImpl<OtrabotkaDto>(this as OtrabotkaDto, _$identity);

  /// Serializes this OtrabotkaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtrabotkaDto&&(identical(other.id, id) || other.id == id)&&(identical(other.studentFio, studentFio) || other.studentFio == studentFio)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.missedDate, missedDate) || other.missedDate == missedDate)&&(identical(other.lessonType, lessonType) || other.lessonType == lessonType)&&(identical(other.status, status) || other.status == status)&&(identical(other.mark, mark) || other.mark == mark)&&(identical(other.doneDate, doneDate) || other.doneDate == doneDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,studentFio,groupName,subjectName,missedDate,lessonType,status,mark,doneDate);

@override
String toString() {
  return 'OtrabotkaDto(id: $id, studentFio: $studentFio, groupName: $groupName, subjectName: $subjectName, missedDate: $missedDate, lessonType: $lessonType, status: $status, mark: $mark, doneDate: $doneDate)';
}


}

/// @nodoc
abstract mixin class $OtrabotkaDtoCopyWith<$Res>  {
  factory $OtrabotkaDtoCopyWith(OtrabotkaDto value, $Res Function(OtrabotkaDto) _then) = _$OtrabotkaDtoCopyWithImpl;
@useResult
$Res call({
 String id, String studentFio, String groupName, String subjectName, DateTime missedDate, String? lessonType, String status, String? mark, DateTime? doneDate
});




}
/// @nodoc
class _$OtrabotkaDtoCopyWithImpl<$Res>
    implements $OtrabotkaDtoCopyWith<$Res> {
  _$OtrabotkaDtoCopyWithImpl(this._self, this._then);

  final OtrabotkaDto _self;
  final $Res Function(OtrabotkaDto) _then;

/// Create a copy of OtrabotkaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? studentFio = null,Object? groupName = null,Object? subjectName = null,Object? missedDate = null,Object? lessonType = freezed,Object? status = null,Object? mark = freezed,Object? doneDate = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,studentFio: null == studentFio ? _self.studentFio : studentFio // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,missedDate: null == missedDate ? _self.missedDate : missedDate // ignore: cast_nullable_to_non_nullable
as DateTime,lessonType: freezed == lessonType ? _self.lessonType : lessonType // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,mark: freezed == mark ? _self.mark : mark // ignore: cast_nullable_to_non_nullable
as String?,doneDate: freezed == doneDate ? _self.doneDate : doneDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OtrabotkaDto].
extension OtrabotkaDtoPatterns on OtrabotkaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtrabotkaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtrabotkaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtrabotkaDto value)  $default,){
final _that = this;
switch (_that) {
case _OtrabotkaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtrabotkaDto value)?  $default,){
final _that = this;
switch (_that) {
case _OtrabotkaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String studentFio,  String groupName,  String subjectName,  DateTime missedDate,  String? lessonType,  String status,  String? mark,  DateTime? doneDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtrabotkaDto() when $default != null:
return $default(_that.id,_that.studentFio,_that.groupName,_that.subjectName,_that.missedDate,_that.lessonType,_that.status,_that.mark,_that.doneDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String studentFio,  String groupName,  String subjectName,  DateTime missedDate,  String? lessonType,  String status,  String? mark,  DateTime? doneDate)  $default,) {final _that = this;
switch (_that) {
case _OtrabotkaDto():
return $default(_that.id,_that.studentFio,_that.groupName,_that.subjectName,_that.missedDate,_that.lessonType,_that.status,_that.mark,_that.doneDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String studentFio,  String groupName,  String subjectName,  DateTime missedDate,  String? lessonType,  String status,  String? mark,  DateTime? doneDate)?  $default,) {final _that = this;
switch (_that) {
case _OtrabotkaDto() when $default != null:
return $default(_that.id,_that.studentFio,_that.groupName,_that.subjectName,_that.missedDate,_that.lessonType,_that.status,_that.mark,_that.doneDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtrabotkaDto implements OtrabotkaDto {
  const _OtrabotkaDto({required this.id, required this.studentFio, required this.groupName, required this.subjectName, required this.missedDate, this.lessonType, this.status = 'pending', this.mark, this.doneDate});
  factory _OtrabotkaDto.fromJson(Map<String, dynamic> json) => _$OtrabotkaDtoFromJson(json);

@override final  String id;
@override final  String studentFio;
@override final  String groupName;
@override final  String subjectName;
@override final  DateTime missedDate;
@override final  String? lessonType;
/// pending / done.
@override@JsonKey() final  String status;
@override final  String? mark;
@override final  DateTime? doneDate;

/// Create a copy of OtrabotkaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtrabotkaDtoCopyWith<_OtrabotkaDto> get copyWith => __$OtrabotkaDtoCopyWithImpl<_OtrabotkaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtrabotkaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtrabotkaDto&&(identical(other.id, id) || other.id == id)&&(identical(other.studentFio, studentFio) || other.studentFio == studentFio)&&(identical(other.groupName, groupName) || other.groupName == groupName)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.missedDate, missedDate) || other.missedDate == missedDate)&&(identical(other.lessonType, lessonType) || other.lessonType == lessonType)&&(identical(other.status, status) || other.status == status)&&(identical(other.mark, mark) || other.mark == mark)&&(identical(other.doneDate, doneDate) || other.doneDate == doneDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,studentFio,groupName,subjectName,missedDate,lessonType,status,mark,doneDate);

@override
String toString() {
  return 'OtrabotkaDto(id: $id, studentFio: $studentFio, groupName: $groupName, subjectName: $subjectName, missedDate: $missedDate, lessonType: $lessonType, status: $status, mark: $mark, doneDate: $doneDate)';
}


}

/// @nodoc
abstract mixin class _$OtrabotkaDtoCopyWith<$Res> implements $OtrabotkaDtoCopyWith<$Res> {
  factory _$OtrabotkaDtoCopyWith(_OtrabotkaDto value, $Res Function(_OtrabotkaDto) _then) = __$OtrabotkaDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String studentFio, String groupName, String subjectName, DateTime missedDate, String? lessonType, String status, String? mark, DateTime? doneDate
});




}
/// @nodoc
class __$OtrabotkaDtoCopyWithImpl<$Res>
    implements _$OtrabotkaDtoCopyWith<$Res> {
  __$OtrabotkaDtoCopyWithImpl(this._self, this._then);

  final _OtrabotkaDto _self;
  final $Res Function(_OtrabotkaDto) _then;

/// Create a copy of OtrabotkaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? studentFio = null,Object? groupName = null,Object? subjectName = null,Object? missedDate = null,Object? lessonType = freezed,Object? status = null,Object? mark = freezed,Object? doneDate = freezed,}) {
  return _then(_OtrabotkaDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,studentFio: null == studentFio ? _self.studentFio : studentFio // ignore: cast_nullable_to_non_nullable
as String,groupName: null == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,missedDate: null == missedDate ? _self.missedDate : missedDate // ignore: cast_nullable_to_non_nullable
as DateTime,lessonType: freezed == lessonType ? _self.lessonType : lessonType // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,mark: freezed == mark ? _self.mark : mark // ignore: cast_nullable_to_non_nullable
as String?,doneDate: freezed == doneDate ? _self.doneDate : doneDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
