import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/utils/launch.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../../grades/presentation/grade_widgets.dart';
import '../data/staff_data.dart';
import '../domain/staff_rules.dart';

/// Текст ошибки проверки.
String staffErrorText(BuildContext context, StaffEditError e) {
  final l10n = context.l10n;
  return switch (e) {
    NumberRangeError(:final max) => l10n.numberRange(max),
    VariantRequiredError() => l10n.variantRequired,
    ProofRequiredError() => l10n.proofRequired,
    FieldRequiredError(:final field) => switch (field) {
      'answer1' => l10n.answerRequired(1),
      'answer2' => l10n.answerRequired(2),
      'right' => l10n.rightAnswerRequired,
      _ => l10n.fieldRequired,
    },
  };
}

void _snack(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

/// Подтверждение удаления (как confirm("Удалить запись?") на портале).
Future<bool> confirmDelete(BuildContext context) async {
  final l10n = context.l10n;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.deleteConfirm),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: AppPalette.of(ctx).error),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l10n.delete),
        ),
      ],
    ),
  );
  return ok ?? false;
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: p.errorSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Icon(LucideIcons.circleAlert, size: 20, color: p.error),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: p.text))),
        ],
      ),
    );
  }
}

// ============================ Пункт анкеты ============================

/// Редактирование пункта анкеты (аттестация / научная деятельность):
/// отметка, количество N, вариант, подтверждающие ссылки.
class CriteriaItemScreen extends ConsumerStatefulWidget {
  const CriteriaItemScreen({super.key, required this.kind, required this.itemId});

  final CriteriaKind kind;
  final String itemId;

  @override
  ConsumerState<CriteriaItemScreen> createState() => _CriteriaItemScreenState();
}

class _CriteriaItemScreenState extends ConsumerState<CriteriaItemScreen> {
  bool? _checked;
  String? _variantId;
  final _number = TextEditingController();
  bool _initialized = false;
  bool _saving = false;
  String? _error;

  ({CriteriaKind kind, String itemId}) get _key => (kind: widget.kind, itemId: widget.itemId);

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  void _init(CriteriaItemRecordDto r) {
    if (_initialized) return;
    _initialized = true;
    _checked = r.item.checked;
    _variantId = r.item.itemVariantId;
    _number.text = r.item.itemNumber?.toString() ?? '';
  }

