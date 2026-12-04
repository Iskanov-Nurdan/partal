import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../../announcements/presentation/announcements_screen.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../data/messages_data.dart';

/// Входящие сообщения.
class MessagesScreen extends ConsumerWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final async = ref.watch(messagesProvider);
    final seen = ref.watch(seenMessagesProvider);
    final isTeacher = ref.watch(currentUserProvider)?.isTeacher ?? false;

    return AppPage(
      title: l10n.messagesTitle,
      onRefresh: () => ref.refresh(messagesProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(messagesProvider),
        skeleton: const ListSkeleton(itemHeight: 76, count: 5),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(
          icon: LucideIcons.messageCircle,
          title: l10n.noMessages,
        ),
        gap: 0,
        builder: (list) => [
          for (final (i, m) in list.indexed) ...[
            if (i > 0) const AppDivider(indent: 60),
            _MessageRow(
              message: m,
              unread: !m.isRead && !seen.contains(m.id),
              onTap: () => context.push(Routes.message(m.id, teacher: isTeacher)),
            ),
          ],
        ],
      ),
    );
  }
}

class _MessageRow extends StatelessWidget {
  const _MessageRow({
    required this.message,
    required this.unread,
    required this.onTap,
  });

  final MessageDto message;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final m = message;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppAvatar(initials: initialsOf(m.fromFio)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          m.fromFio,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        relativeDate(context, m.sentAt),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: unread ? p.accent : null,
                        ),
                      ),
                    ],
                  ),
                  if (m.subject != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      m.subject!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: p.text,
                        fontWeight: unread ? FontWeight.w600 : null,
                      ),
                    ),
                  ],
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          m.text,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      if (unread) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: p.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Сообщение целиком. Открытие отмечает его прочитанным на устройстве.
class MessageDetailScreen extends ConsumerStatefulWidget {
  const MessageDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<MessageDetailScreen> createState() =>
      _MessageDetailScreenState();
}

class _MessageDetailScreenState extends ConsumerState<MessageDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(seenMessagesProvider.notifier).markSeen(widget.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final m = ref
        .watch(messagesProvider)
        .value
        ?.data
        .where((m) => m.id == widget.id)
        .firstOrNull;

    return AppPage(
      title: m?.subject ?? l10n.message,
      slivers: [
        if (m == null)
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyView(icon: LucideIcons.messageCircle, title: l10n.notFound),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
            sliver: SliverList.list(
              children: [
                Row(
                  children: [
                    AppAvatar(initials: initialsOf(m.fromFio), size: 48),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m.fromFio, style: theme.textTheme.titleSmall),
                          Text(
                            [
                              m.fromInfo,
                              DateFormat.yMMMMd(locale).add_Hm().format(m.sentAt),
                            ].nonNulls.join(' · '),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                AppCard(
                  color: p.backgroundSecondary,
                  borderColor: Colors.transparent,
                  child: SelectableText(
                    m.text,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                ),
                const SizedBox(height: 16),
                Text(l10n.replyOnPortalHint, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
      ],
    );
  }
}
