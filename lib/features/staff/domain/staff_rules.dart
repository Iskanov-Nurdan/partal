import '../data/staff_data.dart';

/// Ошибки проверки — те же, что выдаёт веб-портал перед сохранением.
sealed class StaffEditError {
  const StaffEditError();
}

/// «Кол-во должно быть в диапазоне от 1 до N».
final class NumberRangeError extends StaffEditError {
  const NumberRangeError(this.max);
  final int max;
}

/// «Выберите вариант из списка».
final class VariantRequiredError extends StaffEditError {
  const VariantRequiredError();
}

/// «Добавление документа или ссылки обязательно».
final class ProofRequiredError extends StaffEditError {
  const ProofRequiredError();
}

/// Обязательное поле не заполнено (тест, тема, вопрос, ссылка).
final class FieldRequiredError extends StaffEditError {
  const FieldRequiredError(this.field);
  final String field;
}

/// Можно ли менять анкету: не утверждена и есть право (Approved / PermissionAllowed).
bool canEditCriteria(StaffCriteriaDto d) => !d.approved && d.permissionAllowed;

/// Проверка пункта анкеты по правилам портала (editButtonOkClicked):
/// * отмечен и ItemType = 1 → N от 1 до MaxItemNumber;
/// * отмечен и ItemType = 2 → нужен вариант; если у варианта ItemType = 1 —
///   N от 1 до его MaxItemNumber;
/// * FileUploadable и MustUploadFile → нужен документ или ссылка.
StaffEditError? validateCriteriaItem({
  required CriteriaItemDto item,
  required bool checked,
  required int number,
  required ItemVariantDto? variant,
  required int proofsCount,
}) {
  if (!checked) return null;
  if (item.itemType == 1) {
    final max = item.maxItemNumber ?? 0;
    if (number < 1 || number > max) return NumberRangeError(max);
  } else if (item.itemType == 2) {
    if (variant == null) return const VariantRequiredError();
    if (variant.itemType == 1) {
      final max = variant.maxItemNumber ?? 0;
      if (number < 1 || number > max) return NumberRangeError(max);
    }
  }
  if (item.fileUploadable && item.mustUploadFile && proofsCount == 0) {
    return const ProofRequiredError();
  }
  return null;
}

/// Нужно ли вводить N для текущего выбора.
bool needsNumber(CriteriaItemDto item, ItemVariantDto? variant) =>
    item.itemType == 1 || (item.itemType == 2 && variant?.itemType == 1);

/// Проверка вопроса (editButtonQuestionOkClicked): текст, ответы 1 и 2,
/// правильный ответ среди заполненных.
StaffEditError? validateQuestion(String question, List<String> answers, int right) {
  if (question.trim().isEmpty) return const FieldRequiredError('question');
  if (answers.isEmpty || answers[0].trim().isEmpty) return const FieldRequiredError('answer1');
  if (answers.length < 2 || answers[1].trim().isEmpty) return const FieldRequiredError('answer2');
  if (right < 1 || right > answers.length || answers[right - 1].trim().isEmpty) {
    return const FieldRequiredError('right');
  }
  return null;
}
