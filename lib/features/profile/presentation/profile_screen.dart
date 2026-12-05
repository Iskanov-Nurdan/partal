import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/router/routes.dart';
import '../../../core/settings/settings_providers.dart';
import '../../../core/utils/launch.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/ui.dart';
import '../../auth/domain/app_user.dart';
import '../../auth/presentation/providers/auth_controller.dart';

/// Профиль: фото и данные, сервисы, язык, тема, смена пароля, выход.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider);
    if (user == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final locale = ref.watch(localeProvider);
    final mode = ref.watch(themeModeProvider);
    final photo = ref.watch(userPhotoProvider).value;

    final subtitle = user.isTeacher
        ? [user.position ?? l10n.roleTeacher, user.departmentName].nonNulls.join(' · ')
        : [l10n.roleStudent, user.groupName].nonNulls.join(' · ');

    return AppPage(
      title: l10n.navProfile,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
          sliver: SliverList.list(
            children: [
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    AppAvatar(
                      initials: initialsOf(user.fullName),
                      imageUrl: photo?.url,
                      headers: photo?.headers,
                      size: 68,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.fullName, style: theme.textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: p.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.section),
              SectionHeader(title: l10n.personalData),
              _PersonalData(user: user),
              if (!user.isTeacher) ...[
                // Сервисы студента (раньше были на главной)
                const SizedBox(height: AppSpacing.section),
                SectionHeader(title: l10n.services),
                MenuRow(
                  icon: LucideIcons.wallet,
                  title: l10n.contractTitle,
                  onTap: () => context.push(Routes.contract),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.bookOpen,
                  title: l10n.elearningTitle,
                  onTap: () => context.push(Routes.elearning),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.clipboardCheck,
                  title: l10n.testsTitle,
                  onTap: () => context.push(Routes.tests),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.graduationCap,
                  title: l10n.teachersTitle,
                  onTap: () => context.push(Routes.teachers),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.usersRound,
                  title: l10n.groupTitle,
                  onTap: () => context.push(Routes.group),
                ),
              ] else ...[
                // Сервисы преподавателя (раньше были на главной)
                const SizedBox(height: AppSpacing.section),
                SectionHeader(title: l10n.services),
                MenuRow(
                  icon: LucideIcons.userCheck,
                  title: l10n.otrabotkiTitle,
                  onTap: () => context.push(Routes.otrabotki),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.folderOpen,
                  title: l10n.resourcesTitle,
                  onTap: () => context.push(Routes.resources),
                ),
                const SizedBox(height: AppSpacing.section),
                SectionHeader(title: l10n.onPortal),
                MenuRow(
                  icon: LucideIcons.badgeCheck,
                  title: l10n.portalAttestation,
                  onTap: () => context.push(Routes.attestation),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.flaskConical,
                  title: l10n.portalScience,
                  onTap: () => context.push(Routes.science),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.clipboardList,
                  title: l10n.portalTests,
                  onTap: () => context.push(Routes.myTests),
                ),
                const AppDivider(indent: 38),
                MenuRow(
                  icon: LucideIcons.chartColumn,
                  title: l10n.portalReports,
                  onTap: () => context.push(Routes.reports),
                ),
              ],
              const SizedBox(height: AppSpacing.section),
              SectionHeader(title: l10n.settings),
              MenuRow(
                icon: LucideIcons.languages,
                title: l10n.language,
                subtitle: locale.languageCode == 'ky' ? l10n.langKy : l10n.langRu,
                onTap: () => _pickLanguage(context, ref),
              ),
              const AppDivider(indent: 38),
              MenuRow(
                icon: LucideIcons.sunMoon,
                title: l10n.theme,
                subtitle: switch (mode) {
                  ThemeMode.light => l10n.themeLight,
                  ThemeMode.dark => l10n.themeDark,
                  ThemeMode.system => l10n.themeSystem,
                },
                onTap: () => _pickTheme(context, ref),
              ),
              const AppDivider(indent: 38),
              MenuRow(
                icon: LucideIcons.keyRound,
                title: l10n.changePassword,
                onTap: () => context.push(Routes.changePassword(teacher: user.isTeacher)),
              ),
              const AppDivider(indent: 38),
              MenuRow(
                icon: LucideIcons.globe,
                title: l10n.openPortal,
                subtitle: 'portal.oshtu.kg',
                trailing: Icon(LucideIcons.externalLink, size: 18, color: p.textSecondary),
                onTap: () => openExternal(context, Uri.parse(kPortalUrl)),
              ),
              const AppDivider(indent: 38),
              MenuRow(
                icon: LucideIcons.logOut,
                title: l10n.logout,
                destructive: true,
                onTap: () => _confirmLogout(context, ref),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  '${l10n.appTitle} · ${l10n.universityName}',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _pickLanguage(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final current = ref.read(localeProvider).languageCode;
    final code = await showOptionsSheet<String>(
      context,
      title: l10n.language,
      selected: current,
      options: [('ru', l10n.langRu, null), ('ky', l10n.langKy, null)],
    );
    if (code != null) await ref.read(localeProvider.notifier).set(Locale(code));
  }

  Future<void> _pickTheme(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final mode = await showOptionsSheet<ThemeMode>(
      context,
      title: l10n.theme,
      selected: ref.read(themeModeProvider),
      options: [
        (ThemeMode.light, l10n.themeLight, LucideIcons.sun),
        (ThemeMode.dark, l10n.themeDark, LucideIcons.moon),
        (ThemeMode.system, l10n.themeSystem, LucideIcons.monitor),
      ],
    );
    if (mode != null) await ref.read(themeModeProvider.notifier).set(mode);
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logoutConfirm),
        content: Text(l10n.logoutHint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppPalette.of(ctx).error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
    if (ok == true) await ref.read(authControllerProvider.notifier).logout();
  }
}

class _PersonalData extends StatelessWidget {
  const _PersonalData({required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final u = user;
    final rows = <Widget>[
      if (u.recordBookNumber != null)
        InfoRow(icon: LucideIcons.idCard, label: l10n.recordBook, value: u.recordBookNumber!),
      if (u.facultyName != null)
        InfoRow(icon: LucideIcons.building2, label: l10n.faculty, value: u.facultyName!),
      if (u.departmentName != null)
        InfoRow(
          icon: LucideIcons.school,
          label: u.isTeacher ? l10n.chair : l10n.department,
          value: u.departmentName!,
        ),
      if (u.groupName != null)
        InfoRow(
          icon: LucideIcons.usersRound,
          label: l10n.group,
          value: u.course == null ? u.groupName! : '${u.groupName} · ${l10n.courseNumber(u.course!)}',
        ),
      if (u.academicYearName != null)
        InfoRow(icon: LucideIcons.calendarDays, label: l10n.academicYearLabel, value: u.academicYearName!),
      if (u.email != null)
        InfoRow(
          icon: LucideIcons.mail,
          label: l10n.email,
          value: u.email!,
          onTap: () => openExternal(context, mailUri(u.email!)),
        ),
      if (u.phone != null)
        InfoRow(
          icon: LucideIcons.phone,
          label: l10n.phone,
          value: u.phone!,
          onTap: () => openExternal(context, telUri(u.phone!)),
        ),
    ];
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card, vertical: 4),
      child: Column(
        children: [
          for (final (i, r) in rows.indexed) ...[
            if (i > 0) const AppDivider(indent: 34),
            r,
          ],
        ],
      ),
    );
  }
}

/// Нижняя панель выбора одного варианта.
Future<T?> showOptionsSheet<T>(
  BuildContext context, {
  required String title,
  required T selected,
  required List<(T value, String label, IconData? icon)> options,
}) => showModalBottomSheet<T>(
  context: context,
  useRootNavigator: true,
  builder: (ctx) {
    final p = AppPalette.of(ctx);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.page, 0, AppSpacing.page, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 8),
            for (final (value, label, icon) in options)
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.pop(ctx, value),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
                  child: Row(
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: 22),
                        const SizedBox(width: 16),
                      ],
                      Expanded(child: Text(label, style: Theme.of(ctx).textTheme.bodyLarge)),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 150),
                        child: value == selected
                            ? Icon(LucideIcons.check, key: const ValueKey(1), color: p.accent)
                            : const SizedBox(key: ValueKey(0), width: 24),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  },
);
