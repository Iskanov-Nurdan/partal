import 'package:flutter/material.dart';

/// Цветовые токены дизайн-системы — единственный источник цветов приложения.
/// [ColorScheme] темы собирается из них (см. `AppTheme`), поэтому в виджетах
/// берите цвета только отсюда.
///
/// Концепция: нейтральная (чёрно-белая) база + **один акцентный цвет** —
/// фирменный синий ОшТУ. Других цветов в интерфейсе нет — ни зелёного,
/// ни жёлтого, ни красного. Важность передаётся силой акцента:
/// * мягкий акцент ([accentSoft] + [accent]) — активное и хорошее;
/// * сплошной акцент ([accent] + [onAccent]) — требует внимания:
///   ошибки, «нет допуска», НБ, двойки, удаление.
///
/// Доступ: `AppPalette.of(context).accent`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.backgroundSecondary,
    required this.card,
    required this.muted,
    required this.border,
    required this.shadow,
    required this.borderStrong,
    required this.outline,
    required this.text,
    required this.textSecondary,
    required this.accent,
    required this.accentSoft,
    required this.onAccent,
    required this.inverse,
    required this.onInverse,
  });

  final Color background;
  final Color backgroundSecondary;
  final Color card;
  final Color muted;
  final Color border;

  /// Тень плавающих элементов (нижняя навигация).
  final Color shadow;

  /// Рамка полей ввода и вторичных кнопок (чуть темнее [border]).
  final Color borderStrong;

  /// Контур неактивных элементов управления.
  final Color outline;
  final Color text;
  final Color textSecondary;
  final Color accent;
  final Color accentSoft;

  /// Текст и иконки на [accent].
  final Color onAccent;

  /// Инверсная поверхность (снекбар) и текст на ней.
  final Color inverse;
  final Color onInverse;

  /// Акцентный цвет — фирменный синий ОшТУ (логотип на oshtu.kg),
  /// чуть ярче оригинального #005E82, чтобы читаться как акцент.
  /// Контраст на белом — 5,3:1 (WCAG AA). Меняется здесь в одном месте.
  static const brand = Color(0xFF0072A3);

  static const light = AppPalette(
    background: Color(0xFFFFFFFF),
    backgroundSecondary: Color(0xFFF7F7F7),
    card: Color(0xFFFFFFFF),
    muted: Color(0xFFF2F2F2),
    border: Color(0xFFEBEBEB),
    shadow: Color(0x12000000),
    borderStrong: Color(0xFFDDDDDD),
    outline: Color(0xFFB0B0B0),
    text: Color(0xFF222222),
    textSecondary: Color(0xFF717171),
    accent: brand,
    accentSoft: Color(0xFFE5F2F8),
    onAccent: Color(0xFFFFFFFF),
    inverse: Color(0xFF222222),
    onInverse: Color(0xFFFFFFFF),
  );

  static const dark = AppPalette(
    background: Color(0xFF121212),
    backgroundSecondary: Color(0xFF1C1C1E),
    card: Color(0xFF242426),
    muted: Color(0xFF2C2C2E),
    border: Color(0xFF333333),
    shadow: Color(0x66000000),
    borderStrong: Color(0xFF333333),
    outline: Color(0xFF5A5A5C),
    text: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFA1A1A1),
    // Фирменный цвет, осветлённый для контраста на тёмном фоне
    accent: Color(0xFF4DB3DB),
    accentSoft: Color(0xFF14303D),
    onAccent: Color(0xFF001F2B),
    inverse: Color(0xFFF5F5F5),
    onInverse: Color(0xFF222222),
  );

  static AppPalette of(BuildContext context) =>
      Theme.of(context).extension<AppPalette>() ?? light;

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      background: l(background, other.background),
      backgroundSecondary: l(backgroundSecondary, other.backgroundSecondary),
      card: l(card, other.card),
      muted: l(muted, other.muted),
      border: l(border, other.border),
      shadow: l(shadow, other.shadow),
      borderStrong: l(borderStrong, other.borderStrong),
      outline: l(outline, other.outline),
      text: l(text, other.text),
      textSecondary: l(textSecondary, other.textSecondary),
      accent: l(accent, other.accent),
      accentSoft: l(accentSoft, other.accentSoft),
      onAccent: l(onAccent, other.onAccent),
      inverse: l(inverse, other.inverse),
      onInverse: l(onInverse, other.onInverse),
    );
  }
}

/// Тон статуса: цвет текста и подложки берутся из [AppPalette].
///
/// Всего три тона, все — на одном акцентном цвете:
/// [accent] — хорошее и активное (мягкая подложка), [neutral] — обычное
/// и ожидающее, [alert] — требует внимания (сплошной акцент).
enum StatusTone {
  accent,
  neutral,
  alert;

  Color foreground(AppPalette p) => switch (this) {
    alert => p.onAccent,
    accent => p.accent,
    neutral => p.textSecondary,
  };

  /// Цвет текста или иконки на обычном фоне (без подложки тона).
  Color ink(AppPalette p) => this == alert ? p.accent : foreground(p);

  Color background(AppPalette p) => switch (this) {
    alert => p.accent,
    accent => p.accentSoft,
    neutral => p.muted,
  };
}
