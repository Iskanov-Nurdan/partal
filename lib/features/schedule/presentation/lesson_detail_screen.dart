import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/json.dart';
import '../../../core/utils/launch.dart';
import '../../../core/widgets/design_system.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../../directory/data/directory_data.dart';
import '../../elearning/data/elearning_data.dart';
import '../../journal/data/journal_data.dart';
import '../data/schedule_data.dart';
import '../domain/schedule.dart';
import 'lesson_widgets.dart';

/// Подробно о занятии: статус, дата и время, аудитория, преподаватель
/// (с контактами) или группа, чётность недели, все занятия по предмету
/// и переходы — к материалам курса (студент) или в журнал группы
/// (преподаватель).
///
/// Занятие ищется в расписании по дате и id пары, поэтому экран
/// переживает перезапуск и открывается по ссылке.
class LessonDetailScreen extends ConsumerStatefulWidget {
  const LessonDetailScreen({
    super.key,
    required this.date,
    required this.lessonId,
  });

  final DateTime? date;
  final String lessonId;

  @override
  ConsumerState<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends ConsumerState<LessonDetailScreen> {
  Timer? _ticker;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Статус «идёт / осталось N мин» обновляется раз в минуту
    _ticker = Timer.periodic(
      const Duration(minutes: 1),
      (_) => setState(() => _now = DateTime.now()),
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  LessonBlock? _find(Schedule s) {
    final date = widget.date;
    if (date == null) return null;
    return s
        .blocksOn(date)
        .where((b) => b.lessons.any((l) => l.id == widget.lessonId))
        .firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final async = ref.watch(scheduleProvider);
    return AppPage(
      title: l10n.lessonTitle,
      onRefresh: () => ref.refresh(scheduleProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(scheduleProvider),
        skeleton: const ListSkeleton(itemHeight: 160, count: 3),
        isEmpty: (s) => _find(s) == null,
        empty: EmptyView(
          icon: LucideIcons.calendarX,
          title: l10n.lessonNotFound,
        ),
        builder: (s) {
          final block = _find(s)!;
          return [
            _Hero(block: block, now: _now),
            _Details(block: block),
            _Links(lesson: block.first),
            _AllOfSubject(schedule: s, block: block),
          ];
        },
      ),
    );
  }
}

/// Шапка: вид, подгруппа, чётность, предмет и статус по времени.
class _Hero extends StatelessWidget {
  const _Hero({required this.block, required this.now});

  final LessonBlock block;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final l = block.first;
    final live = block.isNow(now);
    final past = !block.end.isAfter(now);
    final status = past
        ? l10n.lessonEnded
        : nextLessonStatus(context, block, now);

    return AppCard(
      borderColor: live ? p.accent : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              StatusBadge(
                label: lessonTypeLabel(l10n, l.type),
                tone: lessonTone(l.type),
                dense: true,
              ),
              if (l.subgroup != null)
                StatusBadge(
                  label: l10n.subgroup(l.subgroup!),
                  icon: LucideIcons.usersRound,
                  dense: true,
                ),
              if (l.parity != null)
                StatusBadge(label: _parityLabel(l10n, l.parity), dense: true),
            ],
          ),
          const SizedBox(height: 12),
          Text(l.discipline, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(
                past ? LucideIcons.circleCheck : LucideIcons.clock,
                size: 16,
                color: live ? p.accent : p.textSecondary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  live
                      ? l10n.lessonNowLeft(
                          block.end.difference(now).inMinutes + 1,
                        )
                      : status,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: live ? p.accent : p.textSecondary,
                    fontWeight: live ? FontWeight.w600 : null,
                  ),
                ),
              ),
            ],
          ),
          if (live) ...[
            const SizedBox(height: 10),
            AppProgressBar(value: block.progress(now), height: 4),
          ],
        ],
      ),
    );
  }
}

/// Дата, время, аудитория, преподаватель или группа, неделя.
class _Details extends ConsumerWidget {
  const _Details({required this.block});

  final LessonBlock block;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final l = block.first;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = toBeginningOfSentenceCase(
      DateFormat.MMMMEEEEd(locale).format(block.date),
    );

    // Контакты преподавателя — из списка преподавателей группы (студент)
    final teacher = l.teacher == null
        ? null
        : ref
              .watch(teachersProvider)
              .value
              ?.data
              .where((t) => sameFio(t.fio, l.teacher!))
              .firstOrNull;

    final rows = <Widget>[
      InfoRow(icon: LucideIcons.calendar, label: l10n.lessonDate, value: date),
      InfoRow(
        icon: LucideIcons.clock,
        label: l10n.lessonTime,
        value:
            '${hm(context, block.start)}–${hm(context, block.end)} · ${pairLabel(l10n, block)}',
      ),
      if (l.room != null)
        InfoRow(
          icon: LucideIcons.mapPin,
          label: l10n.lessonRoom,
          value: l.room!,
        ),
      if (l.teacher != null)
        InfoRow(
          icon: LucideIcons.userRound,
          label: l10n.lessonTeacher,
          value: l.teacher!,
        ),
      if (l.group != null)
        InfoRow(
          icon: LucideIcons.usersRound,
          label: l10n.lessonGroup,
          value: l.group!,
        ),
      InfoRow(
        icon: LucideIcons.repeat,
        label: l10n.lessonWeek,
        value: _parityLabel(l10n, l.parity),
      ),
    ];

    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.card,
        vertical: 4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, r) in rows.indexed) ...[
            if (i > 0) const AppDivider(indent: 34),
            r,
          ],
          if (teacher != null &&
              (teacher.phone != null || teacher.email != null)) ...[
            const SizedBox(height: 4),
            Row(
              children: gapped(
                [
                  if (teacher.phone != null)
                    Expanded(
                      child: AppButton.secondary(
                        label: l10n.call,
                        icon: LucideIcons.phone,
                        dense: true,
                        onPressed: () =>
                            openExternal(context, telUri(teacher.phone!)),
                      ),
                    ),
                  if (teacher.email != null)
                    Expanded(
                      child: AppButton.secondary(
                        label: l10n.writeEmail,
                        icon: LucideIcons.mail,
                        dense: true,
                        onPressed: () =>
                            openExternal(context, mailUri(teacher.email!)),
                      ),
                    ),
                ],
                gap: 10,
                horizontal: true,
              ),
            ),
            if (teacher.email != null) ...[
              const SizedBox(height: 8),
              Text(teacher.email!, style: theme.textTheme.bodySmall),
            ],
            const SizedBox(height: AppSpacing.card),
          ],
        ],
      ),
    );
  }
}

