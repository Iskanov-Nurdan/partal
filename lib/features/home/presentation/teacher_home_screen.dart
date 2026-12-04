import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/ui.dart';
import '../../announcements/data/announcements_data.dart';
import '../../messages/data/messages_data.dart';
import '../../schedule/data/schedule_data.dart';
import 'home_widgets.dart';
import 'student_home_screen.dart';

/// Главная преподавателя: ближайшая пара, непрочитанные сообщения,
/// разделы, ссылки на портал и объявления.
class TeacherHomeScreen extends ConsumerWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final unread = ref.watch(unreadMessagesProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: p.accent,
          backgroundColor: p.card,
          onRefresh: () async {
            ref
              ..invalidate(scheduleProvider)
              ..invalidate(adsProvider)
              ..invalidate(messagesProvider);
            try {
              await ref.read(scheduleProvider.future);
            } catch (_) {
              // Ошибку покажет сама секция
            }
          },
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
                    SectionHeader(
                      title: l10n.messagesTitle,
                      action: l10n.all,
                      onAction: () => context.push(Routes.messages(teacher: true)),
                    ),
                    AsyncSection(
                      value: ref.watch(messagesProvider),
                      onRetry: () => ref.invalidate(messagesProvider),
                      skeletonHeight: 90,
                      builder: (list) {
                        final latest = list.firstOrNull;
                        return AppCard(
                          onTap: () => context.push(Routes.messages(teacher: true)),
                          child: Row(
                            children: [
                              IconTile(
                                icon: LucideIcons.messageCircle,
                                tone: unread > 0 ? StatusTone.accent : StatusTone.neutral,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      unread > 0 ? l10n.unreadCount(unread) : l10n.noUnread,
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    if (latest != null) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        '${latest.fromFio}: ${latest.subject ?? latest.text}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              if (unread > 0) CountBadge(count: unread),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.section),
                    SectionHeader(title: l10n.services),
                    ServiceGrid(
                      children: [
                        ServiceTile(
                          icon: LucideIcons.notebookTabs,
                          label: l10n.navJournal,
                          onTap: () => context.go(Routes.teacherJournal),
                        ),
                        ServiceTile(
                          icon: LucideIcons.userCheck,
                          label: l10n.otrabotkiTitle,
                          onTap: () => context.push(Routes.otrabotki),
                        ),
                        ServiceTile(
                          icon: LucideIcons.folderOpen,
                          label: l10n.resourcesTitle,
                          onTap: () => context.push(Routes.resources),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.section),
                    SectionHeader(title: l10n.onPortal),
                    ServiceGrid(
                      maxColumns: 2,
                      children: [
                        ServiceTile(
                          icon: LucideIcons.badgeCheck,
                          label: l10n.portalAttestation,
                          onTap: () => context.push(Routes.attestation),
                        ),
                        ServiceTile(
                          icon: LucideIcons.flaskConical,
                          label: l10n.portalScience,
                          onTap: () => context.push(Routes.science),
                        ),
                        ServiceTile(
                          icon: LucideIcons.clipboardList,
                          label: l10n.portalTests,
                          onTap: () => context.push(Routes.myTests),
                        ),
                        ServiceTile(
                          icon: LucideIcons.chartColumn,
                          label: l10n.portalReports,
                          onTap: () => context.push(Routes.reports),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.section),
                    const LatestAnnouncements(teacher: true),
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
