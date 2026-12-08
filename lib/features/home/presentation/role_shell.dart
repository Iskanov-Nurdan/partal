import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/design_system.dart';

const _kSwitchDuration = AppMotion.slow;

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
    // Контент прокручивается под плавающей навигацией; нижний отступ
    // (высота панели) Scaffold передаёт экранам через MediaQuery.padding.
    extendBody: true,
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

/// Нижняя навигация дизайн-системы: плавающая «пилюля» над контентом
/// (полное скругление, тонкая рамка, мягкая тень), только иконки.
/// Выбранную вкладку выделяет заливка фирменным цветом, которая плавно
/// переезжает между пунктами. Подписи вкладок — в семантике и подсказках.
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

  static const _height = 64.0;
  static const _inset = 8.0;
  static const _indicatorWidth = 56.0;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final duration = MediaQuery.disableAnimationsOf(context) ? Duration.zero : AppMotion.slow;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, 12),
      child: Align(
        alignment: Alignment.bottomCenter,
        heightFactor: 1,
        child: ConstrainedBox(
          // На планшетах панель не растягивается на всю ширину
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            height: _height,
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(color: p.border),
              boxShadow: [
                BoxShadow(color: p.shadow, blurRadius: 20, offset: const Offset(0, 4)),
              ],
            ),
            padding: const EdgeInsets.all(_inset),
            child: LayoutBuilder(
              builder: (context, c) {
                final itemWidth = c.maxWidth / tabs.length;
                final indicatorWidth = itemWidth < _indicatorWidth ? itemWidth : _indicatorWidth;
                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: duration,
                      curve: Curves.easeOutBack,
                      left: itemWidth * current + (itemWidth - indicatorWidth) / 2,
                      top: 0,
                      bottom: 0,
                      width: indicatorWidth,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: p.accent,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                    ),
                    Row(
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
                  ],
                );
              },
            ),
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
    return Semantics(
      selected: selected,
      button: true,
      label: tab.label,
      excludeSemantics: true,
      child: Tooltip(
        message: tab.label,
        child: InkResponse(
          onTap: onTap,
          radius: 28,
          highlightShape: BoxShape.circle,
          child: Center(
            child: TweenAnimationBuilder<Color?>(
              tween: ColorTween(end: selected ? p.onAccent : p.textSecondary),
              duration: AppMotion.normal,
              builder: (_, c, _) => Icon(
                tab.icon,
                size: 22,
                color: c,
                weight: selected ? 600 : 400,
              ),
            ),
          ),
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
