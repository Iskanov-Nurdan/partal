import 'package:flutter_test/flutter_test.dart';
import 'package:oshtu_portal/core/errors/app_failure.dart';
import 'package:oshtu_portal/features/staff/data/staff_data.dart';
import 'package:oshtu_portal/features/staff/domain/staff_rules.dart';

void main() {
  group('Правила пункта анкеты (как на портале)', () {
    const counted = CriteriaItemDto(id: 'a', itemName: 'N', itemType: 1, maxItemNumber: 10);
    const withVariants = CriteriaItemDto(id: 'b', itemName: 'V', itemType: 2);
    const mustProof = CriteriaItemDto(id: 'c', itemName: 'P', fileUploadable: true, mustUploadFile: true);
    const varCount = ItemVariantDto(id: 'v', itemVariantName: 'x', itemType: 1, maxItemNumber: 5);

    StaffEditError? check(CriteriaItemDto it, {bool checked = true, int n = 0, ItemVariantDto? v, int proofs = 0}) =>
        validateCriteriaItem(item: it, checked: checked, number: n, variant: v, proofsCount: proofs);

    test('количество от 1 до MaxItemNumber', () {
      expect(check(counted, n: 0), isA<NumberRangeError>());
      expect(check(counted, n: 11), isA<NumberRangeError>());
      expect(check(counted, n: 10), isNull);
    });

    test('вариант обязателен, у количественного варианта — свой максимум', () {
      expect(check(withVariants), isA<VariantRequiredError>());
      expect(check(withVariants, v: varCount, n: 6), isA<NumberRangeError>());
      expect(check(withVariants, v: varCount, n: 5), isNull);
    });

    test('документ или ссылка обязательны, если так задано', () {
      expect(check(mustProof), isA<ProofRequiredError>());
      expect(check(mustProof, proofs: 1), isNull);
    });

    test('снятая отметка не проверяется', () {
      expect(check(counted, checked: false), isNull);
    });

    test('вопрос: текст, ответы 1 и 2, правильный среди заполненных', () {
      expect(validateQuestion('', ['a', 'b'], 1), isA<FieldRequiredError>());
      expect(validateQuestion('Q', ['a', ''], 1), isA<FieldRequiredError>());
      expect(validateQuestion('Q', ['a', 'b', ''], 3), isA<FieldRequiredError>());
      expect(validateQuestion('Q', ['a', 'b'], 0), isA<FieldRequiredError>());
      expect(validateQuestion('Q', ['a', 'b', ''], 2), isNull);
    });
  });

  group('Сохранение (демо-API)', () {
    test('отметка пункта меняет анкету и итоговый балл', () async {
      final api = MockStaffApi();
      final before = await api.attestation('2026');
      await api.saveCriteriaItem('attestation', 'a5', '2026',
          const SaveItemDto(checked: true, itemNumber: 0, itemVariantId: '0'));
      final after = await api.attestation('2026');
      final item = after.categories.expand((c) => c.items).firstWhere((i) => i.id == 'a5');
      expect(item.checked, isTrue);
      expect(after.totalBall, before.totalBall! + 3);
    });

    test('утверждённую анкету изменить нельзя — ошибка портала как есть', () async {
      final api = MockStaffApi();
      Object? error;
      try {
        await api.saveCriteriaItem('science', 's4', '2026',
            const SaveItemDto(checked: true, itemNumber: 0, itemVariantId: '0'));
      } catch (e) {
        error = AppFailure.from(e);
      }
      expect(error, isA<ServerFailure>());
      expect((error! as ServerFailure).message, contains('утверждена'));
    });

    test('ссылки добавляются и удаляются', () async {
      final api = MockStaffApi();
      await api.addLink('attestation', 'a5', '2026', const SaveLinkDto(urlTitle: 'T', urlLink: 'https://x'));
      var r = await api.criteriaItem('attestation', 'a5', '2026');
      expect(r.links.single.urlTitle, 'T');
      await api.deleteLink('attestation', r.links.single.id, '2026');
      r = await api.criteriaItem('attestation', 'a5', '2026');
      expect(r.links, isEmpty);
    });

    test('тест, тема и вопрос: создание, изменение, удаление', () async {
      final api = MockStaffApi();
      await api.saveTest('0', const SaveTestDto(testName: 'Новый', note: '', createDateTime: '01.12.2026', inArchive: false));
      final created = (await api.myTests()).first;
      expect(created.testName, 'Новый');
      expect(created.createDateTime, DateTime(2026, 12, 1));

      await api.saveTheme(created.id, '0', const SaveThemeDto(themeName: 'Тема', inArchive: false));
      final theme = (await api.themes(created.id)).single;

      await api.saveQuestion(theme.id, '0', const SaveQuestionDto(question: '2+2?', answers: ['3', '4', '', '', '', ''], rightAnswerNumber: 2));
      var qs = await api.questions(theme.id);
      final q = qs.firstWhere((q) => q.question == '2+2?');
      expect(q.answers.length, 2);
      expect(q.rightAnswerNumber, 2);

      await api.deleteQuestion(theme.id, q.id);
      qs = await api.questions(theme.id);
      expect(qs.where((x) => x.id == q.id), isEmpty);

      await api.deleteTest(created.id);
      expect((await api.myTests()).where((t) => t.id == created.id), isEmpty);
    });
  });
}
