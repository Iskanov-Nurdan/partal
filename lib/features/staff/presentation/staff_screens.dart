import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/launch.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/ui.dart';
import '../../grades/presentation/grade_widgets.dart';
import '../data/staff_data.dart';
import '../domain/staff_rules.dart';
import 'staff_edit_screens.dart';

/// Вкладки экрана с анкетой и рейтингами.
typedef _Tab = ({String label, List<Widget> Function(BuildContext, WidgetRef) slivers, FutureProvider<Object?> provider});

/// Общий каркас: заголовок, переключатель вкладок, содержимое вкладки.
class _TabbedPage extends ConsumerStatefulWidget {
  const _TabbedPage({required this.title, required this.tabs});

  final String title;
  final List<_Tab> tabs;

  @override
  ConsumerState<_TabbedPage> createState() => _TabbedPageState();
}

class _TabbedPageState extends ConsumerState<_TabbedPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final tab = widget.tabs[_tab];
    return AppPage(
      title: widget.title,
      onRefresh: () async => ref.invalidate(tab.provider),
      pinnedHeight: 64,
      pinned: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 4, AppSpacing.page, 12),
        child: SizedBox(
          width: double.infinity,
          child: SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              for (final (i, t) in widget.tabs.indexed)
                ButtonSegment(
                  value: i,
                  label: FittedBox(fit: BoxFit.scaleDown, child: Text(t.label, maxLines: 1)),
                ),
            ],
            selected: {_tab},
            onSelectionChanged: (s) => setState(() => _tab = s.first),
          ),
        ),
      ),
      slivers: tab.slivers(context, ref),
    );
  }
}

// ============================ Аттестация и научная деятельность ============================

/// Аттестация: моя анкета (критерии и итоговый балл) и рейтинг ППС.
class AttestationScreen extends StatelessWidget {
  const AttestationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabbedPage(
      title: l10n.portalAttestation,
      tabs: [
        (label: l10n.myQuestionnaire, provider: attestationProvider, slivers: (c, r) => _criteriaSlivers(c, r, attestationProvider, CriteriaKind.attestation)),
        (label: l10n.ratingPps, provider: attestationRatingProvider, slivers: (c, r) => _ratingSlivers(c, r, attestationRatingProvider)),
      ],
    );
  }
}

/// Научная деятельность: моя анкета, рейтинг ППС и рейтинг кафедр.
class ScienceScreen extends StatelessWidget {
  const ScienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabbedPage(
      title: l10n.portalScience,
      tabs: [
        (label: l10n.myQuestionnaire, provider: scienceProvider, slivers: (c, r) => _criteriaSlivers(c, r, scienceProvider, CriteriaKind.science)),
        (label: l10n.ratingPps, provider: scienceRatingProvider, slivers: (c, r) => _ratingSlivers(c, r, scienceRatingProvider)),
        (label: l10n.ratingKafedra, provider: scienceKafedraRatingProvider, slivers: (c, r) => _ratingSlivers(c, r, scienceKafedraRatingProvider)),
      ],
    );
  }
}

List<Widget> _criteriaSlivers(
  BuildContext context,
  WidgetRef ref,
  FutureProvider<DataResult<StaffCriteriaDto>> provider,
  CriteriaKind kind,
) {
  final l10n = context.l10n;
  return asyncSlivers(
    context,
    ref.watch(provider),
    onRetry: () => ref.invalidate(provider),
    skeleton: const ListSkeleton(header: 120, itemHeight: 160, count: 2),
    isEmpty: (d) => d.categories.isEmpty,
    empty: EmptyView(icon: LucideIcons.clipboardList, title: l10n.noCriteria),
    builder: (d) => [
      _CriteriaSummary(data: d),
      _EditHint(editable: canEditCriteria(d)),
      for (final c in d.categories)
        _CategoryCard(
          category: c,
          // Пункт открывается и для просмотра — там видны ссылки и документы
          onItem: (it) => context.push(Routes.criteriaItem(kind, it.id)),
        ),
    ],
  );
}

class _CriteriaSummary extends StatelessWidget {
  const _CriteriaSummary({required this.data});

