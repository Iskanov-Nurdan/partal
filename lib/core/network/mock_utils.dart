import 'package:dio/dio.dart';

/// Задержка «сети» в демо-режиме.
Future<void> mockDelay([int ms = 600]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

/// Ответ прокси с ошибкой — в том же виде, что придёт от реального сервера.
DioException mockError(
  String path,
  int statusCode, {
  String? code,
  String? message,
}) {
  final options = RequestOptions(path: path);
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response<Map<String, dynamic>>(
      requestOptions: options,
      statusCode: statusCode,
      data: {'code': ?code, 'message': ?message},
    ),
  );
}
