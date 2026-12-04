import 'package:flutter/foundation.dart';

/// Семестр (get-semester-by-rates / get-employee-semester-by-rate-list).
@immutable
class Semester {
  const Semester({required this.id, required this.name, this.isCurrent = false});

  final String id;
  final String name;
  final bool isCurrent;

  @override
  bool operator ==(Object other) => other is Semester && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// Итог по предмету — по тексту оценки, которую прислал портал
/// (EstimationName). Сами оценки приложение не вычисляет.
enum GradeOutcome {
  /// Отлично / хорошо / зачтено.
  passed,

  /// Удовлетворительно.
  satisfactory,

  /// Неудовлетворительно / не зачтено / неявка.
  failed,

  /// Итога ещё нет.
  pending;

  static GradeOutcome fromEstimation(String? name) {
    final s = name?.toLowerCase().trim() ?? '';
    if (s.isEmpty) return pending;
    if (s.contains('неуд') ||
        s.contains('не зач') ||
        s.contains('незач') ||
        s.contains('не яв') ||
        s.contains('канааттандырарлык эмес')) {
      return failed;
    }
    if (s.contains('удовл') || s.contains('канааттандырарлык')) {
      return satisfactory;
    }
    return passed;
  }
}

/// Строка электронной зачётки (MarkMagList).
@immutable
class GradeEntry {
  const GradeEntry({
    required this.subjectName,
    this.examTypeName,
    this.mark1,
    this.mark2,
    this.exam,
    this.total,
    this.estimationName,
    this.admitted = true,
  });

  final String subjectName;

  /// Форма контроля: экзамен / зачёт.
  final String? examTypeName;

  /// Mark1, Mark2 — баллы за модули.
  final double? mark1;
  final double? mark2;

  /// RExam — балл за экзамен.
  final double? exam;

  /// Ball — итоговый балл.
  final double? total;

  /// EstimationName — оценка словами.
  final String? estimationName;

  /// NBDopusk — допуск по пропускам (НБ).
  final bool admitted;

  GradeOutcome get outcome => GradeOutcome.fromEstimation(estimationName);
}

/// Зачётка за семестр.
@immutable
class Gradebook {
  const Gradebook({required this.items});

  final List<GradeEntry> items;

  /// Предметы с выставленным итогом.
  Iterable<GradeEntry> get finished => items.where((e) => e.total != null);

  /// Средний итоговый балл по предметам, где итог уже выставлен
  /// (только среднее арифметическое баллов портала; null — итогов нет).
  double? get averageTotal {
    final list = finished.toList();
    if (list.isEmpty) return null;
    return list.fold<double>(0, (s, e) => s + e.total!) / list.length;
  }

  int get notAdmittedCount => items.where((e) => !e.admitted).length;
}

/// Допуск к сессии (get-student-dopusk-status).
@immutable
class Admission {
  const Admission({
    required this.admitted,
    required this.academic,
    required this.contract,
    this.message,
    this.debtSubjects = const [],
  });

  /// Dopusk — общий допуск.
  final bool admitted;

  /// AcademDopusk — академический (пропуски, модули).
  final bool academic;

  /// ContractDopusk — по оплате контракта.
  final bool contract;

  /// Пояснение портала (Msg), как есть.
  final String? message;

  /// Предметы, по которым нет допуска (если портал их прислал).
  final List<String> debtSubjects;
}
