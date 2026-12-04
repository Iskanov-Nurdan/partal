import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/ui.dart';
import '../domain/grades.dart';

extension GradeTone on GradeEntry {
  /// Нет допуска — красный, иначе цвет по оценке портала.
  StatusTone get tone => !admitted
      ? StatusTone.error
      : switch (outcome) {
          GradeOutcome.passed => StatusTone.success,
          GradeOutcome.satisfactory => StatusTone.warning,
          GradeOutcome.failed => StatusTone.error,
          GradeOutcome.pending => StatusTone.neutral,
        };
}

/// Балл без лишних нулей: 27 → «27», 27.5 → «27,5».
String formatScore(BuildContext context, double v) {
  final s = v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
  return Localizations.localeOf(context).languageCode == 'en'
      ? s
      : s.replaceAll('.', ',');
}

/// Карточка предмета в зачётке (GradeCard): модули, экзамен, итог,
/// оценка портала и допуск.
class GradeCard extends StatelessWidget {
  const GradeCard({super.key, required this.entry});

  final GradeEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final e = entry;
    final tone = e.tone;
    final totalColor = e.total == null ? p.textSecondary : tone.foreground(p);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.subjectName, style: theme.textTheme.titleMedium),
                    if (e.examTypeName != null) ...[
                      const SizedBox(height: 4),
                      Text(e.examTypeName!, style: theme.textTheme.bodySmall),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    e.total == null ? '—' : formatScore(context, e.total!),
                    style: numberStyle(context, size: 26, color: totalColor),
                  ),
                  Text(l10n.totalScoreShort, style: theme.textTheme.bodySmall),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: gapped([
              Expanded(child: _ScoreCell(label: l10n.module1, value: e.mark1)),
              Expanded(child: _ScoreCell(label: l10n.module2, value: e.mark2)),
              Expanded(child: _ScoreCell(label: l10n.examScore, value: e.exam)),
            ], gap: 8, horizontal: true),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (!e.admitted)
                StatusBadge(
                  label: l10n.noAdmissionNb,
                  tone: StatusTone.error,
                  icon: LucideIcons.circleAlert,
                ),
              if (e.estimationName != null)
                StatusBadge(label: e.estimationName!, tone: e.outcome == GradeOutcome.pending ? StatusTone.neutral : tone)
              else if (e.admitted)
                StatusBadge(
                  label: l10n.noFinalGrade,
                  icon: LucideIcons.hourglass,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreCell extends StatelessWidget {
  const _ScoreCell({required this.label, required this.value});

  final String label;
  final double? value;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: p.backgroundSecondary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(color: p.textSecondary),
          ),
          const SizedBox(height: 2),
          Text(
            value == null ? '—' : formatScore(context, value!),
            style: theme.textTheme.titleSmall?.copyWith(
              color: value == null ? p.textSecondary : p.text,
            ),
          ),
        ],
      ),
    );
  }
}

/// Блок допуска к сессии. Если допуска нет — красная карточка с причиной
/// (текст портала как есть, список предметов) и разбивкой
/// «академический / по контракту».
class AdmissionCard extends StatelessWidget {
  const AdmissionCard({super.key, required this.admission, this.onContract});

  final Admission admission;
  final VoidCallback? onContract;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final a = admission;
    final ok = a.admitted;

    return AppCard(
      color: ok ? null : p.errorSoft,
      borderColor: ok ? null : p.error.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(
                icon: ok ? LucideIcons.shieldCheck : LucideIcons.shieldAlert,
                tone: ok ? StatusTone.success : StatusTone.error,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.admissionTitle, style: theme.textTheme.bodySmall),
                    Text(
                      ok ? l10n.admissionYes : l10n.admissionNo,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: ok ? p.text : p.error,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _AdmissionLine(label: l10n.admissionAcademic, ok: a.academic),
          const SizedBox(height: 8),
          _AdmissionLine(label: l10n.admissionContract, ok: a.contract),
          if (!ok && (a.message != null || a.debtSubjects.isNotEmpty)) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.admissionReason, style: theme.textTheme.bodySmall),
                  if (a.message != null) ...[
                    const SizedBox(height: 4),
                    Text(a.message!, style: theme.textTheme.bodyMedium),
                  ],
                  if (a.debtSubjects.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    for (final s in a.debtSubjects)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('•  ', style: theme.textTheme.bodyMedium),
                            Expanded(
                              child: Text(
                                s,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ],
          if (!a.contract && onContract != null) ...[
            const SizedBox(height: 12),
            AppButton.secondary(
              label: l10n.openContract,
              icon: LucideIcons.wallet,
              onPressed: onContract,
            ),
          ],
        ],
      ),
    );
  }
}

class _AdmissionLine extends StatelessWidget {
  const _AdmissionLine({required this.label, required this.ok});

  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        StatusBadge(
          label: ok ? l10n.admissionOpen : l10n.admissionClosed,
          tone: ok ? StatusTone.success : StatusTone.error,
          icon: ok ? LucideIcons.check : LucideIcons.x,
          dense: true,
        ),
      ],
    );
  }
}
