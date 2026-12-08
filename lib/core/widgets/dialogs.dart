import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../i18n/l10n.dart';
import 'ui.dart';

/// Короткое сообщение внизу экрана (стиль — из темы).
void showAppSnackBar(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

/// Диалог подтверждения. [destructive] красит кнопку подтверждения в цвет
/// ошибки (удаление, выход). Возвращает `true`, только если подтвердили.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  String? message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: message == null ? null : Text(message),
      actions: [
        AppButton.text(
          label: ctx.l10n.cancel,
          onPressed: () => Navigator.pop(ctx, false),
        ),
        destructive
            ? AppButton.danger(
                label: confirmLabel,
                dense: true,
                expand: false,
                onPressed: () => Navigator.pop(ctx, true),
              )
            : AppButton(
                label: confirmLabel,
                dense: true,
                expand: false,
                onPressed: () => Navigator.pop(ctx, true),
              ),
      ],
    ),
  );
  return ok ?? false;
}

/// Кнопки «Отмена / Сохранить» для диалогов-форм.
List<Widget> dialogActions(
  BuildContext context, {
  required String confirmLabel,
  required VoidCallback? onConfirm,
  bool loading = false,
}) => [
  AppButton.text(
    label: context.l10n.cancel,
    onPressed: () => Navigator.pop(context),
  ),
  AppButton(
    label: confirmLabel,
    dense: true,
    expand: false,
    loading: loading,
    onPressed: onConfirm,
  ),
];

/// Нижняя панель выбора одного варианта.
Future<T?> showOptionsSheet<T>(
  BuildContext context, {
  required String title,
  required T selected,
  required List<(T value, String label, IconData? icon)> options,
}) => showModalBottomSheet<T>(
  context: context,
  useRootNavigator: true,
  builder: (ctx) {
    final p = AppPalette.of(ctx);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 8),
            for (final (value, label, icon) in options)
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.md),
                onTap: () => Navigator.pop(ctx, value),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
                  child: Row(
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: 22),
                        const SizedBox(width: 16),
                      ],
                      Expanded(child: Text(label, style: Theme.of(ctx).textTheme.bodyLarge)),
                      AnimatedSwitcher(
                        duration: AppMotion.fast,
                        child: value == selected
                            ? Icon(LucideIcons.check, key: const ValueKey(1), color: p.accent)
                            : const SizedBox(key: ValueKey(0), width: 24),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  },
);
