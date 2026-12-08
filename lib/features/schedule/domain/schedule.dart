import 'package:flutter/foundation.dart';

import '../../../core/utils/json.dart';

/// Вид занятия.
enum LessonType {
  lecture,
  practice,
  lab,
  other;

  static LessonType parse(String? raw) => switch (raw?.toLowerCase().trim()) {
    'lecture' || 'лек' || 'лекция' => LessonType.lecture,
    'practice' || 'seminar' || 'пр' || 'практика' => LessonType.practice,
    'lab' || 'лаб' || 'лабораторная' => LessonType.lab,
    _ => LessonType.other,
  };
}

/// Чётность недели: числитель / знаменатель.
enum WeekParity {
  odd,
  even;

  static WeekParity? parse(String? raw) => switch (raw?.toLowerCase()) {
    'odd' || 'числитель' => WeekParity.odd,
    'even' || 'знаменатель' => WeekParity.even,
    _ => null,
  };
}

/// Пара из сетки расписания (повторяется каждую неделю семестра).
@immutable
class Lesson {
  const Lesson({
    required this.id,
    required this.weekday,
    required this.pairNumber,
    required this.startMinute,
    required this.endMinute,
    required this.discipline,
    required this.type,
    this.room,
    this.teacher,
    this.group,
    this.subgroup,
    this.parity,
  });

  final String id;

  /// 1 — понедельник … 6 — суббота.
  final int weekday;
  final int pairNumber;

  /// Начало и конец в минутах от полуночи.
  final int startMinute;
  final int endMinute;
  final String discipline;
  final LessonType type;
  final String? room;

  /// Для студента — кто ведёт.
  final String? teacher;

  /// Для преподавателя — у какой группы.
  final String? group;

  /// Номер подгруппы (null — вся группа).
  final int? subgroup;

  /// Только по числителю / знаменателю (null — каждую неделю).
  final WeekParity? parity;

  /// Пары, которые идут подряд как одно занятие (сдвоенная пара).
  bool continues(Lesson next) =>
      next.weekday == weekday &&
      next.pairNumber == pairNumber + 1 &&
      next.discipline == discipline &&
      next.type == type &&
      next.room == room &&
      next.teacher == teacher &&
      next.group == group &&
      next.subgroup == subgroup &&
      next.parity == parity;
}

/// Занятие на конкретную дату: одна пара или сдвоенная.
@immutable
class LessonBlock {
  const LessonBlock({
    required this.date,
    required this.lessons,
  });

  final DateTime date;

  /// Одна или несколько пар подряд.
  final List<Lesson> lessons;

  Lesson get first => lessons.first;
  int get firstPair => lessons.first.pairNumber;
  int get lastPair => lessons.last.pairNumber;
  bool get isDouble => lessons.length > 1;

  DateTime get start => date.add(Duration(minutes: first.startMinute));
  DateTime get end => date.add(Duration(minutes: lessons.last.endMinute));

  bool isNow(DateTime now) => !now.isBefore(start) && now.isBefore(end);

  /// Доля прошедшего времени для идущей пары.
  double progress(DateTime now) {
    final total = end.difference(start).inSeconds;
    if (total <= 0) return 0;
    return (now.difference(start).inSeconds / total).clamp(0.0, 1.0);
  }
}

/// Расписание семестра.
@immutable
class Schedule {
  const Schedule({required this.lessons, this.semesterStart});

  final List<Lesson> lessons;

  /// Начало семестра — от него считается числитель / знаменатель.
  final DateTime? semesterStart;

  /// Числитель или знаменатель на неделе с датой [day].
  /// Первая неделя семестра — числитель.
  WeekParity? parityOf(DateTime day) {
    final start = semesterStart;
    if (start == null) return null;
    final weeks = mondayOf(day).difference(mondayOf(start)).inDays ~/ 7;
    return weeks.isEven ? WeekParity.odd : WeekParity.even;
  }

  /// Занятия дня: с учётом чётности недели, сдвоенные пары склеены.
  /// Пары подгрупп в одно время идут друг за другом.
  List<LessonBlock> blocksOn(DateTime day) {
    final date = dateOnly(day);
    final parity = parityOf(date);
    final list =
        lessons
            .where(
              (l) =>
                  l.weekday == date.weekday &&
                  (l.parity == null || parity == null || l.parity == parity),
            )
            .toList()
          ..sort((a, b) {
            final bySub = (a.subgroup ?? 0).compareTo(b.subgroup ?? 0);
            final byPair = a.pairNumber.compareTo(b.pairNumber);
            return byPair != 0 ? byPair : bySub;
          });

    final blocks = <List<Lesson>>[];
    for (final l in list) {
      final open = blocks.where((b) => b.last.continues(l)).firstOrNull;
      if (open != null) {
        open.add(l);
      } else {
        blocks.add([l]);
      }
    }
    return [for (final b in blocks) LessonBlock(date: date, lessons: b)]
      ..sort((a, b) {
        final byStart = a.first.startMinute.compareTo(b.first.startMinute);
        return byStart != 0
            ? byStart
            : (a.first.subgroup ?? 0).compareTo(b.first.subgroup ?? 0);
      });
  }

  /// День для блока пар на главной: сегодня, если ещё не все пары прошли,
  /// иначе ближайший учебный день (в пределах недели). [blocks] пуст —
  /// пар на неделю вперёд нет. [doneToday] — сегодня пары были и закончились.
  ({DateTime day, List<LessonBlock> blocks, bool doneToday}) upcoming(DateTime now) {
    final today = blocksOn(now);
    final todayDate = dateOnly(now);
    if (today.any((b) => b.end.isAfter(now))) {
      return (day: todayDate, blocks: today, doneToday: false);
    }
    final doneToday = today.isNotEmpty;
    final nextBlock = next(now);
    if (nextBlock == null) return (day: todayDate, blocks: const [], doneToday: doneToday);
    final day = dateOnly(nextBlock.start);
    return (day: day, blocks: blocksOn(day), doneToday: doneToday);
  }

  /// Ближайшее занятие: идущее сейчас или следующее (в пределах недели).
  LessonBlock? next(DateTime now) {
    for (var i = 0; i < 8; i++) {
      final day = dateOnly(now).add(Duration(days: i));
      for (final b in blocksOn(day)) {
        if (b.end.isAfter(now)) return b;
      }
    }
    return null;
  }
}
