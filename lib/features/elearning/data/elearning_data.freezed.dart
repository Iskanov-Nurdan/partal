// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'elearning_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubjectDto {

 String get id; String get subjectName; String? get teacherFio; int? get materialsCount;
/// Create a copy of SubjectDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectDtoCopyWith<SubjectDto> get copyWith => _$SubjectDtoCopyWithImpl<SubjectDto>(this as SubjectDto, _$identity);

  /// Serializes this SubjectDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectDto&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.teacherFio, teacherFio) || other.teacherFio == teacherFio)&&(identical(other.materialsCount, materialsCount) || other.materialsCount == materialsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,subjectName,teacherFio,materialsCount);

@override
String toString() {
  return 'SubjectDto(id: $id, subjectName: $subjectName, teacherFio: $teacherFio, materialsCount: $materialsCount)';
}


}

/// @nodoc
abstract mixin class $SubjectDtoCopyWith<$Res>  {
  factory $SubjectDtoCopyWith(SubjectDto value, $Res Function(SubjectDto) _then) = _$SubjectDtoCopyWithImpl;
@useResult
$Res call({
 String id, String subjectName, String? teacherFio, int? materialsCount
});




}
/// @nodoc
class _$SubjectDtoCopyWithImpl<$Res>
    implements $SubjectDtoCopyWith<$Res> {
  _$SubjectDtoCopyWithImpl(this._self, this._then);

  final SubjectDto _self;
  final $Res Function(SubjectDto) _then;

/// Create a copy of SubjectDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? subjectName = null,Object? teacherFio = freezed,Object? materialsCount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,teacherFio: freezed == teacherFio ? _self.teacherFio : teacherFio // ignore: cast_nullable_to_non_nullable
as String?,materialsCount: freezed == materialsCount ? _self.materialsCount : materialsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubjectDto].
extension SubjectDtoPatterns on SubjectDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectDto value)  $default,){
final _that = this;
switch (_that) {
case _SubjectDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectDto value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String subjectName,  String? teacherFio,  int? materialsCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectDto() when $default != null:
return $default(_that.id,_that.subjectName,_that.teacherFio,_that.materialsCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String subjectName,  String? teacherFio,  int? materialsCount)  $default,) {final _that = this;
switch (_that) {
case _SubjectDto():
return $default(_that.id,_that.subjectName,_that.teacherFio,_that.materialsCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String subjectName,  String? teacherFio,  int? materialsCount)?  $default,) {final _that = this;
switch (_that) {
case _SubjectDto() when $default != null:
return $default(_that.id,_that.subjectName,_that.teacherFio,_that.materialsCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubjectDto implements SubjectDto {
  const _SubjectDto({required this.id, required this.subjectName, this.teacherFio, this.materialsCount});
  factory _SubjectDto.fromJson(Map<String, dynamic> json) => _$SubjectDtoFromJson(json);

@override final  String id;
@override final  String subjectName;
@override final  String? teacherFio;
@override final  int? materialsCount;

/// Create a copy of SubjectDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectDtoCopyWith<_SubjectDto> get copyWith => __$SubjectDtoCopyWithImpl<_SubjectDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubjectDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectDto&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.teacherFio, teacherFio) || other.teacherFio == teacherFio)&&(identical(other.materialsCount, materialsCount) || other.materialsCount == materialsCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,subjectName,teacherFio,materialsCount);

@override
String toString() {
  return 'SubjectDto(id: $id, subjectName: $subjectName, teacherFio: $teacherFio, materialsCount: $materialsCount)';
}


}

/// @nodoc
abstract mixin class _$SubjectDtoCopyWith<$Res> implements $SubjectDtoCopyWith<$Res> {
  factory _$SubjectDtoCopyWith(_SubjectDto value, $Res Function(_SubjectDto) _then) = __$SubjectDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String subjectName, String? teacherFio, int? materialsCount
});




}
/// @nodoc
class __$SubjectDtoCopyWithImpl<$Res>
    implements _$SubjectDtoCopyWith<$Res> {
  __$SubjectDtoCopyWithImpl(this._self, this._then);

  final _SubjectDto _self;
  final $Res Function(_SubjectDto) _then;

/// Create a copy of SubjectDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? subjectName = null,Object? teacherFio = freezed,Object? materialsCount = freezed,}) {
  return _then(_SubjectDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,teacherFio: freezed == teacherFio ? _self.teacherFio : teacherFio // ignore: cast_nullable_to_non_nullable
as String?,materialsCount: freezed == materialsCount ? _self.materialsCount : materialsCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MaterialDto {

 String get id; String get title; String? get fileName;/// pdf / doc / ppt / xls / zip / video / link …
 String? get fileType;/// Размер в байтах.
 int? get fileSize; String? get url; DateTime? get addedAt;
/// Create a copy of MaterialDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaterialDtoCopyWith<MaterialDto> get copyWith => _$MaterialDtoCopyWithImpl<MaterialDto>(this as MaterialDto, _$identity);

  /// Serializes this MaterialDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaterialDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.url, url) || other.url == url)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,fileName,fileType,fileSize,url,addedAt);

@override
String toString() {
  return 'MaterialDto(id: $id, title: $title, fileName: $fileName, fileType: $fileType, fileSize: $fileSize, url: $url, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class $MaterialDtoCopyWith<$Res>  {
  factory $MaterialDtoCopyWith(MaterialDto value, $Res Function(MaterialDto) _then) = _$MaterialDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? fileName, String? fileType, int? fileSize, String? url, DateTime? addedAt
});




}
/// @nodoc
class _$MaterialDtoCopyWithImpl<$Res>
    implements $MaterialDtoCopyWith<$Res> {
  _$MaterialDtoCopyWithImpl(this._self, this._then);

  final MaterialDto _self;
  final $Res Function(MaterialDto) _then;

/// Create a copy of MaterialDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? fileName = freezed,Object? fileType = freezed,Object? fileSize = freezed,Object? url = freezed,Object? addedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,fileType: freezed == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as String?,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MaterialDto].
extension MaterialDtoPatterns on MaterialDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaterialDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaterialDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaterialDto value)  $default,){
final _that = this;
switch (_that) {
case _MaterialDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaterialDto value)?  $default,){
final _that = this;
switch (_that) {
case _MaterialDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? fileName,  String? fileType,  int? fileSize,  String? url,  DateTime? addedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaterialDto() when $default != null:
return $default(_that.id,_that.title,_that.fileName,_that.fileType,_that.fileSize,_that.url,_that.addedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? fileName,  String? fileType,  int? fileSize,  String? url,  DateTime? addedAt)  $default,) {final _that = this;
switch (_that) {
case _MaterialDto():
return $default(_that.id,_that.title,_that.fileName,_that.fileType,_that.fileSize,_that.url,_that.addedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? fileName,  String? fileType,  int? fileSize,  String? url,  DateTime? addedAt)?  $default,) {final _that = this;
switch (_that) {
case _MaterialDto() when $default != null:
return $default(_that.id,_that.title,_that.fileName,_that.fileType,_that.fileSize,_that.url,_that.addedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaterialDto implements MaterialDto {
  const _MaterialDto({required this.id, required this.title, this.fileName, this.fileType, this.fileSize, this.url, this.addedAt});
  factory _MaterialDto.fromJson(Map<String, dynamic> json) => _$MaterialDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? fileName;
/// pdf / doc / ppt / xls / zip / video / link …
@override final  String? fileType;
/// Размер в байтах.
@override final  int? fileSize;
@override final  String? url;
@override final  DateTime? addedAt;

/// Create a copy of MaterialDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialDtoCopyWith<_MaterialDto> get copyWith => __$MaterialDtoCopyWithImpl<_MaterialDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaterialDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.url, url) || other.url == url)&&(identical(other.addedAt, addedAt) || other.addedAt == addedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,fileName,fileType,fileSize,url,addedAt);

@override
String toString() {
  return 'MaterialDto(id: $id, title: $title, fileName: $fileName, fileType: $fileType, fileSize: $fileSize, url: $url, addedAt: $addedAt)';
}


}

/// @nodoc
abstract mixin class _$MaterialDtoCopyWith<$Res> implements $MaterialDtoCopyWith<$Res> {
  factory _$MaterialDtoCopyWith(_MaterialDto value, $Res Function(_MaterialDto) _then) = __$MaterialDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? fileName, String? fileType, int? fileSize, String? url, DateTime? addedAt
});




}
/// @nodoc
class __$MaterialDtoCopyWithImpl<$Res>
    implements _$MaterialDtoCopyWith<$Res> {
  __$MaterialDtoCopyWithImpl(this._self, this._then);

  final _MaterialDto _self;
  final $Res Function(_MaterialDto) _then;

/// Create a copy of MaterialDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? fileName = freezed,Object? fileType = freezed,Object? fileSize = freezed,Object? url = freezed,Object? addedAt = freezed,}) {
  return _then(_MaterialDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,fileType: freezed == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as String?,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,addedAt: freezed == addedAt ? _self.addedAt : addedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TestSessionDto {

 String get id; String get title; String? get subjectName; DateTime? get startAt; DateTime? get endAt; int? get durationMinutes; int? get questionsCount;/// available / upcoming / finished.
 String? get status; double? get score; double? get maxScore;
/// Create a copy of TestSessionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestSessionDtoCopyWith<TestSessionDto> get copyWith => _$TestSessionDtoCopyWithImpl<TestSessionDto>(this as TestSessionDto, _$identity);

  /// Serializes this TestSessionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestSessionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.questionsCount, questionsCount) || other.questionsCount == questionsCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.score, score) || other.score == score)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,subjectName,startAt,endAt,durationMinutes,questionsCount,status,score,maxScore);

@override
String toString() {
  return 'TestSessionDto(id: $id, title: $title, subjectName: $subjectName, startAt: $startAt, endAt: $endAt, durationMinutes: $durationMinutes, questionsCount: $questionsCount, status: $status, score: $score, maxScore: $maxScore)';
}


}

/// @nodoc
abstract mixin class $TestSessionDtoCopyWith<$Res>  {
  factory $TestSessionDtoCopyWith(TestSessionDto value, $Res Function(TestSessionDto) _then) = _$TestSessionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? subjectName, DateTime? startAt, DateTime? endAt, int? durationMinutes, int? questionsCount, String? status, double? score, double? maxScore
});




}
/// @nodoc
class _$TestSessionDtoCopyWithImpl<$Res>
    implements $TestSessionDtoCopyWith<$Res> {
  _$TestSessionDtoCopyWithImpl(this._self, this._then);

  final TestSessionDto _self;
  final $Res Function(TestSessionDto) _then;

/// Create a copy of TestSessionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? subjectName = freezed,Object? startAt = freezed,Object? endAt = freezed,Object? durationMinutes = freezed,Object? questionsCount = freezed,Object? status = freezed,Object? score = freezed,Object? maxScore = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,questionsCount: freezed == questionsCount ? _self.questionsCount : questionsCount // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,maxScore: freezed == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TestSessionDto].
extension TestSessionDtoPatterns on TestSessionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestSessionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestSessionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestSessionDto value)  $default,){
final _that = this;
switch (_that) {
case _TestSessionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestSessionDto value)?  $default,){
final _that = this;
switch (_that) {
case _TestSessionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? subjectName,  DateTime? startAt,  DateTime? endAt,  int? durationMinutes,  int? questionsCount,  String? status,  double? score,  double? maxScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestSessionDto() when $default != null:
return $default(_that.id,_that.title,_that.subjectName,_that.startAt,_that.endAt,_that.durationMinutes,_that.questionsCount,_that.status,_that.score,_that.maxScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? subjectName,  DateTime? startAt,  DateTime? endAt,  int? durationMinutes,  int? questionsCount,  String? status,  double? score,  double? maxScore)  $default,) {final _that = this;
switch (_that) {
case _TestSessionDto():
return $default(_that.id,_that.title,_that.subjectName,_that.startAt,_that.endAt,_that.durationMinutes,_that.questionsCount,_that.status,_that.score,_that.maxScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? subjectName,  DateTime? startAt,  DateTime? endAt,  int? durationMinutes,  int? questionsCount,  String? status,  double? score,  double? maxScore)?  $default,) {final _that = this;
switch (_that) {
case _TestSessionDto() when $default != null:
return $default(_that.id,_that.title,_that.subjectName,_that.startAt,_that.endAt,_that.durationMinutes,_that.questionsCount,_that.status,_that.score,_that.maxScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestSessionDto implements TestSessionDto {
  const _TestSessionDto({required this.id, required this.title, this.subjectName, this.startAt, this.endAt, this.durationMinutes, this.questionsCount, this.status, this.score, this.maxScore});
  factory _TestSessionDto.fromJson(Map<String, dynamic> json) => _$TestSessionDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? subjectName;
@override final  DateTime? startAt;
@override final  DateTime? endAt;
@override final  int? durationMinutes;
@override final  int? questionsCount;
/// available / upcoming / finished.
@override final  String? status;
@override final  double? score;
@override final  double? maxScore;

/// Create a copy of TestSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestSessionDtoCopyWith<_TestSessionDto> get copyWith => __$TestSessionDtoCopyWithImpl<_TestSessionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestSessionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestSessionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.questionsCount, questionsCount) || other.questionsCount == questionsCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.score, score) || other.score == score)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,subjectName,startAt,endAt,durationMinutes,questionsCount,status,score,maxScore);

@override
String toString() {
  return 'TestSessionDto(id: $id, title: $title, subjectName: $subjectName, startAt: $startAt, endAt: $endAt, durationMinutes: $durationMinutes, questionsCount: $questionsCount, status: $status, score: $score, maxScore: $maxScore)';
}


}

/// @nodoc
abstract mixin class _$TestSessionDtoCopyWith<$Res> implements $TestSessionDtoCopyWith<$Res> {
  factory _$TestSessionDtoCopyWith(_TestSessionDto value, $Res Function(_TestSessionDto) _then) = __$TestSessionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? subjectName, DateTime? startAt, DateTime? endAt, int? durationMinutes, int? questionsCount, String? status, double? score, double? maxScore
});




}
/// @nodoc
class __$TestSessionDtoCopyWithImpl<$Res>
    implements _$TestSessionDtoCopyWith<$Res> {
  __$TestSessionDtoCopyWithImpl(this._self, this._then);

  final _TestSessionDto _self;
  final $Res Function(_TestSessionDto) _then;

/// Create a copy of TestSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subjectName = freezed,Object? startAt = freezed,Object? endAt = freezed,Object? durationMinutes = freezed,Object? questionsCount = freezed,Object? status = freezed,Object? score = freezed,Object? maxScore = freezed,}) {
  return _then(_TestSessionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subjectName: freezed == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String?,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,questionsCount: freezed == questionsCount ? _self.questionsCount : questionsCount // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,maxScore: freezed == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$ResourceGroupDto {

 String get subjectName; List<MaterialDto> get items;
/// Create a copy of ResourceGroupDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResourceGroupDtoCopyWith<ResourceGroupDto> get copyWith => _$ResourceGroupDtoCopyWithImpl<ResourceGroupDto>(this as ResourceGroupDto, _$identity);

  /// Serializes this ResourceGroupDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResourceGroupDto&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectName,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ResourceGroupDto(subjectName: $subjectName, items: $items)';
}


}

/// @nodoc
abstract mixin class $ResourceGroupDtoCopyWith<$Res>  {
  factory $ResourceGroupDtoCopyWith(ResourceGroupDto value, $Res Function(ResourceGroupDto) _then) = _$ResourceGroupDtoCopyWithImpl;
@useResult
$Res call({
 String subjectName, List<MaterialDto> items
});




}
/// @nodoc
class _$ResourceGroupDtoCopyWithImpl<$Res>
    implements $ResourceGroupDtoCopyWith<$Res> {
  _$ResourceGroupDtoCopyWithImpl(this._self, this._then);

  final ResourceGroupDto _self;
  final $Res Function(ResourceGroupDto) _then;

/// Create a copy of ResourceGroupDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subjectName = null,Object? items = null,}) {
  return _then(_self.copyWith(
subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MaterialDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResourceGroupDto].
extension ResourceGroupDtoPatterns on ResourceGroupDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResourceGroupDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResourceGroupDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResourceGroupDto value)  $default,){
final _that = this;
switch (_that) {
case _ResourceGroupDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResourceGroupDto value)?  $default,){
final _that = this;
switch (_that) {
case _ResourceGroupDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String subjectName,  List<MaterialDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResourceGroupDto() when $default != null:
return $default(_that.subjectName,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String subjectName,  List<MaterialDto> items)  $default,) {final _that = this;
switch (_that) {
case _ResourceGroupDto():
return $default(_that.subjectName,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String subjectName,  List<MaterialDto> items)?  $default,) {final _that = this;
switch (_that) {
case _ResourceGroupDto() when $default != null:
return $default(_that.subjectName,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResourceGroupDto implements ResourceGroupDto {
  const _ResourceGroupDto({required this.subjectName, final  List<MaterialDto> items = const <MaterialDto>[]}): _items = items;
  factory _ResourceGroupDto.fromJson(Map<String, dynamic> json) => _$ResourceGroupDtoFromJson(json);

@override final  String subjectName;
 final  List<MaterialDto> _items;
@override@JsonKey() List<MaterialDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ResourceGroupDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResourceGroupDtoCopyWith<_ResourceGroupDto> get copyWith => __$ResourceGroupDtoCopyWithImpl<_ResourceGroupDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResourceGroupDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResourceGroupDto&&(identical(other.subjectName, subjectName) || other.subjectName == subjectName)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,subjectName,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ResourceGroupDto(subjectName: $subjectName, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ResourceGroupDtoCopyWith<$Res> implements $ResourceGroupDtoCopyWith<$Res> {
  factory _$ResourceGroupDtoCopyWith(_ResourceGroupDto value, $Res Function(_ResourceGroupDto) _then) = __$ResourceGroupDtoCopyWithImpl;
@override @useResult
$Res call({
 String subjectName, List<MaterialDto> items
});




}
/// @nodoc
class __$ResourceGroupDtoCopyWithImpl<$Res>
    implements _$ResourceGroupDtoCopyWith<$Res> {
  __$ResourceGroupDtoCopyWithImpl(this._self, this._then);

  final _ResourceGroupDto _self;
  final $Res Function(_ResourceGroupDto) _then;

/// Create a copy of ResourceGroupDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subjectName = null,Object? items = null,}) {
  return _then(_ResourceGroupDto(
subjectName: null == subjectName ? _self.subjectName : subjectName // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MaterialDto>,
  ));
}


}

// dart format on
