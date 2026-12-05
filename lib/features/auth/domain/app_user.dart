import 'package:flutter/foundation.dart';

/// Роль пользователя. На портале — поле `userType`: 1 — ППС, 2 — студент.
enum UserRole {
  student,
  teacher;

  static UserRole fromUserType(int? userType) =>
      userType == 1 ? UserRole.teacher : UserRole.student;
}

/// Пользователь портала (профиль из ответа user-auth).
///
/// Для студента важны [groupId], [departmentId], [course] (rate) и
/// [academicYearId] — они нужны почти во всех запросах к порталу;
/// для преподавателя — [employeeId] и [departmentId] (кафедра).
@immutable
class AppUser {
  const AppUser({
    required this.id,
    required this.login,
    required this.fullName,
    required this.role,
    this.groupId,
    this.groupName,
    this.departmentId,
    this.departmentName,
    this.facultyName,
    this.course,
    this.academicYearId,
    this.academicYearName,
    this.employeeId,
    this.position,
    this.recordBookNumber,
    this.email,
    this.phone,
    this.hasPhoto = false,
  });

  final String id;
  final String login;
  final String fullName;
  final UserRole role;
  final String? groupId;
  final String? groupName;
  final String? departmentId;
  final String? departmentName;
  final String? facultyName;
  final int? course;
  final String? academicYearId;
  final String? academicYearName;
  final String? employeeId;

  /// Должность преподавателя.
  final String? position;

  /// Номер зачётной книжки студента.
  final String? recordBookNumber;
  final String? email;
  final String? phone;
  final bool hasPhoto;

  bool get isTeacher => role == UserRole.teacher;

  /// Имя для приветствия: «Абдыкадыров Нурбек Талантович» → «Нурбек».
  String get firstName {
    final parts = fullName.split(RegExp(r'\s+'));
    return parts.length > 1 ? parts[1] : fullName;
  }

  /// Имя с отчеством: «Абдыкадыров Нурбек Талантович» → «Нурбек Талантович».
  /// Для обращения к преподавателю.
  String get nameWithPatronymic {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.length > 1 ? parts.skip(1).join(' ') : fullName;
  }
}

/// Капча портала: идентификатор и картинка (PNG).
@immutable
class Captcha {
  const Captcha({required this.id, required this.image});

  final String id;
  final Uint8List image;
}