  final StaffCriteriaDto data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final d = data;
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.totalBall, style: theme.textTheme.bodyMedium?.copyWith(color: p.textSecondary)),
              ),
              StatusBadge(
                label: d.approved ? l10n.approved : l10n.notApproved,
                tone: d.approved ? StatusTone.success : StatusTone.warning,
                icon: d.approved ? LucideIcons.check : LucideIcons.hourglass,
                dense: true,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            d.totalBall == null ? '—' : formatScore(context, d.totalBall!),
            style: numberStyle(context, size: 32),
          ),
          if (d.additionalBall != null && d.additionalBall != 0) ...[
            const SizedBox(height: 4),
            Text(l10n.additionalBall(formatScore(context, d.additionalBall!)), style: theme.textTheme.bodySmall),
          ],
          if (d.occupationCategoryName != null) ...[
            const SizedBox(height: 12),
            const AppDivider(),
            const SizedBox(height: 12),
            Text('${l10n.occupationCategory}: ${d.occupationCategoryName}', style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _EditHint extends StatelessWidget {
  const _EditHint({required this.editable});

  final bool editable;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = AppPalette.of(context);
    return Row(
      children: [
        Icon(editable ? LucideIcons.squarePen : LucideIcons.lock, size: 16, color: p.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            editable ? l10n.criteriaEditHint : l10n.criteriaLocked,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onItem});

  final CriteriaCategoryDto category;
  final ValueChanged<CriteriaItemDto> onItem;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category.categoryName, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          for (final (i, item) in category.items.indexed) ...[
            if (i > 0) const AppDivider(indent: 34),
            InkWell(onTap: () => onItem(item), child: _CriteriaRow(item: item)),
          ],
        ],
      ),
    );
  }
}

class _CriteriaRow extends StatelessWidget {
  const _CriteriaRow({required this.item});

  final CriteriaItemDto item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final it = item;
    final meta = [
      if ((it.itemNumber ?? 0) > 0) 'N = ${it.itemNumber}',
      if (it.coef != null) '${l10n.coef} ${formatScore(context, it.coef!)}',
      ?it.itemVariantName,
      ?it.note,
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            it.checked ? LucideIcons.circleCheck : LucideIcons.circle,
            size: 20,
            color: it.checked ? p.success : p.textSecondary,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(it.itemName, style: theme.textTheme.bodyMedium?.copyWith(color: p.text)),
                if (meta.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(meta, style: theme.textTheme.bodySmall),
                ],
              ],
            ),
          ),
          Icon(LucideIcons.chevronRight, size: 18, color: p.textSecondary),
        ],
      ),
    );
  }
}

List<Widget> _ratingSlivers(
  BuildContext context,
  WidgetRef ref,
  FutureProvider<DataResult<List<RatingRowDto>>> provider,
) {
  final l10n = context.l10n;
  final theme = Theme.of(context);
  return asyncSlivers(
    context,
    ref.watch(provider),
    onRetry: () => ref.invalidate(provider),
    skeleton: const ListSkeleton(itemHeight: 64, count: 6),
    isEmpty: (l) => l.isEmpty,
    empty: EmptyView(icon: LucideIcons.chartColumn, title: l10n.noRating),
    gap: 0,
    builder: (rows) {
      // Порядок — по баллу, как в рейтинге портала
      final sorted = [...rows]..sort((a, b) => (b.totalBall ?? 0).compareTo(a.totalBall ?? 0));
      return [
        for (final (i, r) in sorted.indexed) ...[
          if (i > 0) const AppDivider(indent: 44),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  child: Text('${i + 1}', style: theme.textTheme.titleSmall?.copyWith(color: AppPalette.of(context).textSecondary)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.employeeFio ?? r.departmentName ?? '—', style: theme.textTheme.bodyLarge),
                      if (r.employeeFio != null)
                        Text(
                          [r.occupationName, r.departmentName].nonNulls.join(' · '),
                          style: theme.textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  r.totalBall == null ? '—' : formatScore(context, r.totalBall!),
                  style: numberStyle(context, size: 18),
                ),
              ],
            ),
          ),
        ],
      ];
    },
  );
}

// ============================ Тесты ============================

/// Создание тестов: мои тесты (→ темы → вопросы) и сеансы тестирования.
class MyTestsScreen extends StatelessWidget {
  const MyTestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabbedPage(
      title: l10n.portalTests,
      tabs: [
        (label: l10n.myTestsTab, provider: myTestsProvider, slivers: _testsSlivers),
        (label: l10n.testSessionsTab, provider: testSessionsProvider, slivers: _sessionsSlivers),
      ],
    );
  }
}

