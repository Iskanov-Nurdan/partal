import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/failure_text.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/ui.dart';
import '../../auth/data/repository/auth_repository_impl.dart';

/// Смена пароля портала (update-student-password).
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  static const _minLength = 6;

  final _formKey = GlobalKey<FormState>();
  final _old = TextEditingController();
  final _new = TextEditingController();
  final _repeat = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  Object? _error;

  @override
  void dispose() {
    _old.dispose();
    _new.dispose();
    _repeat.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading || !_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(authRepositoryProvider).changePassword(_old.text, _new.text);
      messenger.showSnackBar(SnackBar(content: Text(l10n.passwordChanged)));
      navigator.pop();
    } catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = AppPalette.of(context);

    InputDecoration deco(String label) => InputDecoration(
      labelText: label,
      prefixIcon: const Icon(LucideIcons.lockKeyhole, size: 20),
      suffixIcon: IconButton(
        tooltip: _obscure ? l10n.showPassword : l10n.hidePassword,
        icon: Icon(_obscure ? LucideIcons.eye : LucideIcons.eyeOff, size: 20),
        onPressed: () => setState(() => _obscure = !_obscure),
      ),
    );

    return AppPage(
      title: l10n.changePassword,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
          sliver: SliverToBoxAdapter(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.changePasswordHint(_minLength),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: p.textSecondary),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _old,
                    obscureText: _obscure,
                    enabled: !_loading,
                    autofillHints: const [AutofillHints.password],
                    textInputAction: TextInputAction.next,
                    decoration: deco(l10n.oldPassword),
                    validator: (v) => (v == null || v.isEmpty) ? l10n.fieldRequired : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _new,
                    obscureText: _obscure,
                    enabled: !_loading,
                    autofillHints: const [AutofillHints.newPassword],
                    textInputAction: TextInputAction.next,
                    decoration: deco(l10n.newPassword),
                    validator: (v) {
                      if (v == null || v.isEmpty) return l10n.fieldRequired;
                      if (v.length < _minLength) return l10n.passwordTooShort(_minLength);
                      if (v == _old.text) return l10n.passwordSameAsOld;
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _repeat,
                    obscureText: _obscure,
                    enabled: !_loading,
                    textInputAction: TextInputAction.done,
                    decoration: deco(l10n.repeatPassword),
                    validator: (v) => v != _new.text ? l10n.passwordsDontMatch : null,
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: p.errorSoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Icon(LucideIcons.circleAlert, size: 20, color: p.error),
                          const SizedBox(width: 12),
                          Expanded(child: Text(failureText(context, _error!))),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  AppButton(label: l10n.save, loading: _loading, onPressed: _submit),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
