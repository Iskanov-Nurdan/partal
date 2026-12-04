import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/ui.dart';

const _kSwitchDuration = Duration(milliseconds: 220);

/// Вкладка нижней навигации.
class ShellTab {
  const ShellTab(this.icon, this.label);

  final IconData icon;
  final String label;
}

List<ShellTab> studentTabs(AppLocalizations l10n) => [
  ShellTab(LucideIcons.house, l10n.navHome),
  ShellTab(LucideIcons.calendarDays, l10n.navSchedule),
  ShellTab(LucideIcons.graduationCap, l10n.navGrades),
  ShellTab(LucideIcons.newspaper, l10n.navNews),
  ShellTab(LucideIcons.userRound, l10n.navProfile),
];

List<ShellTab> teacherTabs(AppLocalizations l10n) => [
  ShellTab(LucideIcons.house, l10n.navHome),
  ShellTab(LucideIcons.calendarDays, l10n.navSchedule),
  ShellTab(LucideIcons.notebookTabs, l10n.navJournal),
  ShellTab(LucideIcons.newspaper, l10n.navNews),
  ShellTab(LucideIcons.userRound, l10n.navProfile),
];

/// Оболочка раздела роли: вкладки (ветки StatefulShellRoute со своим стеком
/// и состоянием) и нижняя навигация.
class RoleShell extends StatelessWidget {
  const RoleShell({
    super.key,
    required this.navigationShell,
    required this.tabs,
  });

  final StatefulNavigationShell navigationShell;
  final List<ShellTab> Function(AppLocalizations l10n) tabs;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: navigationShell,
    bottomNavigationBar: AppBottomNavigation(
      tabs: tabs(context.l10n),
      current: navigationShell.currentIndex,
      onSelect: (i) {
        HapticFeedback.selectionClick();
        // Повторный тап по активной вкладке возвращает к её корню
        navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex);
      },
    ),
  );
}

/// Нижняя навигация (BottomNavigation дизайн-системы): фон экрана, тонкая
/// линия сверху, контурные иконки, активная — в фирменном цвете.
/// Отступ безопасной зоны снизу (жесты Android, home indicator iPhone) учтён.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.tabs,
    required this.current,
    required this.onSelect,
  });

  final List<ShellTab> tabs;
  final int current;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: p.background,
        border: Border(top: BorderSide(color: p.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Expanded(
                  child: _NavItem(
                    tab: tabs[i],
                    selected: i == current,
                    onTap: () => onSelect(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.tab, required this.selected, required this.onTap});

  final ShellTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final color = selected ? p.accent : p.textSecondary;
    return Semantics(
      selected: selected,
      button: true,
      label: tab.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        highlightShape: BoxShape.circle,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: selected ? 1.08 : 1,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: TweenAnimationBuilder<Color?>(
                tween: ColorTween(end: color),
                duration: const Duration(milliseconds: 200),
                builder: (_, c, _) => Icon(
                  tab.icon,
                  size: 23,
                  color: c,
                  weight: selected ? 600 : 400,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11.5,
                    height: 1.1,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: color,
                  ),
                  child: Text(tab.label, maxLines: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Контейнер веток: при смене вкладки они плавно сменяют друг друга,
/// стеки и состояние сохраняются (как в IndexedStack).
Widget animatedBranchContainer(
  BuildContext context,
  StatefulNavigationShell shell,
  List<Widget> children,
) => _AnimatedBranchContainer(currentIndex: shell.currentIndex, children: children);

class _AnimatedBranchContainer extends StatelessWidget {
  const _AnimatedBranchContainer({required this.currentIndex, required this.children});

  final int currentIndex;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context) ? Duration.zero : _kSwitchDuration;
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < children.length; i++)
          _BranchView(active: i == currentIndex, duration: duration, child: children[i]),
      ],
    );
  }
}

class _BranchView extends StatelessWidget {
  const _BranchView({required this.active, required this.duration, required this.child});

  final bool active;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: !active,
    child: ExcludeFocus(
      excluding: !active,
      child: ExcludeSemantics(
        excluding: !active,
        child: AnimatedSlide(
          offset: active ? Offset.zero : const Offset(0, 0.012),
          duration: duration,
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: active ? 1 : 0,
            duration: duration,
            curve: Curves.easeOut,
            // Невидимые вкладки не крутят анимации (shimmer, таймеры кадров)
            child: TickerMode(enabled: active, child: child),
          ),
        ),
      ),
    ),
  );
}
