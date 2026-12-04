import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/json.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../data/announcements_data.dart';

/// «Сегодня, 14:30» / «Вчера, 09:10» / «28 нояб.».
String relativeDate(BuildContext context, DateTime d) {
  final l10n = context.l10n;
  final locale = Localizations.localeOf(context).toLanguageTag();
  final now = DateTime.now();
  final time = DateFormat.Hm(locale).format(d);
  if (isSameDay(d, now)) return '${l10n.today}, $time';
  if (isSameDay(d, now.subtract(const Duration(days: 1)))) {
    return '${l10n.yesterday}, $time';
  }
  return d.year == now.year
      ? DateFormat.MMMd(locale).format(d)
      : DateFormat.yMMMd(locale).format(d);
}

/// Лента объявлений с подгрузкой при прокрутке.
class AnnouncementsScreen extends ConsumerStatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  ConsumerState<AnnouncementsScreen> createState() =>
      _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends ConsumerState<AnnouncementsScreen> {
  bool _loadingMore = false;
  Object? _moreError;

  Future<void> _loadMore() async {
    if (_loadingMore) return;
    setState(() {
      _loadingMore = true;
      _moreError = null;
    });
    try {
      await ref.read(adsProvider.notifier).loadMore();
    } catch (e) {
      if (mounted) setState(() => _moreError = e);
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final async = ref.watch(adsProvider);
    final isTeacher = ref.watch(currentUserProvider)?.isTeacher ?? false;

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.axis == Axis.vertical &&
            n.metrics.extentAfter < 400 &&
            _moreError == null) {
          _loadMore();
        }
        return false;
      },
      child: AppPage(
        title: l10n.newsTitle,
        onRefresh: () => ref.refresh(adsProvider.future),
        slivers: asyncSlivers(
          context,
          async,
          onRetry: () => ref.invalidate(adsProvider),
          skeleton: const ListSkeleton(itemHeight: 150),
          isEmpty: (f) => f.items.isEmpty,
          empty: EmptyView(icon: LucideIcons.megaphone, title: l10n.noAnnouncements),
          builder: (feed) => [
            for (final ad in feed.items)
              AnnouncementCard(
                ad: ad,
                onTap: () => context.push(Routes.announcement(ad.id, teacher: isTeacher)),
              ),
            if (feed.hasMore)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: _moreError != null
                      ? Column(
                          children: [
                            Text(
                              failureText(context, _moreError!),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            AppButton.text(label: l10n.retry, onPressed: _loadMore),
                          ],
                        )
                      : const SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2.4),
                        ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Карточка объявления (AnnouncementCard). Важные — с бейджем и рамкой.
class AnnouncementCard extends StatelessWidget {
  const AnnouncementCard({
    super.key,
    required this.ad,
    this.onTap,
    this.maxLines = 4,
  });

  final AdDto ad;
  final VoidCallback? onTap;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    return AppCard(
      onTap: onTap,
      borderColor: ad.isImportant ? p.warning.withValues(alpha: 0.5) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (ad.isImportant) ...[
                StatusBadge(
                  label: l10n.important,
                  tone: StatusTone.warning,
                  icon: LucideIcons.pin,
                  dense: true,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  relativeDate(context, ad.adDateTime),
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            ad.adText,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(color: p.text),
          ),
          if (ad.fromFio != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(LucideIcons.userRound, size: 15, color: p.textSecondary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    ad.fromFio!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Полный текст объявления.
class AnnouncementDetailScreen extends ConsumerWidget {
  const AnnouncementDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final ad = ref.watch(adsProvider).value?.data.byId(id);

    return AppPage(
      title: l10n.announcement,
      slivers: [
        if (ad == null)
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyView(icon: LucideIcons.megaphone, title: l10n.notFound),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
            sliver: SliverList.list(
              children: [
                if (ad.isImportant) ...[
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge(
                      label: l10n.important,
                      tone: StatusTone.warning,
                      icon: LucideIcons.pin,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  children: [
                    AppAvatar(initials: initialsOf(ad.fromFio ?? '?')),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ad.fromFio ?? '—', style: theme.textTheme.titleSmall),
                          Text(
                            DateFormat.yMMMMd(locale).add_Hm().format(ad.adDateTime),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const AppDivider(),
                const SizedBox(height: 20),
                SelectableText(
                  ad.adText,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: p.text,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
