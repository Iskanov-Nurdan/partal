import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/design_system.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../domain/schedule.dart';

String lessonTypeLabel(AppLocalizations l10n, LessonType t) => switch (t) {
  LessonType.lecture => l10n.lessonLecture,
  LessonType.practice => l10n.lessonPractice,
  LessonType.lab => l10n.lessonLab,
  LessonType.other => l10n.lessonOther,
};

/// Вид занятия различается подписью, а не цветом: все — нейтральные.
StatusTone lessonTone(LessonType t) => StatusTone.neutral;

String pairLabel(AppLocalizations l10n, LessonBlock b) => b.isDouble
    ? l10n.pairRange(b.firstPair, b.lastPair)
    : l10n.pairNumber(b.firstPair);

String hm(BuildContext context, DateTime t) =>
    DateFormat.Hm(Localizations.localeOf(context).toLanguageTag()).format(t);

/// Карточка занятия (ScheduleCard): вид, номер пары, предмет, аудитория,
/// преподаватель или группа, подгруппа, числитель / знаменатель.
/// Нажатие открывает экран «Подробно о занятии».
class ScheduleCard extends ConsumerWidget {
  const ScheduleCard({
    super.key,
    required this.block,
    required this.now,
    this.showTime = false,
  });

  final LessonBlock block;
  final DateTime now;

  /// Показать время внутри карточки (на главной, где нет шкалы времени).
  final bool showTime;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final l = block.first;
    final live = block.isNow(now);
    final teacher = ref.watch(currentUserProvider)?.isTeacher ?? false;

    return AppCard(
      borderColor: live ? p.accent : null,
      onTap: () => context.push(Routes.lesson(block.date, l.id, teacher: teacher)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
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
                StatusBadge(
                  label: l.parity == WeekParity.odd
                      ? l10n.weekOdd
                      : l10n.weekEven,
                  dense: true,
                ),
              Text(
                showTime
                    ? '${pairLabel(l10n, block)} · ${hm(context, block.start)}–${hm(context, block.end)}'
                    : pairLabel(l10n, block),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(l.discipline, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              if (l.room != null)
                _Meta(icon: LucideIcons.mapPin, text: l10n.room(l.room!)),
              if (l.teacher != null)
                _Meta(icon: LucideIcons.userRound, text: l.teacher!),
              if (l.group != null)
                _Meta(icon: LucideIcons.usersRound, text: l.group!),
            ],
          ),
          if (live) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: p.accent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.lessonNowLeft(block.end.difference(now).inMinutes + 1),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: p.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AppProgressBar(value: block.progress(now), height: 4),
          ],
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: p.textSecondary),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: p.textSecondary),
          ),
        ),
      ],
    );
  }
}

/// Статус ближайшего занятия для главной: «Идёт сейчас», «Через 25 мин»,
/// «Завтра в 08:00».
String nextLessonStatus(BuildContext context, LessonBlock b, DateTime now) {
  final l10n = context.l10n;
  if (b.isNow(now)) return l10n.lessonNow;
  final diff = b.start.difference(now);
  final sameDay = DateUtils.isSameDay(b.start, now);
  if (sameDay && diff.inMinutes < 60) {
    return l10n.startsInMinutes(diff.inMinutes + 1);
  }
  if (sameDay) return l10n.todayAt(hm(context, b.start));
  if (DateUtils.isSameDay(b.start, now.add(const Duration(days: 1)))) {
    return l10n.tomorrowAt(hm(context, b.start));
  }
  final locale = Localizations.localeOf(context).toLanguageTag();
  return '${toBeginningOfSentenceCase(DateFormat.EEEE(locale).format(b.start))}, ${hm(context, b.start)}';
}
