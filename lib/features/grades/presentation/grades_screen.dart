import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../data/grades_data.dart';
import '../domain/grades.dart';
import 'grade_widgets.dart';

/// Успеваемость: зачётка по семестрам (get-el-book).
class GradesScreen extends ConsumerWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final semestersAsync = ref.watch(studentSemestersProvider);
    final semesters = semestersAsync.value?.data ?? const <Semester>[];
    final selected =
        ref.watch(selectedSemesterProvider) ??
        semesters.where((s) => s.isCurrent).firstOrNull ??
        semesters.firstOrNull;

    final bookAsync = selected == null
        ? null
        : ref.watch(gradebookProvider(selected.id));

    Future<void> refresh() async {
      ref.invalidate(studentSemestersProvider);
      if (selected != null) ref.invalidate(gradebookProvider(selected.id));
      await ref.read(studentSemestersProvider.future);
    }

    List<Widget> body;
    if (bookAsync != null) {
      body = asyncSlivers(
        context,
        bookAsync,
        onRetry: () => ref.invalidate(gradebookProvider(selected!.id)),
        skeleton: const ListSkeleton(header: 96, itemHeight: 150, count: 3),
        isEmpty: (b) => b.items.isEmpty,
        empty: EmptyView(
          icon: LucideIcons.bookOpen,
          title: l10n.noDisciplines,
        ),
        builder: (b) => [
          _Summary(book: b),
          const SizedBox(height: 4),
          for (final e in b.items) GradeCard(entry: e),
        ],
      );
    } else if (semestersAsync.hasError) {
      body = [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            error: semestersAsync.error!,
            onRetry: () => ref.invalidate(studentSemestersProvider),
          ),
        ),
      ];
    } else if (semestersAsync.hasValue) {
      body = [
        SliverFillRemaining(
          hasScrollBody: false,
          child: EmptyView(icon: LucideIcons.calendarX, title: l10n.noSemesters),
        ),
      ];
    } else {
      body = const [
        SliverToBoxAdapter(
          child: ListSkeleton(header: 96, itemHeight: 150, count: 3),
        ),
      ];
    }

    return AppPage(
      title: l10n.gradesTitle,
      onRefresh: refresh,
      pinned: semesters.isEmpty
          ? null
          : ChoiceStrip<Semester>(
              items: semesters,
              selected: selected,
              label: (s) => s.name,
              onSelected: ref.read(selectedSemesterProvider.notifier).select,
            ),
      slivers: body,
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.book});

  final Gradebook book;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = AppPalette.of(context);
    final avg = book.averageTotal;
    return AppCard(
      color: p.backgroundSecondary,
      borderColor: Colors.transparent,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _Stat(
              value: avg == null ? '—' : formatScore(context, (avg * 10).roundToDouble() / 10),
              label: l10n.averageTotal,
            ),
          ),
          Container(width: 1, height: 40, color: p.border),
          Expanded(
            child: _Stat(
              value: '${book.finished.length}/${book.items.length}',
              label: l10n.finalsSet,
            ),
          ),
          Container(width: 1, height: 40, color: p.border),
          Expanded(
            child: _Stat(
              value: '${book.notAdmittedCount}',
              label: l10n.noAdmissionShort,
              color: book.notAdmittedCount > 0 ? p.error : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, this.color});

  final String value;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(value, style: numberStyle(context, size: 22, color: color)),
      ),
      const SizedBox(height: 4),
      Text(
        label,
        textAlign: TextAlign.center,
        maxLines: 2,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  );
}
