import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/launch.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../data/elearning_data.dart';

/// Эл. обучение: предметы текущего семестра.
class ElearningScreen extends ConsumerWidget {
  const ElearningScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final async = ref.watch(subjectsProvider);
    return AppPage(
      title: l10n.elearningTitle,
      onRefresh: () => ref.refresh(subjectsProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(subjectsProvider),
        skeleton: const ListSkeleton(itemHeight: 76, count: 6),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.bookOpen, title: l10n.noDisciplines),
        builder: (list) => [
          for (final s in list)
            AppCard(
              onTap: () => context.push(Routes.subjectMaterials(s.id, s.subjectName)),
              child: Row(
                children: [
                  const IconTile(icon: LucideIcons.bookOpen),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.subjectName, style: theme.textTheme.titleSmall),
                        const SizedBox(height: 2),
                        Text(
                          [
                            s.teacherFio,
                            if (s.materialsCount != null)
                              l10n.materialsCount(s.materialsCount!),
                          ].nonNulls.join(' · '),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    LucideIcons.chevronRight,
                    size: 20,
                    color: AppPalette.of(context).textSecondary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Материалы и файлы предмета.
class SubjectMaterialsScreen extends ConsumerWidget {
  const SubjectMaterialsScreen({
    super.key,
    required this.subjectId,
    required this.title,
  });

  final String subjectId;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final async = ref.watch(materialsProvider(subjectId));
    return AppPage(
      title: title,
      onRefresh: () => ref.refresh(materialsProvider(subjectId).future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(materialsProvider(subjectId)),
        skeleton: const ListSkeleton(itemHeight: 72, count: 4),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(
          icon: LucideIcons.folderOpen,
          title: l10n.noMaterials,
          subtitle: l10n.noMaterialsHint,
        ),
        builder: (list) => [
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
            child: Column(
              children: [
                for (final (i, m) in list.indexed) ...[
                  if (i > 0) const AppDivider(indent: 54),
                  MaterialTile(material: m),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Строка файла: тип, название, размер и дата, кнопка скачивания.
class MaterialTile extends StatelessWidget {
  const MaterialTile({super.key, required this.material});

  final MaterialDto material;

  static IconData iconFor(String? type) => switch (type) {
    'pdf' || 'doc' || 'docx' || 'txt' => LucideIcons.fileText,
    'ppt' || 'pptx' => LucideIcons.presentation,
    'xls' || 'xlsx' => LucideIcons.fileSpreadsheet,
    'zip' || 'rar' => LucideIcons.fileArchive,
    'video' || 'mp4' => LucideIcons.fileVideo,
    'image' || 'jpg' || 'png' => LucideIcons.fileImage,
    'link' => LucideIcons.link,
    _ => LucideIcons.file,
  };

  static String sizeLabel(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).round()} KB';
    return '${(bytes / 1024 / 1024).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final m = material;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final meta = [
      m.fileType?.toUpperCase(),
      if (m.fileSize != null) sizeLabel(m.fileSize!),
      if (m.addedAt != null) DateFormat.yMMMd(locale).format(m.addedAt!),
    ].nonNulls.join(' · ');

    void open() {
      final url = m.url;
      if (url == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.fileUnavailable)),
        );
        return;
      }
      openExternal(context, Uri.parse(url));
    }

    return InkWell(
      onTap: open,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            IconTile(icon: iconFor(m.fileType), tone: StatusTone.neutral, size: 40),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                  if (meta.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(meta, style: theme.textTheme.bodySmall),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.download,
              onPressed: open,
              icon: Icon(LucideIcons.download, size: 20, color: p.accent),
            ),
          ],
        ),
      ),
    );
  }
}

/// Тесты: доступные, предстоящие и пройденные сеансы.
class TestsScreen extends ConsumerWidget {
  const TestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final async = ref.watch(testsProvider);
    return AppPage(
      title: l10n.testsTitle,
      onRefresh: () => ref.refresh(testsProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(testsProvider),
        skeleton: const ListSkeleton(itemHeight: 160, count: 3),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.clipboardCheck, title: l10n.noTests),
        builder: (list) {
          int order(TestSessionDto t) => TestStatus.parse(t.status).index;
          final sorted = [...list]..sort((a, b) => order(a).compareTo(order(b)));
          return [for (final t in sorted) _TestCard(test: t)];
        },
      ),
    );
  }
}

class _TestCard extends StatelessWidget {
  const _TestCard({required this.test});

  final TestSessionDto test;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final t = test;
    final status = TestStatus.parse(t.status);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final fmt = DateFormat.MMMd(locale).add_Hm();
    String? period;
    if (t.startAt != null && t.endAt != null) {
      period = '${fmt.format(t.startAt!)} – ${fmt.format(t.endAt!)}';
    }

    final (label, tone) = switch (status) {
      TestStatus.available => (l10n.testAvailable, StatusTone.success),
      TestStatus.upcoming => (l10n.testUpcoming, StatusTone.warning),
      TestStatus.finished => (l10n.testFinished, StatusTone.neutral),
    };

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusBadge(label: label, tone: tone, dense: true),
              const Spacer(),
              if (t.score != null && t.maxScore != null)
                Text(
                  '${t.score!.round()} / ${t.maxScore!.round()}',
                  style: numberStyle(context, size: 18, color: p.success),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(t.title, style: theme.textTheme.titleMedium),
          if (t.subjectName != null) ...[
            const SizedBox(height: 2),
            Text(t.subjectName!, style: theme.textTheme.bodyMedium?.copyWith(color: p.textSecondary)),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              if (period != null) _Meta(LucideIcons.calendarClock, period),
              if (t.durationMinutes != null)
                _Meta(LucideIcons.timer, l10n.minutesShort(t.durationMinutes!)),
              if (t.questionsCount != null)
                _Meta(LucideIcons.listChecks, l10n.questionsCount(t.questionsCount!)),
            ],
          ),
          if (status == TestStatus.available) ...[
            const SizedBox(height: 14),
            AppButton(
              label: l10n.openOnPortal,
              icon: LucideIcons.externalLink,
              onPressed: () => openExternal(context, Uri.parse(kPortalUrl)),
            ),
            const SizedBox(height: 8),
            Text(l10n.testOnPortalHint, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: p.textSecondary),
        const SizedBox(width: 5),
        Flexible(child: Text(text, style: Theme.of(context).textTheme.bodySmall)),
      ],
    );
  }
}

/// Мои эл. ресурсы (преподаватель): материалы по предметам.
class ResourcesScreen extends ConsumerWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final async = ref.watch(resourcesProvider);
    return AppPage(
      title: l10n.resourcesTitle,
      onRefresh: () => ref.refresh(resourcesProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(resourcesProvider),
        skeleton: const ListSkeleton(itemHeight: 180, count: 2),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.folderOpen, title: l10n.noMaterials),
        gap: 20,
        builder: (groups) => [
          for (final g in groups)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(title: g.subjectName, padding: const EdgeInsets.only(bottom: 10)),
                if (g.items.isEmpty)
                  Text(l10n.noMaterials, style: Theme.of(context).textTheme.bodySmall)
                else
                  AppCard(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
                    child: Column(
                      children: [
                        for (final (i, m) in g.items.indexed) ...[
                          if (i > 0) const AppDivider(indent: 54),
                          MaterialTile(material: m),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
