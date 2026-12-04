import 'package:flutter/material.dart';

/// Токены цвета дизайн-системы, которых нет в [ColorScheme]:
/// статусы (успех / внимание / ошибка) и их мягкие подложки, рамки, фон карточек.
///
/// Доступ: `AppPalette.of(context).success`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.backgroundSecondary,
    required this.card,
    required this.muted,
    required this.border,
    required this.text,
    required this.textSecondary,
    required this.accent,
    required this.accentSoft,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.error,
    required this.errorSoft,
  });

  final Color background;
  final Color backgroundSecondary;
  final Color card;
  final Color muted;
  final Color border;
  final Color text;
  final Color textSecondary;
  final Color accent;
  final Color accentSoft;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color error;
  final Color errorSoft;

  /// Фирменный цвет ОшТУ — основной цвет логотипа на oshtu.kg.
  static const brand = Color(0xFF005E82);

  static const light = AppPalette(
    background: Color(0xFFFFFFFF),
    backgroundSecondary: Color(0xFFF7F7F7),
    card: Color(0xFFFFFFFF),
    muted: Color(0xFFF2F2F2),
    border: Color(0xFFEBEBEB),
    text: Color(0xFF222222),
    textSecondary: Color(0xFF717171),
    accent: brand,
    accentSoft: Color(0xFFE6F1F5),
    success: Color(0xFF168A55),
    successSoft: Color(0xFFE7F5EE),
    warning: Color(0xFFB57A00),
    warningSoft: Color(0xFFFDF4E0),
    error: Color(0xFFDC3545),
    errorSoft: Color(0xFFFCEBED),
  );

  static const dark = AppPalette(
    background: Color(0xFF121212),
    backgroundSecondary: Color(0xFF1C1C1E),
    card: Color(0xFF242426),
    muted: Color(0xFF2C2C2E),
    border: Color(0xFF333333),
    text: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFA1A1A1),
    // Фирменный цвет, осветлённый для контраста на тёмном фоне
    accent: Color(0xFF4DB3DB),
    accentSoft: Color(0xFF14303D),
    success: Color(0xFF3DC07F),
    successSoft: Color(0xFF15301F),
    warning: Color(0xFFF2B630),
    warningSoft: Color(0xFF3A2E10),
    error: Color(0xFFFF6B76),
    errorSoft: Color(0xFF3D1A1E),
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
      text: l(text, other.text),
      textSecondary: l(textSecondary, other.textSecondary),
      accent: l(accent, other.accent),
      accentSoft: l(accentSoft, other.accentSoft),
      success: l(success, other.success),
      successSoft: l(successSoft, other.successSoft),
      warning: l(warning, other.warning),
      warningSoft: l(warningSoft, other.warningSoft),
      error: l(error, other.error),
      errorSoft: l(errorSoft, other.errorSoft),
    );
  }
}

/// Тон статуса: цвет текста и подложки берутся из [AppPalette].
enum StatusTone {
  success,
  warning,
  error,
  accent,
  neutral;

  Color foreground(AppPalette p) => switch (this) {
    success => p.success,
    warning => p.warning,
    error => p.error,
    accent => p.accent,
    neutral => p.textSecondary,
  };

  Color background(AppPalette p) => switch (this) {
    success => p.successSoft,
    warning => p.warningSoft,
    error => p.errorSoft,
    accent => p.accentSoft,
    neutral => p.muted,
  };
}
