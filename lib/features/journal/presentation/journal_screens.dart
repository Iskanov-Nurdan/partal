import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/design_system.dart';
import '../../grades/domain/grades.dart';
import '../../grades/presentation/grade_widgets.dart';
import '../../schedule/domain/schedule.dart';
import '../../schedule/presentation/lesson_widgets.dart';
import '../data/journal_data.dart';

/// Электронный журнал преподавателя: семестр → предмет → группа.
/// Только просмотр — выставление оценок появится на этапе 3.
class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final semestersAsync = ref.watch(teacherSemestersProvider);
    final semesters = semestersAsync.value?.data ?? const <Semester>[];
    final selected =
        ref.watch(selectedTeacherSemesterProvider) ??
        semesters.where((s) => s.isCurrent).firstOrNull ??
        semesters.firstOrNull;

    List<Widget> body;
    if (selected != null) {
      final async = ref.watch(journalSubjectsProvider(selected.id));
      body = asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(journalSubjectsProvider(selected.id)),
        skeleton: const ListSkeleton(itemHeight: 160, count: 3),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.notebookTabs, title: l10n.noSubjects),
        builder: (subjects) => [
          for (final s in subjects)
            AppCard(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const IconTile(icon: LucideIcons.bookOpen, size: 36),
                      const SizedBox(width: 12),
                      Expanded(child: Text(s.subjectName, style: theme.textTheme.titleMedium)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (final (i, g) in s.groups.indexed) ...[
                    if (i > 0) const AppDivider(),
                    InkWell(
                      onTap: () => context.push(
                        Routes.journalGroup(
                          semesterId: selected.id,
                          subjectId: s.subjectId,
                          groupId: g.groupId,
                          groupName: g.groupName,
                          subjectName: s.subjectName,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          children: [
                            Icon(LucideIcons.usersRound, size: 18, color: p.textSecondary),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(g.groupName, style: theme.textTheme.bodyLarge),
                            ),
                            if (g.studentsCount != null)
                              Text(
                                l10n.studentsCount(g.studentsCount!),
                                style: theme.textTheme.bodySmall,
                              ),
                            const SizedBox(width: 6),
                            Icon(LucideIcons.chevronRight, size: 18, color: p.textSecondary),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      );
    } else if (semestersAsync.hasError) {
      body = [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            error: semestersAsync.error!,
            onRetry: () => ref.invalidate(teacherSemestersProvider),
          ),
        ),
      ];
    } else {
      body = const [SliverToBoxAdapter(child: ListSkeleton(itemHeight: 160, count: 3))];
    }

    return AppPage(
      title: l10n.journalTitle,
      onRefresh: () async {
        ref.invalidate(teacherSemestersProvider);
        if (selected != null) ref.invalidate(journalSubjectsProvider(selected.id));
        await ref.read(teacherSemestersProvider.future);
      },
      pinned: semesters.isEmpty
          ? null
          : ChoiceStrip<Semester>(
              items: semesters,
              selected: selected,
              label: (s) => s.name,
              onSelected: ref.read(selectedTeacherSemesterProvider.notifier).select,
            ),
      slivers: body,
    );
  }
}

enum _GroupTab { journal, vedomost }

/// Группа по предмету: занятия по датам с отметками и ведомость.
class JournalGroupScreen extends ConsumerStatefulWidget {
  const JournalGroupScreen({
    super.key,
    required this.journalKey,
    required this.groupName,
    required this.subjectName,
  });

  final JournalKey journalKey;
  final String groupName;
  final String subjectName;

  @override
  ConsumerState<JournalGroupScreen> createState() => _JournalGroupScreenState();
}

class _JournalGroupScreenState extends ConsumerState<JournalGroupScreen> {
  _GroupTab _tab = _GroupTab.journal;
  String? _lessonId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final k = widget.journalKey;

    final slivers = switch (_tab) {
      _GroupTab.journal => _journalSlivers(context),
      _GroupTab.vedomost => asyncSlivers(
        context,
        ref.watch(vedomostProvider(k)),
        onRetry: () => ref.invalidate(vedomostProvider(k)),
        skeleton: const ListSkeleton(itemHeight: 150, count: 3),
        isEmpty: (v) => v.rows.isEmpty,
        empty: EmptyView(icon: LucideIcons.sheet, title: l10n.noStudents),
        builder: (v) => [
          _ViewOnlyNote(text: l10n.vedomostViewOnly),
          for (final r in v.rows) GradeCard(entry: r.toEntry()),
        ],
      ),
    };

    return AppPage(
      title: widget.groupName,
      onRefresh: () => switch (_tab) {
        _GroupTab.journal => ref.refresh(journalProvider(k).future),
        _GroupTab.vedomost => ref.refresh(vedomostProvider(k).future),
      },
      pinnedHeight: 96,
      pinned: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.subjectName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppPalette.of(context).textSecondary,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<_GroupTab>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: _GroupTab.journal, label: Text(l10n.journalTab)),
                  ButtonSegment(value: _GroupTab.vedomost, label: Text(l10n.vedomostTab)),
                ],
                selected: {_tab},
                onSelectionChanged: (s) => setState(() => _tab = s.first),
              ),
            ),
          ],
        ),
      ),
      slivers: slivers,
    );
  }

  List<Widget> _journalSlivers(BuildContext context) {
    final l10n = context.l10n;
    final k = widget.journalKey;
    return asyncSlivers(
      context,
      ref.watch(journalProvider(k)),
      onRetry: () => ref.invalidate(journalProvider(k)),
      skeleton: const ListSkeleton(header: 110, itemHeight: 56, count: 6),
      isEmpty: (j) => j.lessons.isEmpty,
      empty: EmptyView(icon: LucideIcons.calendarX, title: l10n.noJournalLessons),
      gap: 0,
      builder: (j) {
        // По умолчанию — последнее прошедшее занятие
        final now = DateTime.now();
        final past = j.lessons.where((l) => !l.date.isAfter(now));
        final lesson =
            j.lessons.where((l) => l.id == _lessonId).firstOrNull ??
            (past.isNotEmpty ? past.last : j.lessons.first);
        final locale = Localizations.localeOf(context).toLanguageTag();
        final marks = [for (final s in j.students) s.markOn(lesson.id)];
        // Отработанная НБ пропуском не считается, но показывается отдельно
        final absent = marks.where((m) => m.isAbsent).length;
        final workedOff = marks.where((m) => m.isWorkedOff).length;

        return [
          _ViewOnlyNote(text: l10n.journalViewOnly),
          const SizedBox(height: 12),
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: j.lessons.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                // Свежие занятия — первыми
                final l = j.lessons[j.lessons.length - 1 - i];
                final active = l.id == lesson.id;
                return ChoiceChip(
                  selected: active,
                  onSelected: (_) => setState(() => _lessonId = l.id),
                  label: Text(DateFormat.MMMd(locale).format(l.date)),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          AppCard(
            color: AppPalette.of(context).backgroundSecondary,
            borderColor: Colors.transparent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (lesson.lessonType != null) ...[
                      StatusBadge(
                        label: lessonTypeLabel(l10n, LessonType.parse(lesson.lessonType)),
                        tone: lessonTone(LessonType.parse(lesson.lessonType)),
                        dense: true,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      DateFormat.yMMMMEEEEd(locale).format(lesson.date),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                if (lesson.topic != null) ...[
                  const SizedBox(height: 8),
                  Text(lesson.topic!, style: Theme.of(context).textTheme.titleSmall),
                ],
                const SizedBox(height: 10),
                Text(
                  [
                    l10n.journalAttendance(j.students.length - absent, j.students.length),
                    if (workedOff > 0) l10n.journalWorkedOff(workedOff),
                  ].join(', '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          for (final (i, s) in j.students.indexed) ...[
            if (i > 0) const AppDivider(indent: 36),
            _StudentMarkRow(index: i + 1, fio: s.fio, mark: marks[i]),
          ],
        ];
      },
    );
  }
}

/// Строка студента: номер, ФИО и отметка только для просмотра.
class _StudentMarkRow extends StatelessWidget {
  const _StudentMarkRow({required this.index, required this.fio, required this.mark});

  final int index;
  final String fio;
  final JournalMark mark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text('$index', style: theme.textTheme.bodySmall),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(fio, style: theme.textTheme.bodyLarge)),
          _MarkChip(mark: mark),
        ],
      ),
    );
  }
}

