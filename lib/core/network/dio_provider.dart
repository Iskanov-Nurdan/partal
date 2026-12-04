import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../storage/token_storage.dart';
import 'auth_interceptor.dart';
import 'api_endpoints.dart';
import 'session_events.dart';

BaseOptions _baseOptions() => BaseOptions(
  baseUrl: AppConfig.baseUrl,
  connectTimeout: AppConfig.connectTimeout,
  receiveTimeout: const Duration(seconds: 30),
  contentType: Headers.jsonContentType,
  responseType: ResponseType.json,
  headers: {
    'Accept': 'application/json',
  },
);

/// «Голый» Dio без авторизации — для refresh и повтора запросов.
final plainDioProvider = Provider<Dio>((ref) {
  final dio = Dio(_baseOptions());
  ref.onDispose(dio.close);
  return dio;
});

/// Основной Dio приложения: токены, авто-refresh, логирование.
/// Его используют все retrofit-сервисы.
final dioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(tokenStorageProvider);
  final events = ref.watch(sessionEventsProvider);
  final plain = ref.watch(plainDioProvider);

  final dio = Dio(_baseOptions());
  dio.interceptors.add(
    AuthInterceptor(
      storage: storage,
      retryDio: plain,
      onSessionExpired: events.emitExpired,
      refresher: (refreshToken) async {
        final res = await plain.post<Map<String, dynamic>>(
          ApiEndpoints.refresh,
          data: {'refreshToken': refreshToken},
        );
        return TokenPair.fromJson(res.data!);
      },
    ),
  );
  if (AppConfig.httpLogs && kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (o) => debugPrint(o.toString()),
      ),
    );
  }
  ref.onDispose(dio.close);
  return dio;
});