List<Widget> _testsSlivers(BuildContext context, WidgetRef ref) {
  final l10n = context.l10n;
  final theme = Theme.of(context);
  final locale = Localizations.localeOf(context).toLanguageTag();
  return asyncSlivers(
    context,
    ref.watch(myTestsProvider),
    onRetry: () => ref.invalidate(myTestsProvider),
    skeleton: const ListSkeleton(itemHeight: 80, count: 4),
    isEmpty: (l) => l.isEmpty,
    empty: EmptyView(
      icon: LucideIcons.clipboardList,
      title: l10n.noTests,
      action: AppButton(label: l10n.newTest, icon: LucideIcons.plus, expand: false, onPressed: () => editTest(context, ref)),
    ),
    builder: (tests) => [
      AppButton.secondary(label: l10n.newTest, icon: LucideIcons.plus, onPressed: () => editTest(context, ref)),
      for (final t in tests)
        AppCard(
          onTap: () => context.push(Routes.testThemes(t.id, t.testName)),
          child: Row(
            children: [
              const IconTile(icon: LucideIcons.clipboardList),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.testName, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      [
                        t.note,
                        if (t.createDateTime != null) DateFormat.yMMMd(locale).format(t.createDateTime!),
                      ].nonNulls.join(' · '),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (t.inArchive) ...[
                const SizedBox(width: 8),
                StatusBadge(label: l10n.inArchive, dense: true),
              ],
              const SizedBox(width: 4),
              Icon(LucideIcons.chevronRight, size: 20, color: AppPalette.of(context).textSecondary),
            ],
          ),
        ),
    ],
  );
}

