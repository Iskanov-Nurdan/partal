import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/json.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/design_system.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../../messages/data/messages_data.dart';
import '../../announcements/data/announcements_data.dart';
import '../../announcements/presentation/announcements_screen.dart';
import '../../grades/data/grades_data.dart';
import '../../grades/presentation/grade_widgets.dart';
import '../../journal/data/journal_data.dart';
import '../../schedule/data/schedule_data.dart';
import '../../schedule/presentation/lesson_widgets.dart';

/// Шапка главной: имя, группа (у преподавателя — должность), уведомления и аватар.
class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final user = ref.watch(currentUserProvider);
    if (user == null) return const SizedBox.shrink();
    final unread = ref.watch(unreadMessagesProvider);
    final photo = ref.watch(userPhotoProvider).value;
    final teacher = user.isTeacher;
    final secondary = AppPalette.of(context).textSecondary;
    // Под именем: у студента — группа и курс, у преподавателя — должность и кафедра
    final parts = teacher
        ? [user.position, user.departmentName].nonNulls
        : [
            if (user.groupName != null) '${l10n.group} ${user.groupName}',
            if (user.groupName != null && user.course != null) l10n.courseNumber(user.course!),
          ];
    final group = parts.isEmpty ? null : parts.join(' · ');

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.page, 16, AppSpacing.page, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  teacher ? user.nameWithPatronymic : user.firstName,
                  // Имя с отчеством длинное — переносим, а не обрезаем
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineLarge,
                ),
                if (group != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    group,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge?.copyWith(color: secondary),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          AppIconButton(
            icon: LucideIcons.bell,
            tooltip: l10n.messagesTitle,
            badge: unread,
            onPressed: () => context.push(Routes.messages(teacher: teacher)),
          ),
          const SizedBox(width: 10),
          Semantics(
            button: true,
            label: l10n.navProfile,
            child: GestureDetector(
              onTap: () => context.go(teacher ? Routes.teacherProfile : Routes.studentProfile),
              child: AppAvatar(
                initials: initialsOf(user.fullName),
                imageUrl: photo?.url,
                headers: photo?.headers,
                size: 44,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Секция главной с собственной загрузкой: мини-скелет, компактная ошибка
/// с повтором, данные.
class AsyncSection<T> extends StatelessWidget {
  const AsyncSection({
    super.key,
    required this.value,
    required this.builder,
    required this.onRetry,
    this.skeletonHeight = 120,
  });

  final AsyncValue<DataResult<T>> value;
  final Widget Function(T data) builder;
  final VoidCallback onRetry;
  final double skeletonHeight;

  @override
  Widget build(BuildContext context) {
    if (value.hasValue) return builder(value.requireValue.data);
    if (value.hasError) {
      final p = AppPalette.of(context);
      return AppCard(
        child: Row(
          children: [
            Icon(LucideIcons.circleAlert, size: 20, color: p.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                failureText(context, value.error!),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            AppButton.text(label: context.l10n.retry, onPressed: onRetry),
          ],
        ),
      );
    }
    return ShimmerScope(
      child: SkeletonBox(height: skeletonHeight, radius: AppRadius.card),
    );
  }
}

/// Блок главной под [SectionHeader] со своей загрузкой. Если данные пришли,
/// но показывать нечего ([isEmpty]), блок скрывается целиком вместе
/// с заголовком. Сверху — отступ между секциями.
class HomeSection<T> extends StatelessWidget {
  const HomeSection({
    super.key,
    required this.title,
    required this.value,
    required this.builder,
    required this.onRetry,
    this.action,
    this.onAction,
    this.isEmpty,
    this.skeletonHeight = 120,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;
  final AsyncValue<DataResult<T>> value;
  final Widget Function(T data) builder;
  final VoidCallback onRetry;
  final bool Function(T data)? isEmpty;
  final double skeletonHeight;

  @override
  Widget build(BuildContext context) {
    final data = value.value?.data;
    if (data != null && (isEmpty?.call(data) ?? false)) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.section),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: title, action: action, onAction: onAction),
          AsyncSection(
            value: value,
            onRetry: onRetry,
            skeletonHeight: skeletonHeight,
            builder: builder,
          ),
        ],
      ),
    );
  }
}

/// Блок пар: на сегодня (прошедшие — бледнее), а если сегодня пар нет
/// или они закончились — ближайший учебный день («Завтра, 6 декабря»).
class LessonsSection extends ConsumerStatefulWidget {
  const LessonsSection({super.key});

  @override
  ConsumerState<LessonsSection> createState() => _LessonsSectionState();
}

class _LessonsSectionState extends ConsumerState<LessonsSection> {
  Timer? _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => setState(() => _now = DateTime.now()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _title(DateTime day) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.MMMMd(locale).format(day);
    final today = dateOnly(_now);
    if (day == today) return '${l10n.today}, $date';
    if (day == today.add(const Duration(days: 1))) return '${l10n.tomorrow}, $date';
    return '${toBeginningOfSentenceCase(DateFormat.EEEE(locale).format(day))}, $date';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = AppPalette.of(context);
    final teacher = ref.watch(currentUserProvider)?.isTeacher ?? false;
    final value = ref.watch(scheduleProvider);
    final schedule = value.value?.data;
    final plan = schedule?.upcoming(_now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: _title(plan?.day ?? dateOnly(_now)),
          action: l10n.navSchedule,
          onAction: () => context.go(teacher ? Routes.teacherSchedule : Routes.studentSchedule),
        ),
        AsyncSection(
          value: value,
          onRetry: () => ref.invalidate(scheduleProvider),
          skeletonHeight: 150,
          builder: (_) {
            final plan_ = plan!;
            final note = plan_.doneToday
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Icon(LucideIcons.circleCheck, size: 16, color: p.accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.lessonsDoneToday,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  )
                : null;
            if (plan_.blocks.isEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ?note,
                  AppCard(
                    child: Row(
                      children: [
                        const IconTile(icon: LucideIcons.coffee, tone: StatusTone.neutral),
                        const SizedBox(width: 14),
                        Expanded(child: Text(l10n.noLessonsWeek)),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ?note,
                ...gapped([
                  for (final b in plan_.blocks)
                    Opacity(
                      opacity: b.end.isBefore(_now) ? 0.55 : 1,
                      child: ScheduleCard(block: b, now: _now, showTime: true),
                    ),
                ]),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Студент: сводка успеваемости за текущий семестр → вкладка «Оценки».
class StudySection extends ConsumerWidget {
  const StudySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void open() => context.go(Routes.studentGrades);
    return HomeSection(
      title: context.l10n.navGrades,
      action: context.l10n.all,
      onAction: open,
      value: ref.watch(currentGradebookProvider),
      onRetry: () => ref.invalidate(currentGradebookProvider),
      isEmpty: (b) => b.items.isEmpty,
      skeletonHeight: 92,
      builder: (b) => GradebookSummary(book: b, onTap: open),
    );
  }
}

/// Преподаватель: группы текущего семестра — быстрый вход в журнал.
class JournalSection extends ConsumerWidget {
  const JournalSection({super.key});

  static const _maxRows = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    return HomeSection(
      title: l10n.navJournal,
      action: l10n.all,
      onAction: () => context.go(Routes.teacherJournal),
      value: ref.watch(currentJournalSubjectsProvider),
      onRetry: () => ref.invalidate(currentJournalSubjectsProvider),
      isEmpty: (d) => d.semester == null || d.subjects.every((s) => s.groups.isEmpty),
      skeletonHeight: 200,
      builder: (d) {
        final rows = [
          for (final s in d.subjects)
            for (final g in s.groups) (subject: s, group: g),
        ].take(_maxRows).toList();
        return AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (i, r) in rows.indexed) ...[
                if (i > 0) const AppDivider(indent: AppSpacing.card + 36 + 12),
                InkWell(
                  onTap: () => context.push(
                    Routes.journalGroup(
                      semesterId: d.semester!.id,
                      subjectId: r.subject.subjectId,
                      groupId: r.group.groupId,
                      groupName: r.group.groupName,
                      subjectName: r.subject.subjectName,
                      overCurrentTab: true,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.card,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        const IconTile(icon: LucideIcons.usersRound, size: 36),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.group.groupName, style: theme.textTheme.titleSmall),
                              const SizedBox(height: 2),
                              Text(
                                r.subject.subjectName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(LucideIcons.chevronRight, size: 18, color: p.textSecondary),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// Свежие объявления (до трёх) → вкладка «Новости».
class NewsSection extends ConsumerWidget {
  const NewsSection({super.key});

  static const _count = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final teacher = ref.watch(currentUserProvider)?.isTeacher ?? false;
    return HomeSection(
      title: l10n.newsTitle,
      action: l10n.all,
      onAction: () => context.go(teacher ? Routes.teacherNews : Routes.studentNews),
      value: ref.watch(adsProvider),
      onRetry: () => ref.invalidate(adsProvider),
      isEmpty: (f) => f.items.isEmpty,
      skeletonHeight: 260,
      builder: (f) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: gapped([
          for (final ad in f.items.take(_count))
            AnnouncementCard(
              ad: ad,
              maxLines: 3,
              onTap: () => context.push(
                Routes.announcement(ad.id, teacher: teacher, overCurrentTab: true),
              ),
            ),
        ]),
      ),
    );
  }
}