  Future<void> _save(CriteriaItemRecordDto r) async {
    final l10n = context.l10n;
    final checked = _checked ?? false;
    final variant = r.variants.where((v) => v.id == _variantId).firstOrNull;
    final number = int.tryParse(_number.text.trim()) ?? 0;
    final err = validateCriteriaItem(
      item: r.item,
      checked: checked,
      number: number,
      variant: variant,
      proofsCount: r.links.length + r.files.length,
    );
    if (err != null) {
      HapticFeedback.mediumImpact();
      setState(() => _error = staffErrorText(context, err));
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      // Снятая отметка сбрасывает вариант и количество — как на портале
      await ref.read(staffEditorProvider).saveItem(
        widget.kind,
        widget.itemId,
        SaveItemDto(
          checked: checked,
          itemNumber: checked && needsNumber(r.item, variant) ? number : 0,
          itemVariantId: checked ? (variant?.id ?? '0') : '0',
        ),
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.saved)));
      navigator.pop();
    } catch (e) {
      if (mounted) setState(() => _error = failureText(context, e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _addLink() async {
    final l10n = context.l10n;
    final result = await showDialog<SaveLinkDto>(
      context: context,
      builder: (_) => const _LinkDialog(),
    );
    if (result == null || !mounted) return;
    try {
      await ref.read(staffEditorProvider).addLink(widget.kind, widget.itemId, result);
      if (mounted) _snack(context, l10n.linkAdded);
    } catch (e) {
      if (mounted) _snack(context, failureText(context, e));
    }
  }

  Future<void> _deleteLink(UrlLinkDto link) async {
    if (!await confirmDelete(context) || !mounted) return;
    try {
      await ref.read(staffEditorProvider).deleteLink(widget.kind, widget.itemId, link.id);
    } catch (e) {
      if (mounted) _snack(context, failureText(context, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final async = ref.watch(criteriaItemProvider(_key));
    final criteria = ref
        .watch(widget.kind == CriteriaKind.attestation ? attestationProvider : scienceProvider)
        .value
        ?.data;
    final editable = criteria == null || canEditCriteria(criteria);

    return AppPage(
      title: l10n.criteriaItem,
      slivers: switch (async) {
        AsyncData(:final value) => () {
          _init(value);
          final r = value;
          final it = r.item;
          final checked = _checked ?? false;
          final variant = r.variants.where((v) => v.id == _variantId).firstOrNull;
          return [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
              sliver: SliverList.list(
                children: [
                  Text(it.itemName, style: theme.textTheme.titleLarge),
                  if (it.note != null) ...[
                    const SizedBox(height: 4),
                    Text(it.note!, style: theme.textTheme.bodySmall),
                  ],
                  if (it.coef != null) ...[
                    const SizedBox(height: 4),
                    Text('${l10n.coef} ${formatScore(context, it.coef!)}', style: theme.textTheme.bodySmall),
                  ],
                  const SizedBox(height: 16),
                  if (!editable) ...[
                    _ErrorBox(l10n.criteriaLocked),
                    const SizedBox(height: 16),
                  ],
                  AppCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.itemDone, style: theme.textTheme.bodyLarge),
                      value: checked,
                      activeThumbColor: p.background,
                      activeTrackColor: p.accent,
                      onChanged: editable && !_saving
                          ? (v) => setState(() {
                              _checked = v;
                              _error = null;
                            })
                          : null,
                    ),
                  ),
                  if (checked && it.itemType == 2 && r.variants.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    SectionHeader(title: l10n.chooseVariant, padding: const EdgeInsets.only(bottom: 8)),
                    AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: RadioGroup<String>(
                        groupValue: _variantId,
                        onChanged: (v) {
                          if (!editable || _saving) return;
                          setState(() {
                            _variantId = v;
                            _error = null;
                          });
                        },
                        child: Column(
                          children: [
                            for (final v in r.variants)
                              RadioListTile<String>(
                                value: v.id,
                                enabled: editable && !_saving,
                                title: Text(v.itemVariantName),
                                subtitle: v.coef == null
                                    ? null
                                    : Text('${l10n.coef} ${formatScore(context, v.coef!)}'),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (checked && needsNumber(it, variant)) ...[
                    const SizedBox(height: 16),
                    TextField(
                      controller: _number,
                      enabled: editable && !_saving,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.enterNumber,
                        helperText: l10n.numberRange(
                          (it.itemType == 1 ? it.maxItemNumber : variant?.maxItemNumber) ?? 0,
                        ),
                      ),
                    ),
                  ],
                  if (it.fileUploadable) ...[
                    const SizedBox(height: 24),
                    SectionHeader(
                      title: l10n.proofs,
                      action: editable ? l10n.addLink : null,
                      onAction: editable ? _addLink : null,
                      padding: const EdgeInsets.only(bottom: 8),
                    ),
                    if (it.mustUploadFile)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(l10n.proofRequiredHint, style: theme.textTheme.bodySmall),
                      ),
                    if (r.links.isEmpty && r.files.isEmpty)
                      Text(l10n.noProofs, style: theme.textTheme.bodyMedium?.copyWith(color: p.textSecondary))
                    else
                      AppCard(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            for (final (i, f) in r.files.indexed) ...[
                              if (i > 0) const AppDivider(indent: 34),
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(LucideIcons.fileText, size: 20),
                                title: Text(f.fileTitle),
                                subtitle: f.fileAuthors == null ? null : Text(f.fileAuthors!),
                                onTap: f.url == null ? null : () => openExternal(context, Uri.parse(f.url!)),
                              ),
                            ],
                            for (final (i, l) in r.links.indexed) ...[
                              if (i > 0 || r.files.isNotEmpty) const AppDivider(indent: 34),
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(LucideIcons.link, size: 20),
                                title: Text(l.urlTitle),
                                subtitle: Text(l.urlLink, maxLines: 1, overflow: TextOverflow.ellipsis),
                                onTap: () => openExternal(context, Uri.parse(l.urlLink)),
                                trailing: editable
                                    ? IconButton(
                                        tooltip: l10n.delete,
                                        icon: Icon(LucideIcons.trash2, size: 20, color: p.error),
                                        onPressed: () => _deleteLink(l),
                                      )
                                    : null,
                              ),
                            ],
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text(l10n.filesOnPortalHint, style: theme.textTheme.bodySmall),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: 16),
                    _ErrorBox(_error!),
                  ],
                  if (editable) ...[
                    const SizedBox(height: 24),
                    AppButton(label: l10n.save, loading: _saving, onPressed: () => _save(r)),
                  ],
                ],
              ),
            ),
          ];
        }(),
        AsyncError(:final error) => [
          SliverFillRemaining(
            hasScrollBody: false,
            child: ErrorView(error: error, onRetry: () => ref.invalidate(criteriaItemProvider(_key))),
          ),
        ],
        _ => const [SliverToBoxAdapter(child: ListSkeleton(itemHeight: 80, count: 3))],
      },
    );
  }
}

class _LinkDialog extends StatefulWidget {
  const _LinkDialog();

  @override
  State<_LinkDialog> createState() => _LinkDialogState();
}

class _LinkDialogState extends State<_LinkDialog> {
  final _title = TextEditingController();
  final _url = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _url.dispose();
    super.dispose();
  }

  void _ok() {
    final l10n = context.l10n;
    // Порядок проверок — как на портале (saveUrlLinkClicked)
    if (_title.text.trim().isEmpty) return setState(() => _error = l10n.linkTitleRequired);
    if (_url.text.trim().isEmpty) return setState(() => _error = l10n.linkUrlRequired);
    Navigator.pop(context, SaveLinkDto(urlTitle: _title.text.trim(), urlLink: _url.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.addLink),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _title,
            autofocus: true,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(labelText: l10n.linkTitle),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _url,
            keyboardType: TextInputType.url,
            autocorrect: false,
            decoration: InputDecoration(labelText: l10n.linkUrl, hintText: 'https://', errorText: _error),
            onSubmitted: (_) => _ok(),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(64, 44)),
          onPressed: _ok,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

// ============================ Тест и тема ============================

/// Создание / изменение теста (save-test): название, примечание, дата, архив.
Future<void> editTest(BuildContext context, WidgetRef ref, {MyTestDto? test}) async {
  final saved = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (_) => _TestForm(test: test),
  );
  if (saved == true && context.mounted) _snack(context, context.l10n.saved);
}

class _TestForm extends ConsumerStatefulWidget {
  const _TestForm({this.test});

  final MyTestDto? test;

  @override
  ConsumerState<_TestForm> createState() => _TestFormState();
}

class _TestFormState extends ConsumerState<_TestForm> {
  late final _name = TextEditingController(text: widget.test?.testName ?? '');
  late final _note = TextEditingController(text: widget.test?.note ?? '');
  late DateTime _date = widget.test?.createDateTime ?? DateTime.now();
  late bool _archive = widget.test?.inArchive ?? false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    if (_name.text.trim().isEmpty) return setState(() => _error = l10n.testNameRequired);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(staffEditorProvider).saveTest(
        widget.test?.id,
        SaveTestDto(
          testName: _name.text.trim(),
          note: _note.text.trim(),
          createDateTime: DateFormat('dd.MM.yyyy').format(_date),
          inArchive: _archive,
        ),
      );
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _error = failureText(context, e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.page,
        0,
        AppSpacing.page,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(widget.test == null ? l10n.newTest : l10n.editTest, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextField(
                controller: _name,
                autofocus: widget.test == null,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l10n.testName),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _note,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l10n.note),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft),
                icon: const Icon(LucideIcons.calendar, size: 18),
                label: Text('${l10n.createdOn}: ${DateFormat.yMMMd(locale).format(_date)}'),
                onPressed: () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: _date,
                    firstDate: DateTime(2010),
                    lastDate: DateTime(2100),
                  );
                  if (d != null) setState(() => _date = d);
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.inArchive),
                value: _archive,
                onChanged: (v) => setState(() => _archive = v),
              ),
              if (_error != null) ...[const SizedBox(height: 8), _ErrorBox(_error!)],
              const SizedBox(height: 16),
              AppButton(label: l10n.save, loading: _saving, onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}