/// Отметка: оценка, красная «нб» или зелёная отработанная «нб → 4».
class _MarkChip extends StatelessWidget {
  const _MarkChip({required this.mark});

  final JournalMark mark;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final tone = switch (mark.kind) {
      JournalMarkKind.none => StatusTone.neutral,
      JournalMarkKind.absent => StatusTone.alert,
      JournalMarkKind.workedOff => StatusTone.accent,
      JournalMarkKind.grade => switch (mark.value) {
        '5' || '4' || '+' => StatusTone.accent,
        '3' => StatusTone.neutral,
        '2' => StatusTone.alert,
        _ => StatusTone.neutral,
      },
    };
    final fg = tone.foreground(p);
    final style = theme.textTheme.titleSmall?.copyWith(color: fg);

    final Widget content;
    final String? semantics;
    if (mark.isWorkedOff) {
      semantics = mark.value == null ? l10n.markWorkedOff : l10n.markWorkedOffWith(mark.value!);
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'нб',
            style: style?.copyWith(
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.lineThrough,
              decorationColor: fg,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            mark.value == null ? LucideIcons.check : LucideIcons.arrowRight,
            size: 14,
            color: fg,
          ),
          if (mark.value != null) ...[
            const SizedBox(width: 4),
            Text(mark.value!, style: style),
          ],
        ],
      );
    } else {
      semantics = mark.isAbsent ? l10n.markAbsent : null;
      content = Text(mark.value ?? (mark.isAbsent ? 'нб' : '—'), style: style);
    }

    return Semantics(
      label: semantics,
      excludeSemantics: semantics != null,
      child: Container(
        constraints: const BoxConstraints(minWidth: 40),
        height: 32,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: tone.background(p),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: content,
      ),
    );
  }
}