List<Widget> _sessionsSlivers(BuildContext context, WidgetRef ref) {
  final l10n = context.l10n;
  final theme = Theme.of(context);
  final locale = Localizations.localeOf(context).toLanguageTag();
  final fmt = DateFormat.MMMd(locale).add_Hm();
  return asyncSlivers(
    context,
    ref.watch(testSessionsProvider),
    onRetry: () => ref.invalidate(testSessionsProvider),
    skeleton: const ListSkeleton(itemHeight: 110, count: 3),
    isEmpty: (l) => l.isEmpty,
    empty: EmptyView(icon: LucideIcons.calendarClock, title: l10n.noTestSessions),
    builder: (sessions) => [
      for (final s in sessions)
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.testName, style: theme.textTheme.titleSmall),
              const SizedBox(height: 4),
              Text(
                [s.groupName, s.subjectName, s.semesterByRateName].nonNulls.join(' · '),
                style: theme.textTheme.bodySmall,
              ),
              if (s.startDateTime != null && s.endDateTime != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(LucideIcons.calendarClock, size: 15, color: AppPalette.of(context).textSecondary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${fmt.format(s.startDateTime!)} – ${fmt.format(s.endDateTime!)}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
    ],
  );
}

/// Темы теста.
class TestThemesScreen extends ConsumerWidget {
  const TestThemesScreen({super.key, required this.testId, required this.title});

  final String testId;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final test = ref.watch(myTestsProvider).value?.data.where((t) => t.id == testId).firstOrNull;
    return AppPage(
      title: test?.testName ?? title,
      actions: [
        if (test != null) ...[
          AppIconButton(icon: LucideIcons.squarePen, tooltip: l10n.editTest, onPressed: () => editTest(context, ref, test: test)),
          const SizedBox(width: 8),
          AppIconButton(
            icon: LucideIcons.trash2,
            tooltip: l10n.delete,
            onPressed: () async {
              if (!await confirmDelete(context) || !context.mounted) return;
              try {
                await ref.read(staffEditorProvider).deleteTest(testId);
                if (context.mounted) Navigator.of(context).pop();
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(failureText(context, e))));
                }
              }
            },
          ),
        ],
      ],
      onRefresh: () => ref.refresh(testThemesProvider(testId).future),
      slivers: asyncSlivers(
        context,
        ref.watch(testThemesProvider(testId)),
        onRetry: () => ref.invalidate(testThemesProvider(testId)),
        skeleton: const ListSkeleton(itemHeight: 64, count: 3),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(
          icon: LucideIcons.listChecks,
          title: l10n.noThemes,
          action: AppButton(label: l10n.newTheme, icon: LucideIcons.plus, expand: false, onPressed: () => editTheme(context, ref, testId)),
        ),
        builder: (themes) => [
          AppButton.secondary(label: l10n.newTheme, icon: LucideIcons.plus, onPressed: () => editTheme(context, ref, testId)),
          for (final t in themes)
            AppCard(
              padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
              onTap: () => context.push(Routes.themeQuestions(t.id, t.themeName)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.themeName, style: theme.textTheme.titleSmall),
                        if (t.questionsCount != null)
                          Text(l10n.questionsCount(t.questionsCount!), style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  if (t.inArchive) StatusBadge(label: l10n.inArchive, dense: true),
                  PopupMenuButton<String>(
                    icon: const Icon(LucideIcons.ellipsisVertical, size: 20),
                    onSelected: (v) async {
                      if (v == 'edit') return editTheme(context, ref, testId, theme: t);
                      if (!await confirmDelete(context) || !context.mounted) return;
                      try {
                        await ref.read(staffEditorProvider).deleteTheme(testId, t.id);
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(failureText(context, e))));
                        }
                      }
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
                      PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Вопросы темы с вариантами ответа; правильный отмечен.
class ThemeQuestionsScreen extends ConsumerWidget {
  const ThemeQuestionsScreen({super.key, required this.themeId, required this.title});

  final String themeId;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    return AppPage(
      title: title,
      onRefresh: () => ref.refresh(themeQuestionsProvider(themeId).future),
      slivers: asyncSlivers(
        context,
        ref.watch(themeQuestionsProvider(themeId)),
        onRetry: () => ref.invalidate(themeQuestionsProvider(themeId)),
        skeleton: const ListSkeleton(itemHeight: 180, count: 2),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(
          icon: LucideIcons.listChecks,
          title: l10n.noQuestions,
          action: AppButton(
            label: l10n.newQuestion,
            icon: LucideIcons.plus,
            expand: false,
            onPressed: () => context.push(Routes.questionEdit(themeId), extra: null),
          ),
        ),
        builder: (questions) => [
          AppButton.secondary(
            label: l10n.newQuestion,
            icon: LucideIcons.plus,
            onPressed: () => context.push(Routes.questionEdit(themeId)),
          ),
          for (final (i, q) in questions.indexed)
            AppCard(
              onTap: () => context.push(Routes.questionEdit(themeId), extra: q),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.questionNumber(i + 1), style: theme.textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(q.question, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 10),
                  for (final (n, a) in q.answers)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            n == q.rightAnswerNumber ? LucideIcons.circleCheck : LucideIcons.circle,
                            size: 18,
                            color: n == q.rightAnswerNumber ? p.success : p.textSecondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              a,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: p.text,
                                fontWeight: n == q.rightAnswerNumber ? FontWeight.w600 : null,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ============================ Отчёты ============================

/// Отчёты пользователя по категориям; отчёт открывается по FullReportLink,
/// как на портале.
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    return AppPage(
      title: l10n.portalReports,
      onRefresh: () => ref.refresh(reportsProvider.future),
      slivers: asyncSlivers(
        context,
        ref.watch(reportsProvider),
        onRetry: () => ref.invalidate(reportsProvider),
        skeleton: const ListSkeleton(itemHeight: 140, count: 2),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.chartColumn, title: l10n.noReports),
        gap: 20,
        builder: (cats) => [
          for (final c in cats)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(title: c.reportCategoryName, padding: const EdgeInsets.only(bottom: 10)),
                AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
                  child: Column(
                    children: [
                      for (final (i, r) in c.reports.indexed) ...[
                        if (i > 0) const AppDivider(indent: 34),
                        InkWell(
                          onTap: () {
                            final link = r.fullReportLink;
                            if (link == null || link.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.reportUnavailable)),
                              );
                              return;
                            }
                            openExternal(context, Uri.parse(link));
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            child: Row(
                              children: [
                                Icon(LucideIcons.fileText, size: 20, color: p.text),
                                const SizedBox(width: 14),
                                Expanded(child: Text(r.reportName, style: theme.textTheme.bodyLarge)),
                                if (r.isFavorite)
                                  Icon(LucideIcons.star, size: 18, color: p.warning),
                                const SizedBox(width: 6),
                                Icon(LucideIcons.externalLink, size: 18, color: p.textSecondary),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