/// Создание / изменение темы (save-theme).
Future<void> editTheme(BuildContext context, WidgetRef ref, String testId, {TestThemeDto? theme}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => _ThemeDialog(testId: testId, theme: theme),
  );
  if (saved == true && context.mounted) _snack(context, context.l10n.saved);
}

class _ThemeDialog extends ConsumerStatefulWidget {
  const _ThemeDialog({required this.testId, this.theme});

  final String testId;
  final TestThemeDto? theme;

  @override
  ConsumerState<_ThemeDialog> createState() => _ThemeDialogState();
}

class _ThemeDialogState extends ConsumerState<_ThemeDialog> {
  late final _name = TextEditingController(text: widget.theme?.themeName ?? '');
  late bool _archive = widget.theme?.inArchive ?? false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    if (_name.text.trim().isEmpty) return setState(() => _error = l10n.themeNameRequired);
    setState(() => _saving = true);
    try {
      await ref.read(staffEditorProvider).saveTheme(
        widget.testId,
        widget.theme?.id,
        SaveThemeDto(themeName: _name.text.trim(), inArchive: _archive),
      );
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _error = failureText(context, e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.theme == null ? l10n.newTheme : l10n.editTheme),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.themeName, errorText: _error),
            onSubmitted: (_) => _save(),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.inArchive),
            value: _archive,
            onChanged: (v) => setState(() => _archive = v),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(64, 44)),
          onPressed: _saving ? null : _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

