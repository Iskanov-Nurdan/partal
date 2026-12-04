// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonDto _$LessonDtoFromJson(Map<String, dynamic> json) => _LessonDto(
  id: json['id'] as String,
  weekday: (json['weekday'] as num).toInt(),
  pairNumber: (json['pairNumber'] as num).toInt(),
  start: json['start'] as String,
  end: json['end'] as String,
  discipline: json['discipline'] as String,
  type: json['type'] as String?,
  room: json['room'] as String?,
  teacher: json['teacher'] as String?,
  group: json['group'] as String?,
  subgroup: (json['subgroup'] as num?)?.toInt(),
  parity: json['parity'] as String?,
);

Map<String, dynamic> _$LessonDtoToJson(_LessonDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'weekday': instance.weekday,
      'pairNumber': instance.pairNumber,
      'start': instance.start,
      'end': instance.end,
      'discipline': instance.discipline,
      'type': ?instance.type,
      'room': ?instance.room,
      'teacher': ?instance.teacher,
      'group': ?instance.group,
      'subgroup': ?instance.subgroup,
      'parity': ?instance.parity,
    };

_ScheduleDto _$ScheduleDtoFromJson(Map<String, dynamic> json) => _ScheduleDto(
  semesterStart: json['semesterStart'] == null
      ? null
      : DateTime.parse(json['semesterStart'] as String),
  lessons:
      (json['lessons'] as List<dynamic>?)
          ?.map((e) => LessonDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LessonDto>[],
);

Map<String, dynamic> _$ScheduleDtoToJson(_ScheduleDto instance) =>
    <String, dynamic>{
      'semesterStart': ?instance.semesterStart?.toIso8601String(),
      'lessons': instance.lessons.map((e) => e.toJson()).toList(),
    };
