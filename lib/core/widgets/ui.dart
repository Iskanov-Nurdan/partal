import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/app_palette.dart';
import '../theme/app_theme.dart';

export '../theme/app_palette.dart' show AppPalette, StatusTone;
export '../theme/app_theme.dart' show AppMotion, AppRadius, AppSpacing;

// ============================================================================
// Кнопки
// ============================================================================

enum AppButtonVariant { primary, secondary, text, danger }

/// Кнопка дизайн-системы: основная (фирменный цвет), вторичная (обводка),
/// текстовая и «опасная». Поддерживает загрузку и иконку.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.dense = false,
  });

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.dense = false,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.danger({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.dense = false,
  }) : variant = AppButtonVariant.danger;

  const AppButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = false,
  }) : variant = AppButtonVariant.text,
       dense = true;

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool loading;

  /// Растянуть на всю ширину.
  final bool expand;

  /// Компактная высота (44) — для диалогов и панелей.
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    final onTap = loading || onPressed == null
        ? null
        : () {
            HapticFeedback.selectionClick();
            onPressed!();
          };

    final fg = switch (variant) {
      AppButtonVariant.primary => scheme.onPrimary,
      AppButtonVariant.danger => p.onAccent,
      AppButtonVariant.secondary => p.text,
      AppButtonVariant.text => p.accent,
    };

    final child = AnimatedSwitcher(
      duration: AppMotion.fast,
      child: loading
          ? SizedBox.square(
              key: const ValueKey('loading'),
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2.2, color: fg),
            )
          : Row(
              key: const ValueKey('label'),
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 8)],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
    );

    final minSize = Size(
      expand ? double.infinity : 64,
      dense ? AppSpacing.buttonHeightDense : AppSpacing.buttonHeight,
    );
    final Widget button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(minimumSize: minSize),
        child: child,
      ),
      AppButtonVariant.danger => FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          minimumSize: minSize,
          backgroundColor: p.accent,
          foregroundColor: fg,
        ),
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(minimumSize: minSize),
        child: child,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          minimumSize: Size(
            expand ? double.infinity : AppSpacing.tapTarget,
            AppSpacing.tapTarget,
          ),
        ),
        child: child,
      ),
    };
    return _Pressable(child: button);
  }
}

/// Круглая кнопка-иконка с обводкой (назад, уведомления и т.п.), 44×44.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.badge = 0,
    this.outlined = true,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  /// Счётчик на значке (0 — не показывать).
  final int badge;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final button = Material(
      color: p.card,
      shape: CircleBorder(
        side: outlined ? BorderSide(color: p.border) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox.square(
          dimension: AppSpacing.tapTarget,
          child: Icon(icon, size: 20, color: p.text),
        ),
      ),
    );
    return Tooltip(
      message: tooltip ?? '',
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          if (badge > 0)
            Positioned(
              right: -2,
              top: -2,
              child: AnimatedScale(
                scale: 1,
                duration: AppMotion.normal,
                child: CountBadge(count: badge),
              ),
            ),
        ],
      ),
    );
  }
}

/// Красный кружок со счётчиком.
class CountBadge extends StatelessWidget {
  const CountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Container(
      constraints: const BoxConstraints(minWidth: 18),
      height: 18,
      padding: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: p.accent,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: p.background, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        count > 99 ? '99+' : '$count',
        style: TextStyle(
          color: p.onAccent,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}

/// Лёгкое «вдавливание» при нажатии.
class _Pressable extends StatefulWidget {
  const _Pressable({required this.child});

  final Widget child;

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) => _set(true),
    onPointerUp: (_) => _set(false),
    onPointerCancel: (_) => _set(false),
    child: AnimatedScale(
      scale: _down ? 0.98 : 1,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: widget.child,
    ),
  );
}

// ============================================================================
// Карточки и секции
// ============================================================================

/// Карточка: фон [AppPalette.card], тонкая рамка, скругление [AppRadius.card]. С [onTap] — нажимается.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.card),
    this.color,
    this.borderColor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final radius = BorderRadius.circular(AppRadius.card);
    final card = Material(
      color: color ?? p.card,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: borderColor ?? p.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? Padding(padding: padding, child: child)
          : InkWell(
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
    );
    return onTap == null ? card : _Pressable(child: card);
  }
}

/// Заголовок секции с необязательной ссылкой справа («Все»).
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
    this.padding = const EdgeInsets.only(bottom: 12),
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(title, style: theme.textTheme.titleLarge),
            ),
          ),
          if (action != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: AppPalette.of(context).text,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                textStyle: theme.textTheme.labelLarge?.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
              child: Text(action!),
            ),
        ],
      ),
    );
  }
}

/// Бейдж статуса: маленькая плашка с мягкой подложкой.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.tone = StatusTone.neutral,
    this.icon,
    this.dense = false,
  });

  final String label;
  final StatusTone tone;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final fg = tone.foreground(p);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: tone.background(p),
        borderRadius: BorderRadius.circular(AppRadius.xs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: dense ? 12 : 14, color: fg),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontSize: dense ? 11.5 : 12.5,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Плашка-уведомление: иконка и текст на мягкой подложке тона