// ============================ Вопрос ============================

/// Создание / изменение вопроса (save-question): текст, до 6 ответов,
/// правильный ответ. Для существующего вопроса — удаление.
class QuestionEditScreen extends ConsumerStatefulWidget {
  const QuestionEditScreen({super.key, required this.themeId, this.question});

  final String themeId;
  final TestQuestionDto? question;

  @override
  ConsumerState<QuestionEditScreen> createState() => _QuestionEditScreenState();
}

class _QuestionEditScreenState extends ConsumerState<QuestionEditScreen> {
  static const _maxAnswers = 6;

  late final _question = TextEditingController(text: widget.question?.question ?? '');
  late final _answers = [
    for (var i = 0; i < _maxAnswers; i++)
      TextEditingController(
        text: switch (i) {
          0 => widget.question?.answer1,
          1 => widget.question?.answer2,
          2 => widget.question?.answer3,
          3 => widget.question?.answer4,
          4 => widget.question?.answer5,
          _ => widget.question?.answer6,
        } ?? '',
      ),
  ];
  late int _right = widget.question?.rightAnswerNumber ?? 0;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _question.dispose();
    for (final c in _answers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final answers = [for (final c in _answers) c.text.trim()];
    final err = validateQuestion(_question.text, answers, _right);
    if (err != null) {
      HapticFeedback.mediumImpact();
      return setState(() => _error = staffErrorText(context, err));
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await ref.read(staffEditorProvider).saveQuestion(
        widget.themeId,
        widget.question?.id,
        SaveQuestionDto(question: _question.text.trim(), answers: answers, rightAnswerNumber: _right),
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.saved)));
      navigator.pop();
    } catch (e) {
      if (mounted) setState(() => _error = failureText(context, e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    if (!await confirmDelete(context) || !mounted) return;
    final navigator = Navigator.of(context);
    try {
      await ref.read(staffEditorProvider).deleteQuestion(widget.themeId, widget.question!.id);
      navigator.pop();
    } catch (e) {
      if (mounted) setState(() => _error = failureText(context, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = AppPalette.of(context);
    return AppPage(
      title: widget.question == null ? l10n.newQuestion : l10n.editQuestion,
      actions: [
        if (widget.question != null)
          AppIconButton(icon: LucideIcons.trash2, tooltip: l10n.delete, onPressed: _saving ? null : _delete),
      ],
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
          sliver: SliverList.list(
            children: [
              TextField(
                controller: _question,
                minLines: 2,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l10n.questionText),
              ),
              const SizedBox(height: 16),
              Text(l10n.answersHint, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 8),
              RadioGroup<int>(
                groupValue: _right,
                onChanged: (v) => setState(() => _right = v ?? 0),
                child: Column(
                  children: [
                    for (var i = 0; i < _maxAnswers; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            Radio<int>(value: i + 1, activeColor: p.success),
                            const SizedBox(width: 4),
                            Expanded(
                              child: TextField(
                                controller: _answers[i],
                                textCapitalization: TextCapitalization.sentences,
                                decoration: InputDecoration(
                                  labelText: l10n.answerN(i + 1),
                                  isDense: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (_error != null) ...[const SizedBox(height: 8), _ErrorBox(_error!)],
              const SizedBox(height: 16),
              AppButton(label: l10n.save, loading: _saving, onPressed: _save),
            ],
          ),
        ),
      ],
    );
  }
}
