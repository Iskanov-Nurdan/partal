import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/network/mock_utils.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/json.dart';

part 'directory_data.freezed.dart';
part 'directory_data.g.dart';

/// Преподаватель группы (get-employee-list-by-group):
/// EmployeeFIO, SubjectName, ExamTypeName, Email.
@freezed
abstract class GroupTeacherDto with _$GroupTeacherDto {
  const factory GroupTeacherDto({
    required String employeeFio,
    required String subjectName,
    String? examTypeName,
    String? email,
    String? phone,
  }) = _GroupTeacherDto;

  factory GroupTeacherDto.fromJson(Map<String, dynamic> json) =>
      _$GroupTeacherDtoFromJson(json);
}

/// Одногруппник (get-student-list-by-group): StudentFIO.
@freezed
abstract class ClassmateDto with _$ClassmateDto {
  const factory ClassmateDto({
    required String studentId,
    required String studentFio,
    String? email,
    String? phone,
    String? photoUrl,
  }) = _ClassmateDto;

  factory ClassmateDto.fromJson(Map<String, dynamic> json) =>
      _$ClassmateDtoFromJson(json);
}

/// Преподаватель со всеми своими предметами у группы.
class TeacherCard {
  TeacherCard(this.fio, this.email, this.phone);

  final String fio;
  final String? email;
  final String? phone;
  final subjects = <({String name, String? examType})>[];
}

/// Один ли это человек: «Кадырова Назира Сагынбековна» и «Кадырова Н. С.»
/// (в расписании ФИО сокращено) — по фамилии и инициалам.
bool sameFio(String a, String b) {
  List<String> parts(String s) =>
      s.toLowerCase().split(RegExp(r'[\s.]+')).where((p) => p.isNotEmpty).toList();
  final x = parts(a), y = parts(b);
  if (x.isEmpty || y.isEmpty || x.first != y.first) return false;
  final n = x.length < y.length ? x.length : y.length;
  for (var i = 1; i < n; i++) {
    if (x[i][0] != y[i][0]) return false;
  }
  return true;
}

List<TeacherCard> groupTeachers(List<GroupTeacherDto> rows) {
  final byFio = <String, TeacherCard>{};
  for (final r in rows) {
    final card = byFio.putIfAbsent(
      r.employeeFio,
      () => TeacherCard(r.employeeFio, r.email, r.phone),
    );
    card.subjects.add((name: r.subjectName, examType: r.examTypeName));
  }
  return byFio.values.toList()..sort((a, b) => a.fio.compareTo(b.fio));
}

@RestApi()
abstract class DirectoryApi {
  factory DirectoryApi(Dio dio, {String? baseUrl}) = _DirectoryApi;

  @GET(ApiEndpoints.teachers)
  Future<List<GroupTeacherDto>> teachers();

  @GET(ApiEndpoints.groupmates)
  Future<List<ClassmateDto>> groupmates();
}

class MockDirectoryApi implements DirectoryApi {
  @override
  Future<List<GroupTeacherDto>> teachers() async {
    await mockDelay();
    return const [
      GroupTeacherDto(employeeFio: 'Кадырова Назира Сагынбековна', subjectName: 'Веб-программирование', examTypeName: 'Экзамен', email: 'n.kadyrova@oshtu.kg', phone: '+996 555 20 11 40'),
      GroupTeacherDto(employeeFio: 'Асанов Бакыт Кубанычбекович', subjectName: 'Мобильная разработка', examTypeName: 'Экзамен', email: 'b.asanov@oshtu.kg'),
      GroupTeacherDto(employeeFio: 'Мамытова Гулзат Асановна', subjectName: 'Программная инженерия', examTypeName: 'Экзамен', email: 'g.mamytova@oshtu.kg', phone: '+996 770 45 67 89'),
      GroupTeacherDto(employeeFio: 'Жээнбекова Айгуль Маратовна', subjectName: 'Машинное обучение', examTypeName: 'Экзамен', email: 'a.zheenbekova@oshtu.kg'),
      GroupTeacherDto(employeeFio: 'Токтосунов Эрлан Райымбекович', subjectName: 'Информационная безопасность', examTypeName: 'Зачёт', email: 'e.toktosunov@oshtu.kg', phone: '+996 700 31 22 15'),
      GroupTeacherDto(employeeFio: 'Осмонов Талант Жолдошбекович', subjectName: 'Технический английский', examTypeName: 'Зачёт'),
      GroupTeacherDto(employeeFio: 'Сулайманов Руслан Абдыкалыкович', subjectName: 'Философия', examTypeName: 'Зачёт', email: 'r.sulaimanov@oshtu.kg'),
    ];
  }

  @override
  Future<List<ClassmateDto>> groupmates() async {
    await mockDelay();
    const names = [
      'Абдыкадыров Нурбек Талантович',
      'Асанова Айпери Кубатовна',
      'Бекмуратов Эрлан Бакытович',
      'Жумабаева Гульнара Алмазбековна',
      'Исаков Азамат Сапарбекович',
      'Кадыров Бакыт Маратович',
      'Маматова Жылдыз Эрмековна',
      'Нурланов Тимур Русланович',
      'Осмонова Айгерим Нурлановна',
      'Рысбеков Мирлан Жыргалбекович',
      'Сыдыкова Динара Уланбековна',
      'Токтогулов Канат Омурбекович',
      'Усенова Асель Дастанбековна',
      'Чыныбаев Бекзат Кайратович',
    ];
    return [
      for (final (i, n) in names.indexed)
        ClassmateDto(
          studentId: 's$i',
          studentFio: n,
          email: i.isEven ? 'student${i + 1}@oshtu.kg' : null,
        ),
    ];
  }
}

final directoryApiProvider = Provider<DirectoryApi>(
  (ref) => AppConfig.useMock
      ? MockDirectoryApi()
      : DirectoryApi(ref.watch(dioProvider)),
);

final teachersProvider = FutureProvider<DataResult<List<TeacherCard>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .networkFirst(
        key: 'student.teachers',
        fetch: ref.watch(directoryApiProvider).teachers,
        toJson: (l) => [for (final t in l) t.toJson()],
        fromJson: (j) => asJsonList(j, GroupTeacherDto.fromJson),
        map: groupTeachers,
      ),
);

final groupmatesProvider = FutureProvider<DataResult<List<ClassmateDto>>>(
  (ref) => ref
      .watch(localCacheProvider)
      .cached(
        key: 'student.group',
        fetch: ref.watch(directoryApiProvider).groupmates,
        toJson: (l) => [for (final t in l) t.toJson()],
        fromJson: (j) => asJsonList(j, ClassmateDto.fromJson),
      ),
);
