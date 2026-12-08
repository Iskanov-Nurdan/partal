import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oshtu_portal/core/errors/app_failure.dart';
import 'package:oshtu_portal/core/storage/token_storage.dart';
import 'package:oshtu_portal/features/announcements/data/announcements_data.dart';
import 'package:oshtu_portal/features/auth/data/api/mock_auth_api.dart';
import 'package:oshtu_portal/features/auth/data/dto/auth_dto.dart';
import 'package:oshtu_portal/features/auth/domain/app_user.dart';
import 'package:oshtu_portal/features/contract/data/contract_data.dart';
import 'package:oshtu_portal/features/directory/data/directory_data.dart';
import 'package:oshtu_portal/features/grades/data/grades_data.dart';
import 'package:oshtu_portal/features/grades/domain/grades.dart';
import 'package:oshtu_portal/features/journal/data/journal_data.dart';
import 'package:oshtu_portal/features/schedule/data/schedule_data.dart';
import 'package:oshtu_portal/features/schedule/data/schedule_dto.dart';
import 'package:oshtu_portal/features/schedule/domain/schedule.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Расписание', () {
    LessonDto row(int day, int pair, String name, {int? sub, String? parity, String type = 'lab'}) =>
        LessonDto(
          id: '$day-$pair-$name-$sub',
          weekday: day,
          pairNumber: pair,
          start: MockScheduleApi.bells[pair]!.$1,
          end: MockScheduleApi.bells[pair]!.$2,
          discipline: name,
          type: type,
          room: '412',
          subgroup: sub,
          parity: parity,
        );

    final schedule = ScheduleDto(
      semesterStart: DateTime(2026, 9, 1),
      lessons: [
        row(1, 2, 'Моб', sub: 1),
        row(1, 2, 'Англ', sub: 2, type: 'practice'),
        row(1, 3, 'Моб', sub: 1),
        row(1, 4, 'Философия', parity: 'odd', type: 'lecture'),
      ],
    ).toDomain();

    test('сдвоенная пара склеивается, подгруппы идут отдельно', () {
      // 30.11.2026 — понедельник, 14-я неделя семестра → знаменатель
      final blocks = schedule.blocksOn(DateTime(2026, 11, 30));
      expect(blocks.length, 2, reason: 'философия только по числителю');
      final mob = blocks.firstWhere((b) => b.first.discipline == 'Моб');
      expect(mob.isDouble, isTrue);
      expect((mob.firstPair, mob.lastPair), (2, 3));
      expect(mob.end.hour, 12);
      expect(blocks.where((b) => b.first.subgroup == 2).single.isDouble, isFalse);
    });

    test('главная: сегодня, пока пары не закончились', () {
      final plan = schedule.upcoming(DateTime(2026, 11, 30, 9));
      expect(plan.day, DateTime(2026, 11, 30));
      expect(plan.blocks.length, 2);
      expect(plan.doneToday, isFalse);
    });

    test('главная: после пар — ближайший учебный день', () {
      final plan = schedule.upcoming(DateTime(2026, 11, 30, 13));
      expect(plan.day, DateTime(2026, 12, 7), reason: 'следующий понедельник');
      expect(plan.blocks.length, 3, reason: 'числитель — с философией');
      expect(plan.doneToday, isTrue);
    });

    test('главная: в день без пар — ближайший учебный день', () {
      final plan = schedule.upcoming(DateTime(2026, 12, 2, 10));
      expect(plan.day, DateTime(2026, 12, 7));
      expect(plan.doneToday, isFalse);
    });

    test('числитель и знаменатель считаются от начала семестра', () {
      expect(schedule.parityOf(DateTime(2026, 9, 2)), WeekParity.odd);
      expect(schedule.parityOf(DateTime(2026, 9, 9)), WeekParity.even);
      expect(schedule.blocksOn(DateTime(2026, 11, 23)).length, 3, reason: 'числитель');
    });

    test('ближайшая пара: текущая, затем следующая', () {
      final now = DateTime(2026, 11, 30, 10, 0);
      final next = schedule.next(now)!;
      expect(next.isNow(now), isTrue);
      final later = schedule.next(DateTime(2026, 11, 30, 13, 0))!;
      expect(later.date, DateTime(2026, 12, 7), reason: 'пар больше нет до следующего понедельника');
    });

    test('мок студента и преподавателя', () async {
      final s = (await MockScheduleApi(forTeacher: false).getSchedule()).toDomain();
      final t = (await MockScheduleApi(forTeacher: true).getSchedule()).toDomain();
      expect(s.lessons.every((l) => l.teacher != null && l.group == null), isTrue);
      expect(t.lessons.every((l) => l.group != null && l.teacher == null), isTrue);
    });
  });

  group('Успеваемость', () {
    test('цвет итога — по оценке портала, без вычислений', () {
      expect(GradeOutcome.fromEstimation('Отлично'), GradeOutcome.passed);
      expect(GradeOutcome.fromEstimation('Зачтено'), GradeOutcome.passed);
      expect(GradeOutcome.fromEstimation('Удовлетворительно'), GradeOutcome.satisfactory);
      expect(GradeOutcome.fromEstimation('Неудовлетворительно'), GradeOutcome.failed);
      expect(GradeOutcome.fromEstimation('Не зачтено'), GradeOutcome.failed);
      expect(GradeOutcome.fromEstimation(null), GradeOutcome.pending);
    });

    test('зачётка и допуск из полей портала', () async {
      final api = MockGradesApi();
      final current = await api.elbook('5');
      expect(current.markMagList.where((m) => !m.nbDopusk).length, 1);
      expect(current.markMagList.every((m) => m.ball == null), isTrue);

      final dopusk = DopuskDto.fromJson(const {
        'dopusk': false,
        'academDopusk': true,
        'contractDopusk': false,
        'msg': 'Задолженность по контракту',
      });
      expect(dopusk.contractDopusk, isFalse);
      expect(dopusk.subjects, isEmpty);
    });

    test('средний балл — только по выставленным итогам', () {
      const book = Gradebook(
        items: [
          GradeEntry(subjectName: 'A', total: 90),
          GradeEntry(subjectName: 'B', total: 70),
          GradeEntry(subjectName: 'C'),
        ],
      );
      expect(book.averageTotal, 80);
      expect(const Gradebook(items: [GradeEntry(subjectName: 'C')]).averageTotal, isNull);
    });
  });

  group('Контракт и справочники', () {
    test('доля оплаты и остаток', () async {
      final c = await MockContractApi().contract();
      expect(c.paidRatio, closeTo(45000 / 68000, 1e-9));
      expect(c.isPaid, isFalse);
      expect(c.history.first.date.isAfter(c.history.last.date), isTrue);
    });

    test('предметы одного преподавателя собираются в одну карточку', () {
      final cards = groupTeachers(const [
        GroupTeacherDto(employeeFio: 'Б', subjectName: 'X'),
        GroupTeacherDto(employeeFio: 'А', subjectName: 'Y'),
        GroupTeacherDto(employeeFio: 'Б', subjectName: 'Z'),
      ]);
      expect(cards.map((c) => c.fio), ['А', 'Б']);
      expect(cards.last.subjects.length, 2);
    });

    test('объявления постранично', () async {
      final api = MockAdsApi();
      final p1 = await api.page(1, 10);
      final p3 = await api.page(3, 10);
      expect(p1.items.length, 10);
      expect(p1.hasMore, isTrue);
      expect(p3.hasMore, isFalse);
      expect(p1.items.first.isImportant, isTrue);
    });
  });

  group('Вход', () {
    test('userType: 1 — преподаватель, 2 — студент', () {
      expect(UserRole.fromUserType(1), UserRole.teacher);
      expect(UserRole.fromUserType(2), UserRole.student);
    });

    test('капча одноразовая и проверяется', () async {
      FlutterSecureStorage.setMockInitialValues({});
      final api = MockAuthApi(TokenStorage(const FlutterSecureStorage()));
      final c = await api.captcha();
      expect(c.image, isNotEmpty);

      Future<Object?> attempt(String id, String code) async {
        try {
          await api.login(
            LoginRequestDto(login: 'student', password: 'student', captchaId: id, captchaCode: code),
          );
          return null;
        } on DioException catch (e) {
          return AppFailure.from(e);
        }
      }

      expect(await attempt(c.captchaId, 'xxxxx'), isA<InvalidCaptchaFailure>());
      // После ошибки та же капча уже не принимается
      expect(await attempt(c.captchaId, MockAuthApi.lastCode!), isA<InvalidCaptchaFailure>());

      final c2 = await api.captcha();
      expect(await attempt(c2.captchaId, MockAuthApi.lastCode!), isNull);
    });
  });

  group('Журнал', () {
    const student = JournalStudentDto(
      id: 's1',
      fio: 'Асанова Айпери',
      marks: {'l1': '5', 'l2': 'нб', 'l3': 'НБ ', 'l4': 'нб'},
      workedOff: {'l3': '4', 'l4': ''},
    );

    test('оценка, пропуск и отметки нет', () {
      expect(student.markOn('l1').kind, JournalMarkKind.grade);
      expect(student.markOn('l1').value, '5');
      expect(student.markOn('l2').isAbsent, isTrue);
      expect(student.markOn('l9').kind, JournalMarkKind.none);
    });

    test('отработанная НБ — с оценкой и без, регистр не важен', () {
      final withMark = student.markOn('l3');
      expect(withMark.isWorkedOff, isTrue);
      expect(withMark.isAbsent, isFalse, reason: 'отработанная НБ не пропуск');
      expect(withMark.value, '4');
      final noMark = student.markOn('l4');
      expect(noMark.isWorkedOff, isTrue);
      expect(noMark.value, isNull);
    });

    test('поле workedOff необязательно — старый ответ прокси читается', () {
      final dto = JournalStudentDto.fromJson({
        'id': 's1',
        'fio': 'Асанова Айпери',
        'marks': {'l1': 'нб'},
      });
      expect(dto.markOn('l1').isAbsent, isTrue);
    });
  });

  test('sameFio: полное ФИО совпадает с сокращённым из расписания', () {
    expect(sameFio('Кадырова Назира Сагынбековна', 'Кадырова Н. С.'), isTrue);
    expect(sameFio('Кадырова Назира Сагынбековна', 'Кадырова Н.С.'), isTrue);
    expect(sameFio('Кадырова Назира Сагынбековна', 'Кадырова А. С.'), isFalse);
    expect(sameFio('Асанов Бакыт', 'Асанова Б. К.'), isFalse);
  });
}