/// (ошибка формы, подсказка, предупреждение).
class AppNotice extends StatelessWidget {
  const AppNotice({
    super.key,
    required this.text,
    this.tone = StatusTone.alert,
    this.icon,
  });

  final String text;
  final StatusTone tone;

  /// По умолчанию — по тону: ошибка — «!», акцент — «✓», нейтральный — «i».
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final effectiveIcon =
        icon ??
        switch (tone) {
          StatusTone.alert => LucideIcons.circleAlert,
          StatusTone.accent => LucideIcons.circleCheck,
          StatusTone.neutral => LucideIcons.info,
        };
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.notice),
        decoration: BoxDecoration(
          // Плашка всегда мягкая: «внимание» отличает иконка, а не заливка
          color: tone == StatusTone.alert ? p.accentSoft : tone.background(p),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            Icon(effectiveIcon, size: 20, color: tone.ink(p)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: p.text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Иконка в мягком квадрате — для строк меню и карточек.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.tone = StatusTone.accent,
    this.size = 40,
  });

  final IconData icon;
  final StatusTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone == StatusTone.neutral ? p.muted : tone.background(p),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(
        icon,
        size: size * 0.5,
        color: tone == StatusTone.neutral ? p.text : tone.foreground(p),
      ),
    );
  }
}

/// Строка меню: иконка, заголовок, подзаголовок, шеврон.
class MenuRow extends StatelessWidget {
  const MenuRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.tone = StatusTone.neutral,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final StatusTone tone;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 22, color: destructive ? p.accent : p.text),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: destructive ? p.accent : p.text,
                      ),
                    ),
                    if (subtitle != null)
                      Text(subtitle!, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              trailing ??
                  (onTap == null || destructive
                      ? const SizedBox.shrink()
                      : Icon(
                          LucideIcons.chevronRight,
                          size: 20,
                          color: p.textSecondary,
                        )),
            ],
          ),
        ),
      ),
    );
  }
}

/// Пара «подпись — значение» в карточке деталей.
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: p.textSecondary),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.bodySmall),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: onTap == null ? p.text : p.accent,
                    fontWeight: onTap == null ? null : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    return onTap == null ? content : InkWell(onTap: onTap, child: content);
  }
}

/// Тонкий разделитель между строками внутри карточки или списка.
class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.indent = 0});

  final double indent;

  @override
  Widget build(BuildContext context) =>
      Divider(height: 1, thickness: 1, indent: indent);
}

/// Аватар: фото по URL или инициалы на мягком фоне.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.initials,
    this.imageUrl,
    this.headers,
    this.size = 44,
  });

  final String initials;
  final String? imageUrl;
  final Map<String, String>? headers;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final fallback = Center(
      child: Text(
        initials,
        style: TextStyle(
          color: p.accent,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.36,
        ),
      ),
    );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: p.accentSoft, shape: BoxShape.circle),
      clipBehavior: Clip.antiAlias,
      child: imageUrl == null
          ? fallback
          : Image.network(
              imageUrl!,
              headers: headers,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}

/// Инициалы для аватара: «Асанов Нурбек» → «АН».
String initialsOf(String fullName) => fullName
    .split(RegExp(r'\s+'))
    .where((p) => p.isNotEmpty)
    .take(2)
    .map((p) => p[0].toUpperCase())
    .join();

/// Полоса прогресса со скруглением.
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    required this.value,
    this.color,
    this.height = 8,
  });

  final double value;
  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0, 1)),
        duration: const Duration(milliseconds: 600),
        curve: AppMotion.curve,
        builder: (_, v, _) => LinearProgressIndicator(
          value: v,
          minHeight: height,
          color: color ?? p.accent,
          backgroundColor: p.muted,
        ),
      ),
    );
  }
}

/// Показатель для [StatGroup]: крупное число и подпись под ним.
class StatItem {
  const StatItem({required this.value, required this.label, this.tone});

  final String value;
  final String label;

  /// Цвет числа (например, ошибка при долгах); null — обычный текст.
  final StatusTone? tone;
}

/// Сводка из 2–4 показателей в один ряд на мягком фоне, с разделителями.
/// С [onTap] нажимается целиком.
class StatGroup extends StatelessWidget {
  const StatGroup({super.key, required this.items, this.onTap});

  final List<StatItem> items;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final theme = Theme.of(context);
    return AppCard(
      color: p.backgroundSecondary,
      borderColor: Colors.transparent,
      onTap: onTap,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, item) in items.indexed) ...[
              if (i > 0) VerticalDivider(width: 1, thickness: 1, color: p.border),
              Expanded(
                child: Semantics(
                  label: '${item.label}: ${item.value}',
                  excludeSemantics: true,
                  child: Column(
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          item.value,
                          style: numberStyle(
                            context,
                            size: 22,
                            color: item.tone?.ink(p),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Разделяет виджеты отступом.
List<Widget> gapped(Iterable<Widget> items, {double gap = 12, bool horizontal = false}) => [
  for (final (i, w) in items.indexed) ...[
    if (i > 0) horizontal ? SizedBox(width: gap) : SizedBox(height: gap),
    w,
  ],
];

/// Тема текста для крупных чисел (суммы, баллы).
TextStyle numberStyle(BuildContext context, {double size = 24, Color? color}) =>
    TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: size,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      height: 1.15,
      color: color ?? AppPalette.of(context).text,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
