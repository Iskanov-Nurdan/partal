/// Приведение «сырого» JSON из Hive-кэша к типизированному виду.
Map<String, dynamic> asJsonMap(Object? json) =>
    Map<String, dynamic>.from(json! as Map);

List<T> asJsonList<T>(
  Object? json,
  T Function(Map<String, dynamic>) fromJson,
) => [for (final e in json! as List) fromJson(asJsonMap(e))];

/// Дата для query-параметров API: `2026-11-28`.
String apiDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// Полночь того же дня.
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Понедельник недели, в которую входит [d].
DateTime mondayOf(DateTime d) =>
    dateOnly(d).subtract(Duration(days: d.weekday - DateTime.monday));

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
