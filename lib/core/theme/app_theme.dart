import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_palette.dart';

/// Отступы и размеры дизайн-системы.
abstract final class AppSpacing {
  /// Горизонтальный отступ экрана.
  static const page = 20.0;

  /// Между секциями.
  static const section = 28.0;

  /// Внутренний отступ карточки.
  static const card = 16.0;

  /// Внутренний отступ плашек-уведомлений ([AppNotice]).
  static const notice = 14.0;

  /// Высота основной кнопки.
  static const buttonHeight = 52.0;

  /// Высота компактной кнопки (диалоги, панели).
  static const buttonHeightDense = 44.0;

  /// Минимальная зона нажатия.
  static const tapTarget = 44.0;
}

/// Скругления дизайн-системы. Других значений в коде быть не должно.
abstract final class AppRadius {
  /// Бейджи статуса.
  static const xs = 8.0;

  /// Мелкие плашки: оценки, ячейки, текстовые кнопки.
  static const sm = 10.0;

  /// Изображения, вложенные блоки внутри карточки, пункты списка.
  static const md = 12.0;

  /// Кнопки, поля ввода, уведомления, дни недели.
  static const lg = 14.0;

  /// Карточки.
  static const card = 18.0;

  /// Диалоги.
  static const dialog = 22.0;

  /// Нижние панели (верхние углы).
  static const sheet = 24.0;

  /// Пилюли (чипы).
  static const pill = 999.0;
}

/// Длительности и кривые анимаций.
abstract final class AppMotion {
  /// Нажатие, мелкие смены состояния.
  static const fast = Duration(milliseconds: 150);

  /// Смена цвета / выделения.
  static const normal = Duration(milliseconds: 200);

  /// Смена вкладок и крупных блоков.
  static const slow = Duration(milliseconds: 240);

  static const curve = Curves.easeOutCubic;
}

/// Тема приложения: светлая и тёмная, шрифт Inter, фирменный цвет ОшТУ.
abstract final class AppTheme {
  static const fontFamily = 'Inter';

  static ThemeData light() => _build(AppPalette.light, Brightness.light);
  static ThemeData dark() => _build(AppPalette.dark, Brightness.dark);

