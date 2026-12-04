import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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

/// Шапка главной: приветствие, имя, уведомления и аватар.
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

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.page, 16, AppSpacing.page, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.welcome,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppPalette.of(context).textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  user.firstName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineLarge,
                ),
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

/// Блок «Ближайшая пара»: статус (идёт / через N минут / завтра) и карточка.
class NextLessonSection extends ConsumerStatefulWidget {
  const NextLessonSection({super.key});

  @override
  ConsumerState<NextLessonSection> createState() => _NextLessonSectionState();
}

class _NextLessonSectionState extends ConsumerState<NextLessonSection> {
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
    final p = AppPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.nextLesson,
          action: l10n.navSchedule,
          onAction: () => context.go(teacher ? Routes.teacherSchedule : Routes.studentSchedule),
        ),
        AsyncSection(
          value: ref.watch(scheduleProvider),
          onRetry: () => ref.invalidate(scheduleProvider),
          skeletonHeight: 150,
          builder: (schedule) {
            final next = schedule.next(_now);
            if (next == null) {
              return AppCard(
                child: Row(
                  children: [
                    const IconTile(icon: LucideIcons.coffee, tone: StatusTone.neutral),
                    const SizedBox(width: 14),
                    Expanded(child: Text(l10n.noUpcomingLessons)),
                  ],
                ),
              );
            }
            final live = next.isNow(_now);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      live ? LucideIcons.radio : LucideIcons.clock,
                      size: 16,
                      color: live ? p.accent : p.textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      nextLessonStatus(context, next, _now),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: live ? p.accent : p.text,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ScheduleCard(block: next, now: _now, showTime: true),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Плитка сервиса в сетке «Сервисы».
class ServiceTile extends StatelessWidget {
  const ServiceTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge = 0,
    this.external = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int badge;
  final bool external;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 24, color: p.text),
              const Spacer(),
              if (badge > 0) CountBadge(count: badge),
              if (external) Icon(LucideIcons.externalLink, size: 14, color: p.textSecondary),
            ],
          ),
          const SizedBox(height: 14),
          _TileLabel(label),
        ],
      ),
    );
  }
}

/// Подпись плитки: переносится по словам, но слово не рвётся посередине —
/// если самое длинное слово не влезает, шрифт чуть уменьшается.
class _TileLabel extends StatelessWidget {
  const _TileLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.labelLarge!.copyWith(fontSize: 14);
    return LayoutBuilder(
      builder: (context, c) {
        final scaler = MediaQuery.textScalerOf(context);
        var widest = 0.0;
        for (final word in label.split(' ')) {
          final tp = TextPainter(
            text: TextSpan(text: word, style: base),
            textDirection: Directionality.of(context),
            textScaler: scaler,
            maxLines: 1,
          )..layout();
          if (tp.width > widest) widest = tp.width;
          tp.dispose();
        }
        final scale = widest <= c.maxWidth ? 1.0 : (c.maxWidth / widest).clamp(0.7, 1.0);
        return Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: base.copyWith(fontSize: 14 * scale),
        );
      },
    );
  }
}

/// Сетка сервисов: 3 колонки (2 — на узких экранах или если задано).
class ServiceGrid extends StatelessWidget {
  const ServiceGrid({super.key, required this.children, this.maxColumns = 3});

  final List<Widget> children;
  final int maxColumns;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final columns = (c.maxWidth >= 520 ? 4 : (c.maxWidth >= 300 ? 3 : 2))
          .clamp(1, maxColumns);
      const gap = 10.0;
      final width = (c.maxWidth - gap * (columns - 1)) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final child in children)
            SizedBox(
              width: width,
              // Мин. высота, а не фиксированная: при крупном шрифте плитка растёт
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 104),
                child: child,
              ),
            ),
        ],
      );
    },
  );
}
