import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/utils/json.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../data/schedule_data.dart';
import '../domain/schedule.dart';
import 'lesson_widgets.dart';

/// Учебных дней в неделе (Пн–Сб).
const kStudyDays = 6;

/// Расписание: неделя по дням, свайп между днями, текущая пара выделена.
class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen> {
  late DateTime _day = _defaultDay();

  /// Направление последнего перехода: 1 — вперёд, -1 — назад.
  int _direction = 1;
  Timer? _ticker;
  DateTime _now = DateTime.now();

  /// Сегодня, а в воскресенье — понедельник.
  static DateTime _defaultDay() {
    final today = dateOnly(DateTime.now());
    return today.weekday == DateTime.sunday
        ? today.add(const Duration(days: 1))
        : today;
  }

  @override
  void initState() {
    super.initState();
    // Обновляем «идёт сейчас» и прогресс пары раз в минуту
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

  void _select(DateTime day) {
    final d = dateOnly(day);
    if (d == _day) return;
    HapticFeedback.selectionClick();
    setState(() {
      _direction = d.isAfter(_day) ? 1 : -1;
      _day = d;
    });
  }

  /// Соседний учебный день (воскресенье пропускаем).
  void _step(int delta) {
    var d = _day.add(Duration(days: delta));
    if (d.weekday == DateTime.sunday) d = d.add(Duration(days: delta));
    _select(d);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final async = ref.watch(scheduleProvider);
    final schedule = async.value?.data;
    final monday = mondayOf(_day);
    final today = dateOnly(_now);
    final isCurrentWeek = monday == mondayOf(_defaultDay());

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v.abs() < 250) return;
        _step(v < 0 ? 1 : -1);
      },
      child: AppPage(
        title: l10n.navSchedule,
        onRefresh: () => ref.refresh(scheduleProvider.future),
        actions: [
          if (_day != _defaultDay())
            TextButton(
              onPressed: () => _select(_defaultDay()),
              child: Text(l10n.today),
            ),
          AppIconButton(
            icon: LucideIcons.chevronLeft,
            tooltip: l10n.prevWeek,
            onPressed: () => _select(_day.subtract(const Duration(days: 7))),
          ),
          const SizedBox(width: 8),
          AppIconButton(
            icon: LucideIcons.chevronRight,
            tooltip: l10n.nextWeek,
            onPressed: () => _select(_day.add(const Duration(days: 7))),
          ),
        ],
        pinnedHeight: 108,
        pinned: _WeekStrip(
          monday: monday,
          selected: _day,
          today: today,
          parity: schedule?.parityOf(monday),
          isCurrentWeek: isCurrentWeek,
          hasLessons: (d) => schedule?.blocksOn(d).isNotEmpty ?? false,
          onSelect: _select,
        ),
        slivers: asyncSlivers(
          context,
          async,
          onRetry: () => ref.invalidate(scheduleProvider),
          skeleton: const ListSkeleton(count: 3, itemHeight: 120),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            12,
            AppSpacing.page,
            0,
          ),
          builder: (s) => [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 240),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, anim) {
                final incoming = child.key == ValueKey(_day);
                final dx = (incoming ? 0.08 : -0.08) * _direction;
                return FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween(
                      begin: Offset(dx, 0),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                );
              },
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topCenter,
                children: [...previous, ?current],
              ),
              child: _DayView(
                key: ValueKey(_day),
                blocks: s.blocksOn(_day),
                now: _now,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Шкала занятий дня с перерывами между ними.
class _DayView extends StatelessWidget {
  const _DayView({super.key, required this.blocks, required this.now});

  final List<LessonBlock> blocks;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (blocks.isEmpty) {
      return SizedBox(
        height: 360,
        child: EmptyView(
          icon: LucideIcons.coffee,
          title: l10n.noLessons,
          subtitle: l10n.noLessonsHint,
        ),
      );
    }

    final children = <Widget>[];
    for (var i = 0; i < blocks.length; i++) {
      final b = blocks[i];
      if (i > 0) {
        final prevEnd = blocks
            .take(i)
            .map((x) => x.end)
            .reduce((a, c) => a.isAfter(c) ? a : c);
        final gap = b.start.difference(prevEnd).inMinutes;
        if (gap >= 30) {
          children.add(_Break(minutes: gap));
        } else {
          children.add(const SizedBox(height: 12));
        }
      }
      // Подгруппы в одно время — без повтора времени слева
      final sameTimeAsPrev = i > 0 && blocks[i - 1].start == b.start;
      children.add(_TimelineRow(block: b, now: now, hideTime: sameTimeAsPrev));
    }
    return Column(children: children);
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.block,
    required this.now,
    required this.hideTime,
  });

  final LessonBlock block;
  final DateTime now;
  final bool hideTime;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final live = block.isNow(now);
    final past = block.end.isBefore(now);
    return Opacity(
      opacity: past ? 0.55 : 1,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 52,
            child: hideTime
                ? null
                : Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hm(context, block.start),
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: live ? p.accent : p.text,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          hm(context, block.end),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
          ),
          const SizedBox(width: 8),
          Expanded(child: ScheduleCard(block: block, now: now)),
        ],
      ),
    );
  }
}