  /// Прозрачные системные панели с иконками, контрастными к фону темы.
  static SystemUiOverlayStyle overlayStyle(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
      statusBarBrightness: brightness, // iOS
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: dark
          ? Brightness.light
          : Brightness.dark,
      systemNavigationBarContrastEnforced: false,
    );
  }

  static ThemeData _build(AppPalette p, Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.accent,
      onPrimary: p.onAccent,
      primaryContainer: p.accentSoft,
      onPrimaryContainer: p.accent,
      secondary: p.accent,
      onSecondary: p.onAccent,
      secondaryContainer: p.accentSoft,
      onSecondaryContainer: p.accent,
      tertiary: p.accent,
      onTertiary: p.onAccent,
      tertiaryContainer: p.accentSoft,
      onTertiaryContainer: p.accent,
      error: p.accent,
      onError: p.onAccent,
      errorContainer: p.accentSoft,
      onErrorContainer: p.accent,
      surface: p.background,
      onSurface: p.text,
      onSurfaceVariant: p.textSecondary,
      surfaceContainerLowest: p.background,
      surfaceContainerLow: p.backgroundSecondary,
      surfaceContainer: p.backgroundSecondary,
      surfaceContainerHigh: p.muted,
      surfaceContainerHighest: p.muted,
      surfaceTint: Colors.transparent,
      outline: p.outline,
      outlineVariant: p.border,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: p.inverse,
      onInverseSurface: p.onInverse,
      inversePrimary: dark ? AppPalette.light.accent : AppPalette.dark.accent,
    );

    final text = _textTheme(p);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    );
    const buttonText = TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      textTheme: text,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      dividerColor: p.border,
      splashFactory: InkSparkle.splashFactory,
      extensions: [p],
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          // Нативные переходы: «сдвиг» на iOS, плавный zoom на Android
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: p.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: p.text,
        titleTextStyle: text.titleMedium,
        systemOverlayStyle: overlayStyle(brightness),
      ),
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: p.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: p.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.card,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        labelStyle: TextStyle(color: p.textSecondary),
        floatingLabelStyle: TextStyle(color: p.accent),
        hintStyle: TextStyle(color: p.textSecondary),
        prefixIconColor: p.textSecondary,
        suffixIconColor: p.textSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: scheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: p.borderStrong),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: p.text, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: p.accent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: p.accent, width: 1.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, AppSpacing.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: buttonShape,
          textStyle: buttonText,
          elevation: 0,
          disabledBackgroundColor: p.muted,
          disabledForegroundColor: p.textSecondary,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, AppSpacing.buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: buttonShape,
          textStyle: buttonText,
          foregroundColor: p.text,
          side: BorderSide(color: p.borderStrong),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(44, 44),
          foregroundColor: p.accent,
          textStyle: buttonText.copyWith(fontSize: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(44, 44),
          foregroundColor: p.text,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          minimumSize: const Size(0, 44),
          side: BorderSide(color: p.border),
          selectedBackgroundColor: p.accent,
          selectedForegroundColor: p.onAccent,
          foregroundColor: p.text,
          textStyle: buttonText.copyWith(fontSize: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),
      ),
      // Выбранное везде — акцентом (как сегменты, дни недели, навигация):
      // заливка акцентом, текст [AppPalette.onAccent]. Цвета подписи и рамки
      // зависят от состояния, поэтому экранам ничего переопределять не нужно.
      chipTheme: ChipThemeData(
        backgroundColor: p.card,
        selectedColor: p.accent,
        side: WidgetStateBorderSide.resolveWith(
          (s) => BorderSide(
            color: s.contains(WidgetState.selected) ? p.accent : p.border,
          ),
        ),
        labelStyle: text.labelLarge?.copyWith(
          fontSize: 14,
          color: WidgetStateColor.resolveWith(
            (s) => s.contains(WidgetState.selected) ? p.onAccent : p.text,
          ),
        ),
        secondaryLabelStyle: text.labelLarge?.copyWith(
          fontSize: 14,
          color: p.onAccent,
        ),
        checkmarkColor: p.onAccent,
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.text,
        textColor: p.text,
        minVerticalPadding: 12,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
        titleTextStyle: text.bodyLarge,
        subtitleTextStyle: text.bodyMedium?.copyWith(color: p.textSecondary),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.dialog)),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium?.copyWith(color: p.textSecondary),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: p.card,
        showDragHandle: true,
        dragHandleColor: p.border,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.accent,
        linearTrackColor: p.muted,
        circularTrackColor: Colors.transparent,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: p.inverse,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: p.onInverse,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: p.accent,
        unselectedLabelColor: p.textSecondary,
        indicatorColor: p.accent,
        dividerColor: p.border,
        labelStyle: text.titleSmall,
        unselectedLabelStyle: text.titleSmall,
      ),
    );
  }

  static TextTheme _textTheme(AppPalette p) {
    TextStyle s(double size, FontWeight w, {double? height, Color? color}) =>
        TextStyle(
          fontFamily: fontFamily,
          fontSize: size,
          fontWeight: w,
          height: height,
          letterSpacing: size >= 20 ? -0.4 : -0.1,
          color: color ?? p.text,
        );
    return TextTheme(
      displaySmall: s(34, FontWeight.w700, height: 1.15),
      headlineLarge: s(30, FontWeight.w700, height: 1.2),
      headlineMedium: s(28, FontWeight.w700, height: 1.2),
      headlineSmall: s(24, FontWeight.w700, height: 1.25),
      titleLarge: s(20, FontWeight.w600, height: 1.3),
      titleMedium: s(17, FontWeight.w600, height: 1.3),
      titleSmall: s(15, FontWeight.w600, height: 1.3),
      bodyLarge: s(16, FontWeight.w400, height: 1.45),
      bodyMedium: s(14.5, FontWeight.w400, height: 1.45),
      bodySmall: s(13, FontWeight.w400, height: 1.4, color: p.textSecondary),
      labelLarge: s(15, FontWeight.w600, height: 1.2),
      labelMedium: s(13, FontWeight.w500, height: 1.2),
      labelSmall: s(12, FontWeight.w500, height: 1.2),
    );
  }
}
