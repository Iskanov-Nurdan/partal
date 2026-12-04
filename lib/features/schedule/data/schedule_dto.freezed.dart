// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonDto {

 String get id;/// 1 — понедельник … 6 — суббота (WeekDay1…6).
 int get weekday; int get pairNumber;/// «08:00».
 String get start; String get end; String get discipline;/// lecture / practice / lab.
 String? get type; String? get room; String? get teacher; String? get group; int? get subgroup;/// odd (числитель) / even (знаменатель) / null — каждую неделю.
 String? get parity;
/// Create a copy of LessonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonDtoCopyWith<LessonDto> get copyWith => _$LessonDtoCopyWithImpl<LessonDto>(this as LessonDto, _$identity);

  /// Serializes this LessonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.pairNumber, pairNumber) || other.pairNumber == pairNumber)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.discipline, discipline) || other.discipline == discipline)&&(identical(other.type, type) || other.type == type)&&(identical(other.room, room) || other.room == room)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.group, group) || other.group == group)&&(identical(other.subgroup, subgroup) || other.subgroup == subgroup)&&(identical(other.parity, parity) || other.parity == parity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,weekday,pairNumber,start,end,discipline,type,room,teacher,group,subgroup,parity);

@override
String toString() {
  return 'LessonDto(id: $id, weekday: $weekday, pairNumber: $pairNumber, start: $start, end: $end, discipline: $discipline, type: $type, room: $room, teacher: $teacher, group: $group, subgroup: $subgroup, parity: $parity)';
}


}

