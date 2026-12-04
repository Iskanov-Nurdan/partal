import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/ui.dart';
import '../data/contract_data.dart';

/// Сумма в сомах: «68 000 сом».
String money(BuildContext context, double v) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return '${NumberFormat.decimalPattern(locale).format(v.round())} ${context.l10n.currencySom}';
}

/// Контракт: сумма, оплачено, остаток и история платежей.
class ContractScreen extends ConsumerWidget {
  const ContractScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final async = ref.watch(contractProvider);

    return AppPage(
      title: l10n.contractTitle,
      onRefresh: () => ref.refresh(contractProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(contractProvider),
        skeleton: const ListSkeleton(header: 220, itemHeight: 72, count: 2),
        builder: (c) => [
          ContractSummaryCard(contract: c),
          const SizedBox(height: 16),
          SectionHeader(title: l10n.paymentHistory),
          if (c.history.isEmpty)
            Text(l10n.noPayments, style: theme.textTheme.bodyMedium)
          else
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
              child: Column(
                children: [
                  for (final (i, pay) in c.history.indexed) ...[
                    if (i > 0) const AppDivider(),
                    _PaymentRow(payment: pay, locale: locale),
                  ],
                ],
              ),
            ),
          const SizedBox(height: 8),
          Text(l10n.contractNote, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// Сводка контракта с прогрессом оплаты. На главной — компактная версия.
class ContractSummaryCard extends StatelessWidget {
  const ContractSummaryCard({
    super.key,
    required this.contract,
    this.compact = false,
    this.onTap,
  });

  final ContractDto contract;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final c = contract;
    final remainingColor = c.isPaid ? p.success : p.text;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  c.isPaid ? l10n.contractPaid : l10n.contractRemaining,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: p.textSecondary,
                  ),
                ),
              ),
              if (c.isPaid)
                StatusBadge(
                  label: l10n.paidInFull,
                  tone: StatusTone.success,
                  icon: LucideIcons.check,
                  dense: true,
                )
              else if (onTap != null)
                Icon(LucideIcons.chevronRight, size: 20, color: p.textSecondary),
            ],
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              money(context, c.isPaid ? c.paySum : c.ostatok),
              style: numberStyle(
                context,
                size: compact ? 26 : 32,
                color: remainingColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppProgressBar(
            value: c.paidRatio,
            color: c.isPaid ? p.success : p.accent,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.paidPercent((c.paidRatio * 100).round()),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _Amount(label: l10n.contractSum, value: money(context, c.contractSum)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Amount(label: l10n.contractPaidSum, value: money(context, c.paySum)),
              ),
            ],
          ),
          if (!compact && (c.contractNumber != null || c.academicYear != null)) ...[
            const SizedBox(height: 16),
            const AppDivider(),
            const SizedBox(height: 12),
            Text(
              [c.contractNumber, c.academicYear].nonNulls.join(' · '),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _Amount extends StatelessWidget {
  const _Amount({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodySmall),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(value, style: theme.textTheme.titleSmall),
        ),
      ],
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.payment, required this.locale});

  final PaymentDto payment;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          const IconTile(icon: LucideIcons.receipt, tone: StatusTone.success, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  payment.purpose ?? context.l10n.payment,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    DateFormat.yMMMd(locale).format(payment.date),
                    payment.docNumber,
                  ].nonNulls.join(' · '),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '+${money(context, payment.sum)}',
            style: theme.textTheme.titleSmall?.copyWith(
              color: AppPalette.of(context).success,
            ),
          ),
        ],
      ),
    );
  }
}
