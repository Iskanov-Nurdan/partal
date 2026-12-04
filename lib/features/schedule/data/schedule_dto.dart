import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/schedule.dart';

part 'schedule_dto.freezed.dart';
part 'schedule_dto.g.dart';

/// Пара в ответе прокси. Портал отдаёт сетку как HTML (PairNumber,
/// WeekDay1…6) — прокси разбирает ячейки в такие записи.
@freezed
abstract class LessonDto with _$LessonDto {
  const factory LessonDto({
    required String id,

    /// 1 — понедельник … 6 — суббота (WeekDay1…6).
    required int weekday,
    required int pairNumber,

    /// «08:00».
    required String start,
    required String end,
    required String discipline,

    /// lecture / practice / lab.
    String? type,
    String? room,
    String? teacher,
    String? group,
    int? subgroup,

    /// odd (числитель) / even (знаменатель) / null — каждую неделю.
    String? parity,
  }) = _LessonDto;

  factory LessonDto.fromJson(Map<String, dynamic> json) =>
      _$LessonDtoFromJson(json);
}

@freezed
abstract class ScheduleDto with _$ScheduleDto {
  const factory ScheduleDto({
    DateTime? semesterStart,
    @Default(<LessonDto>[]) List<LessonDto> lessons,
  }) = _ScheduleDto;

  factory ScheduleDto.fromJson(Map<String, dynamic> json) =>
      _$ScheduleDtoFromJson(json);
}

int _minutes(String hhmm) {
  final parts = hhmm.split(':');
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}

extension ScheduleDtoMapper on ScheduleDto {
  Schedule toDomain() => Schedule(
    semesterStart: semesterStart,
    lessons: [
      for (final l in lessons)
        Lesson(
          id: l.id,
          weekday: l.weekday,
          pairNumber: l.pairNumber,
          startMinute: _minutes(l.start),
          endMinute: _minutes(l.end),
          discipline: l.discipline,
          type: LessonType.parse(l.type),
          room: l.room,
          teacher: l.teacher,
          group: l.group,
          subgroup: l.subgroup,
          parity: WeekParity.parse(l.parity),
        ),
    ],
  );
}