class _Break extends StatelessWidget {
  const _Break({required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(60, 10, 0, 10),
      child: Row(
        children: [
          Icon(LucideIcons.coffee, size: 14, color: p.textSecondary),
          const SizedBox(width: 8),
          Text(
            context.l10n.breakMinutes(minutes),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(width: 10),
          Expanded(child: Container(height: 1, color: p.border)),
        ],
      ),
    );
  }
}

/// Полоса дней недели (Пн–Сб) с датами и периодом недели сверху.
class _WeekStrip extends StatelessWidget {
  const _WeekStrip({
    required this.monday,
    required this.selected,
    required this.today,
    required this.parity,
    required this.isCurrentWeek,
    required this.hasLessons,
    required this.onSelect,
  });

  final DateTime monday;
  final DateTime selected;
  final DateTime today;
  final WeekParity? parity;
  final bool isCurrentWeek;
  final bool Function(DateTime day) hasLessons;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final last = monday.add(const Duration(days: kStudyDays - 1));
    final range =
        '${DateFormat.MMMd(locale).format(monday)} – ${DateFormat.MMMd(locale).format(last)}';

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, 8),
      child: Column(
        children: [
          SizedBox(
            height: 28,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    isCurrentWeek ? '${l10n.thisWeek} · $range' : range,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (parity != null)
                  StatusBadge(
                    label: parity == WeekParity.odd
                        ? l10n.weekOdd
                        : l10n.weekEven,
                    dense: true,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Row(
              children: [
                for (var i = 0; i < kStudyDays; i++) ...[
                  if (i > 0) const SizedBox(width: 6),
                  Expanded(
                    child: _DayCell(
                      day: monday.add(Duration(days: i)),
                      selected: selected,
                      today: today,
                      hasLessons: hasLessons(monday.add(Duration(days: i))),
                      onTap: onSelect,
                      locale: locale,
                      palette: p,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.selected,
    required this.today,
    required this.hasLessons,
    required this.onTap,
    required this.locale,
    required this.palette,
  });

  final DateTime day;
  final DateTime selected;
  final DateTime today;
  final bool hasLessons;
  final ValueChanged<DateTime> onTap;
  final String locale;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final isSelected = day == selected;
    final isToday = day == today;
    final fg = isSelected ? p.background : (isToday ? p.accent : p.text);
    final weekday = DateFormat.E(locale).format(day);

    return Semantics(
      selected: isSelected,
      button: true,
      label: DateFormat.MMMMEEEEd(locale).format(day),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isSelected ? p.text : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? p.text
                : (isToday ? p.accent : p.border),
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => onTap(day),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    toBeginningOfSentenceCase(weekday),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? p.background : p.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${day.day}',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: fg,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: hasLessons
                        ? (isSelected ? p.background : p.textSecondary)
                        : Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
