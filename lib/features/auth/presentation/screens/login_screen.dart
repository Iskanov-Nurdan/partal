import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/errors/app_failure.dart';
import '../../../../core/i18n/l10n.dart';
import '../../../../core/widgets/failure_text.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/ui.dart';
import '../../data/repository/auth_repository_impl.dart';
import '../../domain/app_user.dart';
import '../providers/auth_controller.dart';
import '../widgets/language_switcher.dart';
import '../widgets/university_logo.dart';

/// Вход: логин и пароль портала + код с картинки (капча портала).
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _login = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();
  final _passwordFocus = FocusNode();
  final _codeFocus = FocusNode();

  bool _obscure = true;
  bool _loading = false;
  Object? _error;

  Captcha? _captcha;
  Object? _captchaError;
  bool _captchaLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCaptcha();
  }

  @override
  void dispose() {
    _login.dispose();
    _password.dispose();
    _code.dispose();
    _passwordFocus.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  Future<void> _loadCaptcha() async {
    setState(() {
      _captchaLoading = true;
      _captchaError = null;
    });
    try {
      final c = await ref.read(authRepositoryProvider).getCaptcha();
      if (mounted) setState(() => _captcha = c);
    } catch (e) {
      if (mounted) setState(() => _captchaError = e);
    } finally {
      if (mounted) setState(() => _captchaLoading = false);
    }
  }

  Future<void> _submit() async {
    if (_loading || !_formKey.currentState!.validate()) return;
    final captcha = _captcha;
    if (captcha == null) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .login(
            login: _login.text,
            password: _password.text,
            captchaId: captcha.id,
            captchaCode: _code.text,
          );
      // Дальше роутер сам откроет разделы роли
    } catch (e) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      setState(() => _error = e);
      // Капча одноразовая: после любой ошибки — новая картинка
      _code.clear();
      await _loadCaptcha();
      if (mounted && AppFailure.from(e) is InvalidCaptchaFailure) {
        _codeFocus.requestFocus();
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final p = AppPalette.of(context);
    final auth = ref.watch(authControllerProvider);
    final sessionExpired = auth is AuthUnauthenticated && auth.sessionExpired;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                12,
                AppSpacing.page,
                0,
              ),
              child: Row(
                children: [
                  const UniversityLogo(size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.universityShort,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  const LanguageSwitcher(compact: true),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.page,
                    24,
                    AppSpacing.page,
                    24,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: AutofillGroup(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.loginTitle,
                              style: theme.textTheme.headlineLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.loginSubtitle,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: p.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 28),
                            if (sessionExpired && _error == null) ...[
                              _Notice(
                                text: l10n.sessionExpired,
                                icon: LucideIcons.clock,
                                tone: StatusTone.warning,
                              ),
                              const SizedBox(height: 16),
                            ],
                            TextFormField(
                              controller: _login,
                              enabled: !_loading,
                              autofillHints: const [AutofillHints.username],
                              textInputAction: TextInputAction.next,
                              autocorrect: false,
                              decoration: InputDecoration(
                                labelText: l10n.loginField,
                                prefixIcon: const Icon(
                                  LucideIcons.userRound,
                                  size: 20,
                                ),
                              ),
                              validator: _required,
                              onFieldSubmitted: (_) =>
                                  _passwordFocus.requestFocus(),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _password,
                              focusNode: _passwordFocus,
                              enabled: !_loading,
                              obscureText: _obscure,
                              autofillHints: const [AutofillHints.password],
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelText: l10n.passwordField,
                                prefixIcon: const Icon(
                                  LucideIcons.lockKeyhole,
                                  size: 20,
                                ),
                                suffixIcon: IconButton(
                                  tooltip: _obscure
                                      ? l10n.showPassword
                                      : l10n.hidePassword,
                                  icon: Icon(
                                    _obscure
                                        ? LucideIcons.eye
                                        : LucideIcons.eyeOff,
                                    size: 20,
                                  ),
                                  onPressed: () =>
                                      setState(() => _obscure = !_obscure),
                                ),
                              ),
                              validator: _required,
                              onFieldSubmitted: (_) => _codeFocus.requestFocus(),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              l10n.captchaTitle,
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 10),
                            _CaptchaBox(
                              captcha: _captcha,
                              loading: _captchaLoading,
                              error: _captchaError,
                              onRefresh: _loading ? null : _loadCaptcha,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _code,
                              focusNode: _codeFocus,
                              enabled: !_loading,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              autocorrect: false,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp('[0-9A-Za-z]'),
                                ),
                                LengthLimitingTextInputFormatter(8),
                              ],
                              decoration: InputDecoration(
                                labelText: l10n.captchaField,
                                prefixIcon: const Icon(
                                  LucideIcons.shieldCheck,
                                  size: 20,
                                ),
                              ),
                              validator: _required,
                              onFieldSubmitted: (_) => _submit(),
                            ),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 200),
                              child: _error == null
                                  ? const SizedBox(width: double.infinity)
                                  : Padding(
                                      padding: const EdgeInsets.only(top: 16),
                                      child: _Notice(
                                        text: failureText(context, _error!),
                                        icon: LucideIcons.circleAlert,
                                        tone: StatusTone.error,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 24),
                            AppButton(
                              label: l10n.loginButton,
                              loading: _loading,
                              onPressed: _captcha == null ? null : _submit,
                            ),
                            if (AppConfig.useMock) ...[
                              const SizedBox(height: 20),
                              Text(
                                l10n.demoHint,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? context.l10n.fieldRequired : null;
}

class _CaptchaBox extends StatelessWidget {
  const _CaptchaBox({
    required this.captcha,
    required this.loading,
    required this.error,
    required this.onRefresh,
  });

  final Captcha? captcha;
  final bool loading;
  final Object? error;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final l10n = context.l10n;
    Widget image;
    if (loading && captcha == null) {
      image = const ShimmerScope(child: SkeletonBox(height: 60, radius: 12));
    } else if (captcha == null) {
      image = Center(
        child: Text(
          error == null ? '' : failureText(context, error!),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      );
    } else {
      image = ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.memory(
          captcha!.image,
          height: 60,
          fit: BoxFit.contain,
          gaplessPlayback: true,
          semanticLabel: l10n.captchaTitle,
        ),
      );
    }
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 64,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: p.backgroundSecondary,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: p.border),
            ),
            child: AnimatedOpacity(
              opacity: loading ? 0.4 : 1,
              duration: const Duration(milliseconds: 150),
              child: image,
            ),
          ),
        ),
        const SizedBox(width: 12),
        AppIconButton(
          icon: LucideIcons.refreshCw,
          tooltip: l10n.captchaRefresh,
          onPressed: onRefresh,
        ),
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.text, required this.icon, required this.tone});

  final String text;
  final IconData icon;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tone.background(p),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: tone.foreground(p)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: p.text),
            ),
          ),
        ],
      ),
    );
  }
}
