import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/errors/app_failure.dart';
import '../../../../core/network/dio_provider.dart';
import '../../../../core/storage/local_cache.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/app_user.dart';
import '../../domain/auth_repository.dart';
import '../api/auth_api.dart';
import '../api/mock_auth_api.dart';
import '../dto/auth_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthApi api,
    required TokenStorage tokens,
    required LocalCache cache,
  }) : _api = api,
       _tokens = tokens,
       _cache = cache;

  final AuthApi _api;
  final TokenStorage _tokens;
  final LocalCache _cache;

  static const _userKey = 'auth.user';

  @override
  Future<Captcha> getCaptcha() async {
    try {
      return (await _api.captcha()).toDomain();
    } catch (e) {
      throw AppFailure.from(e);
    }
  }

  @override
  Future<AppUser> login({
    required String login,
    required String password,
    required String captchaId,
    required String captchaCode,
  }) async {
    try {
      final pair = await _api.login(
        LoginRequestDto(
          login: login.trim(),
          password: password,
          captchaId: captchaId,
          captchaCode: captchaCode.trim(),
        ),
      );
      await _tokens.save(
        TokenPair(
          accessToken: pair.accessToken,
          refreshToken: pair.refreshToken,
        ),
      );
      return await _fetchUser();
    } catch (e) {
      await _tokens.clear();
      final failure = AppFailure.from(e);
      // 401/403 без пояснения от портала — неверный логин или пароль
      if (failure is UnauthorizedFailure ||
          (failure is ServerFailure &&
              failure.message == null &&
              (failure.statusCode == 400 || failure.statusCode == 403))) {
        throw const InvalidCredentialsFailure();
      }
      throw failure;
    }
  }

  @override
  Future<AppUser?> restoreSession() async {
    if (!await _tokens.hasSession()) return null;
    try {
      return await _fetchUser();
    } catch (e) {
      final failure = AppFailure.from(e);
      if (failure.canUseCache) {
        // Офлайн-запуск: профиль из кэша, токены не трогаем
        final cached = _cache.read(_userKey);
        if (cached?.data case final Map<String, dynamic> json) {
          return UserDto.fromJson(json).toDomain();
        }
        throw failure;
      }
      await _tokens.clear();
      return null;
    }
  }

  @override
  Future<void> changePassword(String oldPassword, String newPassword) async {
    try {
      await _api.changePassword(
        ChangePasswordDto(oldPassword: oldPassword, newPassword: newPassword),
      );
    } catch (e) {
      throw AppFailure.from(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (_) {
      // Сервер недоступен — всё равно выходим локально
    }
    await _tokens.clear();
    await _cache.clear();
  }

  Future<AppUser> _fetchUser() async {
    final dto = await _api.me();
    await _cache.write(_userKey, dto.toJson());
    return dto.toDomain();
  }
}

final authApiProvider = Provider<AuthApi>((ref) {
  if (AppConfig.useMock) return MockAuthApi(ref.watch(tokenStorageProvider));
  return AuthApi(ref.watch(dioProvider));
});

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    api: ref.watch(authApiProvider),
    tokens: ref.watch(tokenStorageProvider),
    cache: ref.watch(localCacheProvider),
  ),
);
