/// Дизайн-система ОшТУ Портала — единая точка импорта для экранов.
///
/// * Токены: [AppPalette] (цвета), [AppSpacing] (отступы, размеры),
///   [AppRadius] (скругления), [AppMotion] (анимации), типографика —
///   `Theme.of(context).textTheme` (шрифт Inter, см. `AppTheme`).
/// * Компоненты: кнопки, карточки, бейджи, уведомления, строки — `ui.dart`;
///   каркас экрана и асинхронные списки — `page.dart`; скелеты —
///   `skeleton.dart`; пустые / ошибочные состояния — `state_views.dart`;
///   диалоги, снекбары, нижние панели — `dialogs.dart`.
///
/// Правила: никаких `Color(0x…)`, `Colors.*`, `fontSize` и числовых радиусов
/// в экранах — только токены и компоненты отсюда. Не хватает компонента —
/// добавьте его сюда, а не в фичу.
library;

export '../theme/app_palette.dart' show AppPalette, StatusTone;
export '../theme/app_theme.dart' show AppMotion, AppRadius, AppSpacing, AppTheme;
export 'dialogs.dart';
export 'page.dart';
export 'skeleton.dart';
export 'state_views.dart';
export 'ui.dart';
