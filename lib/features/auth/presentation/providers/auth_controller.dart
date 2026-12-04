import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/session_events.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repository/auth_repository_impl.dart';
import '../../domain/app_user.dart';

/// Состояние авторизации, по которому роутер решает, куда пускать.
sealed class AuthState {
  const AuthState();
}

/// Идёт восстановление сессии (сплэш).
final class AuthUnknown extends AuthState {
  const AuthUnknown();
}

final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);
  final AppUser user;
}

final class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated({this.sessionExpired = false});

  /// true — выкинуло из-за истёкшей сессии, показываем пояснение.
  final bool sessionExpired;
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final sub = ref.watch(sessionEventsProvider).expired.listen((_) {
      if (ref.mounted && state is AuthAuthenticated) {
        state = const AuthUnauthenticated(sessionExpired: true);
      }
    });
    ref.onDispose(sub.cancel);

    unawaited(Future.microtask(_restore));
    return const AuthUnknown();
  }

  Future<void> _restore() async {
    AuthState next;
    try {
      final user = await ref.read(authRepositoryProvider).restoreSession();
      next = user == null
          ? const AuthUnauthenticated()
          : AuthAuthenticated(user);
    } catch (_) {
      next = const AuthUnauthenticated();
    }
    if (ref.mounted) state = next;
  }

  /// Бросает AppFailure — экран входа показывает текст ошибки.
  Future<void> login({
    required String login,
    required String password,
    required String captchaId,
    required String captchaCode,
  }) async {
    final user = await ref
        .read(authRepositoryProvider)
        .login(
          login: login,
          password: password,
          captchaId: captchaId,
          captchaCode: captchaCode,
        );
    state = AuthAuthenticated(user);
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AuthUnauthenticated();
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

/// Текущий пользователь (null, если не вошёл).
final currentUserProvider = Provider<AppUser?>(
  (ref) => switch (ref.watch(authControllerProvider)) {
    AuthAuthenticated(:final user) => user,
    _ => null,
  },
);

/// Фото пользователя (common-userPhoto.ashx через прокси): адрес и заголовок
/// авторизации для Image.network. null — фото нет.
final userPhotoProvider = FutureProvider<({String url, Map<String, String> headers})?>(
  (ref) async {
    final user = ref.watch(currentUserProvider);
    if (user == null || !user.hasPhoto || AppConfig.useMock) return null;
    final token = await ref.watch(tokenStorageProvider).readAccessToken();
    return (
      url: '${AppConfig.baseUrl}${ApiEndpoints.photo}',
      headers: {if (token != null) 'Authorization': 'Bearer $token'},
    );
  },
);