class _ViewOnlyNote extends StatelessWidget {
  const _ViewOnlyNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Row(
      children: [
        Icon(LucideIcons.eye, size: 16, color: p.textSecondary),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall)),
      ],
    );
  }
}

/// Отработки пропусков (НБ).
class OtrabotkiScreen extends ConsumerWidget {
  const OtrabotkiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final async = ref.watch(otrabotkiProvider);
    return AppPage(
      title: l10n.otrabotkiTitle,
      onRefresh: () => ref.refresh(otrabotkiProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(otrabotkiProvider),
        skeleton: const ListSkeleton(itemHeight: 120, count: 3),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.userCheck, title: l10n.noOtrabotki),
        builder: (list) => [
          for (final o in list)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      StatusBadge(
                        label: o.status == 'done' ? l10n.otrabotkaDone : l10n.otrabotkaPending,
                        tone: o.status == 'done' ? StatusTone.accent : StatusTone.neutral,
                        dense: true,
                      ),
                      const Spacer(),
                      if (o.mark != null)
                        Text(o.mark!, style: numberStyle(context, size: 18)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(o.studentFio, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text('${o.groupName} · ${o.subjectName}', style: theme.textTheme.bodySmall),
                  const SizedBox(height: 10),
                  Text(
                    [
                      l10n.missedOn(DateFormat.yMMMd(locale).format(o.missedDate)),
                      if (o.lessonType != null)
                        lessonTypeLabel(l10n, LessonType.parse(o.lessonType)),
                      if (o.doneDate != null)
                        l10n.doneOn(DateFormat.yMMMd(locale).format(o.doneDate!)),
                    ].join(' · '),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
