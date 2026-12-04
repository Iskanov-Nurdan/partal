import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/ui.dart';
import '../../announcements/data/announcements_data.dart';
import '../../announcements/presentation/announcements_screen.dart';
import '../../contract/data/contract_data.dart';
import '../../contract/presentation/contract_screen.dart';
import '../../grades/data/grades_data.dart';
import '../../grades/domain/grades.dart';
import '../../grades/presentation/grade_widgets.dart';
import '../../messages/data/messages_data.dart';
import '../../schedule/data/schedule_data.dart';
import 'home_widgets.dart';

/// Главная студента: ближайшая пара, допуск, успеваемость, контракт,
/// сервисы и последние объявления.
class StudentHomeScreen extends ConsumerWidget {
  const StudentHomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(scheduleProvider)
      ..invalidate(admissionProvider)
      ..invalidate(studentSemestersProvider)
      ..invalidate(contractProvider)
      ..invalidate(adsProvider)
      ..invalidate(messagesProvider);
    try {
      await Future.wait([
        ref.read(scheduleProvider.future),
        ref.read(admissionProvider.future),
      ]);
    } catch (_) {
      // Ошибки покажут сами секции
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final p = AppPalette.of(context);
    final unread = ref.watch(unreadMessagesProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: p.accent,
          backgroundColor: p.card,
          onRefresh: () => _refresh(ref),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              const HomeHeader(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),
                    const NextLessonSection(),
                    const SizedBox(height: AppSpacing.section),
                    SectionHeader(title: l10n.session),
                    AsyncSection(
                      value: ref.watch(admissionProvider),
                      onRetry: () => ref.invalidate(admissionProvider),
                      skeletonHeight: 150,
                      builder: (a) => AdmissionCard(
                        admission: a,
                        onContract: () => context.push(Routes.contract),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.section),
                    SectionHeader(
                      title: l10n.academicPerformance,
                      action: l10n.openGradebook,
                      onAction: () => context.go(Routes.studentGrades),
                    ),
                    AsyncSection(
                      value: ref.watch(currentGradebookProvider),
                      onRetry: () => ref.invalidate(studentSemestersProvider),
                      skeletonHeight: 110,
                      builder: (b) => _PerformanceCard(
                        book: b,
                        onTap: () => context.go(Routes.studentGrades),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.section),
                    SectionHeader(
                      title: l10n.contractTitle,
                      action: l10n.details,
                      onAction: () => context.push(Routes.contract),
                    ),
                    AsyncSection(
                      value: ref.watch(contractProvider),
                      onRetry: () => ref.invalidate(contractProvider),
                      skeletonHeight: 200,
                      builder: (c) => ContractSummaryCard(
                        contract: c,
                        compact: true,
                        onTap: () => context.push(Routes.contract),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.section),
                    SectionHeader(title: l10n.services),
                    ServiceGrid(
                      children: [
                        ServiceTile(
                          icon: LucideIcons.bookOpen,
                          label: l10n.elearningTitle,
                          onTap: () => context.push(Routes.elearning),
                        ),
                        ServiceTile(
                          icon: LucideIcons.clipboardCheck,
                          label: l10n.testsTitle,
                          onTap: () => context.push(Routes.tests),
                        ),
                        ServiceTile(
                          icon: LucideIcons.messageCircle,
                          label: l10n.messagesTitle,
                          badge: unread,
                          onTap: () => context.push(Routes.messages(teacher: false)),
                        ),
                        ServiceTile(
                          icon: LucideIcons.graduationCap,
                          label: l10n.teachersTitle,
                          onTap: () => context.push(Routes.teachers),
                        ),
                        ServiceTile(
                          icon: LucideIcons.usersRound,
                          label: l10n.groupTitle,
                          onTap: () => context.push(Routes.group),
                        ),
                        ServiceTile(
                          icon: LucideIcons.wallet,
                          label: l10n.contractTitle,
                          onTap: () => context.push(Routes.contract),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.section),
                    const LatestAnnouncements(teacher: false),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PerformanceCard extends StatelessWidget {
  const _PerformanceCard({required this.book, required this.onTap});

  final Gradebook book;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final avg = book.averageTotal;
    final m1 = book.items.where((e) => e.mark1 != null).length;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  avg != null ? l10n.averageTotal : l10n.semesterInProgress,
                  style: theme.textTheme.bodyMedium?.copyWith(color: p.textSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  avg != null
                      ? formatScore(context, (avg * 10).roundToDouble() / 10)
                      : l10n.modulesSet(m1, book.items.length),
                  style: numberStyle(context, size: avg != null ? 30 : 20),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.subjectsCount(book.items.length),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (book.notAdmittedCount > 0)
            StatusBadge(
              label: l10n.noAdmissionCount(book.notAdmittedCount),
              tone: StatusTone.error,
              icon: LucideIcons.circleAlert,
            )
          else
            Icon(LucideIcons.chevronRight, color: p.textSecondary),
        ],
      ),
    );
  }
}

/// Последние объявления (3 шт.) со ссылкой на ленту.
class LatestAnnouncements extends ConsumerWidget {
  const LatestAnnouncements({super.key, required this.teacher});

  final bool teacher;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: l10n.latestNews,
          action: l10n.all,
          onAction: () => context.go(teacher ? Routes.teacherNews : Routes.studentNews),
        ),
        AsyncSection(
          value: ref.watch(adsProvider),
          onRetry: () => ref.invalidate(adsProvider),
          skeletonHeight: 260,
          builder: (feed) => feed.items.isEmpty
              ? Text(l10n.noAnnouncements, style: Theme.of(context).textTheme.bodyMedium)
              : Column(
                  children: gapped([
                    for (final ad in feed.items.take(3))
                      AnnouncementCard(
                        ad: ad,
                        maxLines: 3,
                        onTap: () => context.push(Routes.announcement(ad.id, teacher: teacher)),
                      ),
                  ]),
                ),
        ),
      ],
    );
  }
}