/// @nodoc
abstract mixin class $LessonDtoCopyWith<$Res>  {
  factory $LessonDtoCopyWith(LessonDto value, $Res Function(LessonDto) _then) = _$LessonDtoCopyWithImpl;
@useResult
$Res call({
 String id, int weekday, int pairNumber, String start, String end, String discipline, String? type, String? room, String? teacher, String? group, int? subgroup, String? parity
});




}
/// @nodoc
class _$LessonDtoCopyWithImpl<$Res>
    implements $LessonDtoCopyWith<$Res> {
  _$LessonDtoCopyWithImpl(this._self, this._then);

  final LessonDto _self;
  final $Res Function(LessonDto) _then;

/// Create a copy of LessonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? weekday = null,Object? pairNumber = null,Object? start = null,Object? end = null,Object? discipline = null,Object? type = freezed,Object? room = freezed,Object? teacher = freezed,Object? group = freezed,Object? subgroup = freezed,Object? parity = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,pairNumber: null == pairNumber ? _self.pairNumber : pairNumber // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,discipline: null == discipline ? _self.discipline : discipline // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,subgroup: freezed == subgroup ? _self.subgroup : subgroup // ignore: cast_nullable_to_non_nullable
as int?,parity: freezed == parity ? _self.parity : parity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonDto].
extension LessonDtoPatterns on LessonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonDto value)  $default,){
final _that = this;
switch (_that) {
case _LessonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonDto value)?  $default,){
final _that = this;
switch (_that) {
case _LessonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int weekday,  int pairNumber,  String start,  String end,  String discipline,  String? type,  String? room,  String? teacher,  String? group,  int? subgroup,  String? parity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonDto() when $default != null:
return $default(_that.id,_that.weekday,_that.pairNumber,_that.start,_that.end,_that.discipline,_that.type,_that.room,_that.teacher,_that.group,_that.subgroup,_that.parity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int weekday,  int pairNumber,  String start,  String end,  String discipline,  String? type,  String? room,  String? teacher,  String? group,  int? subgroup,  String? parity)  $default,) {final _that = this;
switch (_that) {
case _LessonDto():
return $default(_that.id,_that.weekday,_that.pairNumber,_that.start,_that.end,_that.discipline,_that.type,_that.room,_that.teacher,_that.group,_that.subgroup,_that.parity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int weekday,  int pairNumber,  String start,  String end,  String discipline,  String? type,  String? room,  String? teacher,  String? group,  int? subgroup,  String? parity)?  $default,) {final _that = this;
switch (_that) {
case _LessonDto() when $default != null:
return $default(_that.id,_that.weekday,_that.pairNumber,_that.start,_that.end,_that.discipline,_that.type,_that.room,_that.teacher,_that.group,_that.subgroup,_that.parity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonDto implements LessonDto {
  const _LessonDto({required this.id, required this.weekday, required this.pairNumber, required this.start, required this.end, required this.discipline, this.type, this.room, this.teacher, this.group, this.subgroup, this.parity});
  factory _LessonDto.fromJson(Map<String, dynamic> json) => _$LessonDtoFromJson(json);

@override final  String id;
/// 1 — понедельник … 6 — суббота (WeekDay1…6).
@override final  int weekday;
@override final  int pairNumber;
/// «08:00».
@override final  String start;
@override final  String end;
@override final  String discipline;
/// lecture / practice / lab.
@override final  String? type;
@override final  String? room;
@override final  String? teacher;
@override final  String? group;
@override final  int? subgroup;
/// odd (числитель) / even (знаменатель) / null — каждую неделю.
@override final  String? parity;

/// Create a copy of LessonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonDtoCopyWith<_LessonDto> get copyWith => __$LessonDtoCopyWithImpl<_LessonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.pairNumber, pairNumber) || other.pairNumber == pairNumber)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.discipline, discipline) || other.discipline == discipline)&&(identical(other.type, type) || other.type == type)&&(identical(other.room, room) || other.room == room)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.group, group) || other.group == group)&&(identical(other.subgroup, subgroup) || other.subgroup == subgroup)&&(identical(other.parity, parity) || other.parity == parity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,weekday,pairNumber,start,end,discipline,type,room,teacher,group,subgroup,parity);

@override
String toString() {
  return 'LessonDto(id: $id, weekday: $weekday, pairNumber: $pairNumber, start: $start, end: $end, discipline: $discipline, type: $type, room: $room, teacher: $teacher, group: $group, subgroup: $subgroup, parity: $parity)';
}


}

/// @nodoc
abstract mixin class _$LessonDtoCopyWith<$Res> implements $LessonDtoCopyWith<$Res> {
  factory _$LessonDtoCopyWith(_LessonDto value, $Res Function(_LessonDto) _then) = __$LessonDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int weekday, int pairNumber, String start, String end, String discipline, String? type, String? room, String? teacher, String? group, int? subgroup, String? parity
});




}
/// @nodoc
class __$LessonDtoCopyWithImpl<$Res>
    implements _$LessonDtoCopyWith<$Res> {
  __$LessonDtoCopyWithImpl(this._self, this._then);

  final _LessonDto _self;
  final $Res Function(_LessonDto) _then;

/// Create a copy of LessonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? weekday = null,Object? pairNumber = null,Object? start = null,Object? end = null,Object? discipline = null,Object? type = freezed,Object? room = freezed,Object? teacher = freezed,Object? group = freezed,Object? subgroup = freezed,Object? parity = freezed,}) {
  return _then(_LessonDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,pairNumber: null == pairNumber ? _self.pairNumber : pairNumber // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,discipline: null == discipline ? _self.discipline : discipline // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,room: freezed == room ? _self.room : room // ignore: cast_nullable_to_non_nullable
as String?,teacher: freezed == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as String?,group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String?,subgroup: freezed == subgroup ? _self.subgroup : subgroup // ignore: cast_nullable_to_non_nullable
as int?,parity: freezed == parity ? _self.parity : parity // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ScheduleDto {

 DateTime? get semesterStart; List<LessonDto> get lessons;
/// Create a copy of ScheduleDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleDtoCopyWith<ScheduleDto> get copyWith => _$ScheduleDtoCopyWithImpl<ScheduleDto>(this as ScheduleDto, _$identity);

  /// Serializes this ScheduleDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduleDto&&(identical(other.semesterStart, semesterStart) || other.semesterStart == semesterStart)&&const DeepCollectionEquality().equals(other.lessons, lessons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,semesterStart,const DeepCollectionEquality().hash(lessons));

@override
String toString() {
  return 'ScheduleDto(semesterStart: $semesterStart, lessons: $lessons)';
}


}

/// @nodoc
abstract mixin class $ScheduleDtoCopyWith<$Res>  {
  factory $ScheduleDtoCopyWith(ScheduleDto value, $Res Function(ScheduleDto) _then) = _$ScheduleDtoCopyWithImpl;
@useResult
$Res call({
 DateTime? semesterStart, List<LessonDto> lessons
});




}
/// @nodoc
class _$ScheduleDtoCopyWithImpl<$Res>
    implements $ScheduleDtoCopyWith<$Res> {
  _$ScheduleDtoCopyWithImpl(this._self, this._then);

  final ScheduleDto _self;
  final $Res Function(ScheduleDto) _then;

/// Create a copy of ScheduleDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? semesterStart = freezed,Object? lessons = null,}) {
  return _then(_self.copyWith(
semesterStart: freezed == semesterStart ? _self.semesterStart : semesterStart // ignore: cast_nullable_to_non_nullable
as DateTime?,lessons: null == lessons ? _self.lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<LessonDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScheduleDto].
extension ScheduleDtoPatterns on ScheduleDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScheduleDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScheduleDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScheduleDto value)  $default,){
final _that = this;
switch (_that) {
case _ScheduleDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScheduleDto value)?  $default,){
final _that = this;
switch (_that) {
case _ScheduleDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? semesterStart,  List<LessonDto> lessons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScheduleDto() when $default != null:
return $default(_that.semesterStart,_that.lessons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? semesterStart,  List<LessonDto> lessons)  $default,) {final _that = this;
switch (_that) {
case _ScheduleDto():
return $default(_that.semesterStart,_that.lessons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? semesterStart,  List<LessonDto> lessons)?  $default,) {final _that = this;
switch (_that) {
case _ScheduleDto() when $default != null:
return $default(_that.semesterStart,_that.lessons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScheduleDto implements ScheduleDto {
  const _ScheduleDto({this.semesterStart, final  List<LessonDto> lessons = const <LessonDto>[]}): _lessons = lessons;
  factory _ScheduleDto.fromJson(Map<String, dynamic> json) => _$ScheduleDtoFromJson(json);

@override final  DateTime? semesterStart;
 final  List<LessonDto> _lessons;
@override@JsonKey() List<LessonDto> get lessons {
  if (_lessons is EqualUnmodifiableListView) return _lessons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lessons);
}


/// Create a copy of ScheduleDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleDtoCopyWith<_ScheduleDto> get copyWith => __$ScheduleDtoCopyWithImpl<_ScheduleDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduleDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScheduleDto&&(identical(other.semesterStart, semesterStart) || other.semesterStart == semesterStart)&&const DeepCollectionEquality().equals(other._lessons, _lessons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,semesterStart,const DeepCollectionEquality().hash(_lessons));

@override
String toString() {
  return 'ScheduleDto(semesterStart: $semesterStart, lessons: $lessons)';
}


}

/// @nodoc
abstract mixin class _$ScheduleDtoCopyWith<$Res> implements $ScheduleDtoCopyWith<$Res> {
  factory _$ScheduleDtoCopyWith(_ScheduleDto value, $Res Function(_ScheduleDto) _then) = __$ScheduleDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime? semesterStart, List<LessonDto> lessons
});




}
/// @nodoc
class __$ScheduleDtoCopyWithImpl<$Res>
    implements _$ScheduleDtoCopyWith<$Res> {
  __$ScheduleDtoCopyWithImpl(this._self, this._then);

  final _ScheduleDto _self;
  final $Res Function(_ScheduleDto) _then;

/// Create a copy of ScheduleDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? semesterStart = freezed,Object? lessons = null,}) {
  return _then(_ScheduleDto(
semesterStart: freezed == semesterStart ? _self.semesterStart : semesterStart // ignore: cast_nullable_to_non_nullable
as DateTime?,lessons: null == lessons ? _self._lessons : lessons // ignore: cast_nullable_to_non_nullable
as List<LessonDto>,
  ));
}


}

// dart format on