/// Переходы: материалы курса (студент) или журнал каждой группы
/// занятия (преподаватель). Блок скрыт, если сопоставить не с чем.
class _Links extends ConsumerWidget {
  const _Links({required this.lesson});

  final Lesson lesson;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final teacher = ref.watch(currentUserProvider)?.isTeacher ?? false;
    final rows = <Widget>[];

    if (teacher) {
      final current = ref.watch(currentJournalSubjectsProvider).value?.data;
      final subject = current?.subjects
          .where((s) => s.subjectName == lesson.discipline)
          .firstOrNull;
      final names = (lesson.group ?? '')
          .split(',')
          .map((g) => g.trim())
          .toSet();
      final semester = current?.semester;
      if (subject != null && semester != null) {
        for (final g in subject.groups.where(
          (g) => names.contains(g.groupName),
        )) {
          rows.add(
            MenuRow(
              icon: LucideIcons.notebookPen,
              title: l10n.lessonOpenJournal(g.groupName),
              onTap: () => context.push(
                Routes.journalGroup(
                  semesterId: semester.id,
                  subjectId: subject.subjectId,
                  groupId: g.groupId,
                  groupName: g.groupName,
                  subjectName: subject.subjectName,
                  overCurrentTab: true,
                ),
              ),
            ),
          );
        }
      }
    } else {
      final subject = ref
          .watch(subjectsProvider)
          .value
          ?.data
          .where((s) => s.subjectName == lesson.discipline)
          .firstOrNull;
      if (subject != null) {
        rows.add(
          MenuRow(
            icon: LucideIcons.bookOpen,
            title: l10n.lessonMaterials,
            subtitle: subject.materialsCount == null
                ? null
                : l10n.materialsCount(subject.materialsCount!),
            onTap: () => context.push(
              Routes.subjectMaterials(subject.id, subject.subjectName),
            ),
          ),
        );
      }
    }

    if (rows.isEmpty) return const SizedBox.shrink();
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
      child: Column(
        children: [
          for (final (i, r) in rows.indexed) ...[
            if (i > 0) const AppDivider(indent: 38),
            r,
          ],
        ],
      ),
    );
  }
}

/// Все занятия по этому предмету в недельной сетке; текущее отмечено.
class _AllOfSubject extends StatelessWidget {
  const _AllOfSubject({required this.schedule, required this.block});

  final Schedule schedule;
  final LessonBlock block;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final monday = mondayOf(block.date);
    final ids = {for (final l in block.lessons) l.id};

    // Пары предмета по неделе; сдвоенные склеены
    final sorted =
        schedule.lessons
            .where((l) => l.discipline == block.first.discipline)
            .toList()
          ..sort((a, b) {
            final byDay = a.weekday.compareTo(b.weekday);
            if (byDay != 0) return byDay;
            final byPair = a.pairNumber.compareTo(b.pairNumber);
            return byPair != 0
                ? byPair
                : (a.subgroup ?? 0).compareTo(b.subgroup ?? 0);
          });
    final groups = <List<Lesson>>[];
    for (final l in sorted) {
      final open = groups.where((g) => g.last.continues(l)).firstOrNull;
      open == null ? groups.add([l]) : open.add(l);
    }
    if (groups.length < 2) return const SizedBox.shrink();

    String time(int minute) =>
        hm(context, DateTime(2000).add(Duration(minutes: minute)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.lessonAllOfSubject,
          padding: const EdgeInsets.only(top: 12, bottom: 12),
        ),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
          child: Column(
            children: [
              for (final (i, g) in groups.indexed) ...[
                if (i > 0) const AppDivider(),
                Builder(
                  builder: (context) {
                    final l = g.first;
                    final current = g.any((x) => ids.contains(x.id));
                    final day = toBeginningOfSentenceCase(
                      DateFormat.EEEE(
                        locale,
                      ).format(monday.add(Duration(days: l.weekday - 1))),
                    );
                    final meta = [
                      lessonTypeLabel(l10n, l.type),
                      if (l.room != null) l10n.room(l.room!),
                      if (l.group != null) l.group!,
                      if (l.subgroup != null) l10n.subgroup(l.subgroup!),
                      if (l.parity != null) _parityLabel(l10n, l.parity),
                    ].join(' · ');
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$day · ${time(l.startMinute)}–${time(g.last.endMinute)}',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: current ? p.accent : p.text,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(meta, style: theme.textTheme.bodySmall),
                              ],
                            ),
                          ),
                          if (current) ...[
                            const SizedBox(width: 8),
                            StatusBadge(
                              label: l10n.lessonThis,
                              tone: StatusTone.accent,
                              dense: true,
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

String _parityLabel(AppLocalizations l10n, WeekParity? parity) =>
    switch (parity) {
      WeekParity.odd => l10n.weekOdd,
      WeekParity.even => l10n.weekEven,
      null => l10n.everyWeek,
    };
