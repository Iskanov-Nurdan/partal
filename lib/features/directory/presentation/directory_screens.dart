import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/utils/launch.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/ui.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../data/directory_data.dart';

/// Мои преподаватели: ФИО, предметы, форма контроля, контакты.
class TeachersScreen extends ConsumerWidget {
  const TeachersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final async = ref.watch(teachersProvider);
    return AppPage(
      title: l10n.teachersTitle,
      onRefresh: () => ref.refresh(teachersProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(teachersProvider),
        skeleton: const ListSkeleton(itemHeight: 150),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.usersRound, title: l10n.noTeachers),
        builder: (list) => [for (final t in list) _TeacherCard(t)],
      ),
    );
  }
}

class _TeacherCard extends StatelessWidget {
  const _TeacherCard(this.t);

  final TeacherCard t;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAvatar(initials: initialsOf(t.fio), size: 48),
              const SizedBox(width: 14),
              Expanded(child: Text(t.fio, style: theme.textTheme.titleMedium)),
            ],
          ),
          const SizedBox(height: 14),
          for (final s in t.subjects)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(LucideIcons.bookOpen, size: 16, color: p.textSecondary),
                  const SizedBox(width: 10),
                  Expanded(child: Text(s.name, style: theme.textTheme.bodyMedium)),
                  if (s.examType != null) ...[
                    const SizedBox(width: 8),
                    StatusBadge(label: s.examType!, dense: true),
                  ],
                ],
              ),
            ),
          if (t.email != null || t.phone != null) ...[
            const SizedBox(height: 6),
            Row(
              children: gapped([
                if (t.phone != null)
                  Expanded(
                    child: AppButton.secondary(
                      label: l10n.call,
                      icon: LucideIcons.phone,
                      onPressed: () => openExternal(context, telUri(t.phone!)),
                    ),
                  ),
                if (t.email != null)
                  Expanded(
                    child: AppButton.secondary(
                      label: l10n.writeEmail,
                      icon: LucideIcons.mail,
                      onPressed: () => openExternal(context, mailUri(t.email!)),
                    ),
                  ),
              ], gap: 10, horizontal: true),
            ),
            if (t.email != null) ...[
              const SizedBox(height: 8),
              Text(t.email!, style: theme.textTheme.bodySmall),
            ],
          ],
        ],
      ),
    );
  }
}

/// Моя группа: одногруппники.
class GroupScreen extends ConsumerWidget {
  const GroupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final user = ref.watch(currentUserProvider);
    final async = ref.watch(groupmatesProvider);
    return AppPage(
      title: user?.groupName ?? l10n.groupTitle,
      onRefresh: () => ref.refresh(groupmatesProvider.future),
      slivers: asyncSlivers(
        context,
        async,
        onRetry: () => ref.invalidate(groupmatesProvider),
        skeleton: const ListSkeleton(itemHeight: 64, count: 8),
        isEmpty: (l) => l.isEmpty,
        empty: EmptyView(icon: LucideIcons.usersRound, title: l10n.noClassmates),
        gap: 0,
        builder: (list) => [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              l10n.studentsCount(list.length),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppPalette.of(context).textSecondary,
              ),
            ),
          ),
          for (final (i, s) in list.indexed) ...[
            if (i > 0) const AppDivider(indent: 60),
            _ClassmateRow(
              student: s,
              isMe: s.studentFio == user?.fullName,
            ),
          ],
        ],
      ),
    );
  }
}

class _ClassmateRow extends StatelessWidget {
  const _ClassmateRow({required this.student, required this.isMe});

  final ClassmateDto student;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final s = student;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          AppAvatar(initials: initialsOf(s.studentFio), imageUrl: s.photoUrl),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.studentFio, style: theme.textTheme.bodyLarge),
                if (isMe)
                  Text(l10n.thisIsYou, style: theme.textTheme.bodySmall)
                else if (s.email != null)
                  Text(s.email!, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          if (!isMe && s.phone != null)
            IconButton(
              tooltip: l10n.call,
              icon: const Icon(LucideIcons.phone, size: 20),
              onPressed: () => openExternal(context, telUri(s.phone!)),
            ),
          if (!isMe && s.email != null)
            IconButton(
              tooltip: l10n.writeEmail,
              icon: const Icon(LucideIcons.mail, size: 20),
              onPressed: () => openExternal(context, mailUri(s.email!)),
            ),
        ],
      ),
    );
  }
}
