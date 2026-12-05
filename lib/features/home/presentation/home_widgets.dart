import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/ui.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../../messages/data/messages_data.dart';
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineLarge,
                ),
                if (group != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    group,
                    maxLines: 1,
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
            Icon(LucideIcons.circleAlert, size: 20, color: p.error),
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
      child: SkeletonBox(height: skeletonHeight, radius: AppSpacing.radiusCard),
    );
  }
}

/// Блок «Сегодня»: все пары на сегодня по порядку, прошедшие — бледнее.
class TodayLessonsSection extends ConsumerStatefulWidget {
  const TodayLessonsSection({super.key});

  @override
  ConsumerState<TodayLessonsSection> createState() => _TodayLessonsSectionState();
}

class _TodayLessonsSectionState extends ConsumerState<TodayLessonsSection> {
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final teacher = ref.watch(currentUserProvider)?.isTeacher ?? false;
    final date = DateFormat.MMMMd(Localizations.localeOf(context).toLanguageTag()).format(_now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: '${l10n.today}, $date',
          action: l10n.navSchedule,
          onAction: () => context.go(teacher ? Routes.teacherSchedule : Routes.studentSchedule),
        ),
        AsyncSection(
          value: ref.watch(scheduleProvider),
          onRetry: () => ref.invalidate(scheduleProvider),
          skeletonHeight: 150,
          builder: (schedule) {
            final blocks = schedule.blocksOn(_now);
            if (blocks.isEmpty) {
              return AppCard(
                child: Row(
                  children: [
                    const IconTile(icon: LucideIcons.coffee, tone: StatusTone.neutral),
                    const SizedBox(width: 14),
                    Expanded(child: Text(l10n.noLessons)),
                  ],
                ),
              );
            }
            return Column(
              children: gapped([
                for (final b in blocks)
                  Opacity(
                    opacity: b.end.isBefore(_now) ? 0.55 : 1,
                    child: ScheduleCard(block: b, now: _now, showTime: true),
                  ),
              ]),
            );
          },
        ),
      ],
    );
  }
}
