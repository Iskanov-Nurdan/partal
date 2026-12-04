import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../errors/app_failure.dart';
import '../i18n/l10n.dart';
import 'failure_text.dart';
import 'ui.dart';

/// Ошибка загрузки с кнопкой «Повторить». Текст зависит от причины:
/// нет сети / портал недоступен / текст ошибки портала как есть.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, this.onRetry});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final failure = AppFailure.from(error);
    final icon = switch (failure) {
      NetworkFailure() => LucideIcons.wifiOff,
      ServerFailure(:final statusCode) when statusCode >= 500 =>
        LucideIcons.serverOff,
      _ => LucideIcons.circleAlert,
    };
    return EmptyView(
      icon: icon,
      tone: StatusTone.error,
      title: failureText(context, error),
      action: onRetry == null
          ? null
          : AppButton.secondary(
              label: context.l10n.retry,
              icon: LucideIcons.refreshCw,
              onPressed: onRetry,
              expand: false,
            ),
    );
  }
}

/// Пустое состояние: иконка в круге, заголовок, пояснение, действие.
class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    this.title,
    this.subtitle,
    this.icon = LucideIcons.inbox,
    this.tone = StatusTone.neutral,
    this.action,
  });

  final String? title;
  final String? subtitle;
  final IconData icon;
  final StatusTone tone;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: tone == StatusTone.neutral ? p.muted : tone.background(p),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 30,
                color: tone == StatusTone.neutral
                    ? p.textSecondary
                    : tone.foreground(p),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title ?? context.l10n.emptyTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: p.textSecondary,
                ),
              ),
            ],
            if (action != null) ...[const SizedBox(height: 24), action!],
          ],
        ),
      ),
    );
  }
}

/// Плашка «Нет сети. Данные от …» над закэшированными данными.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, required this.updatedAt});

  final DateTime updatedAt;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.MMMd(locale).add_Hm().format(updatedAt);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: p.warningSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.cloudOff, size: 18, color: p.warning),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.offlineBanner(date),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: p.text,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
