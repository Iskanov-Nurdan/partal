import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/network/api_endpoints.dart';
import '../dto/auth_dto.dart';

part 'auth_api.g.dart';

/// Авторизация через прокси (authorize.ashx портала).
@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String? baseUrl}) = _AuthApi;

  @GET(ApiEndpoints.captcha)
  Future<CaptchaDto> captcha();

  @POST(ApiEndpoints.login)
  Future<TokenPairDto> login(@Body() LoginRequestDto body);

  @POST(ApiEndpoints.refresh)
  Future<TokenPairDto> refresh(@Body() Map<String, dynamic> body);

  @GET(ApiEndpoints.me)
  Future<UserDto> me();

  @POST(ApiEndpoints.changePassword)
  Future<void> changePassword(@Body() ChangePasswordDto body);

  @POST(ApiEndpoints.logout)
  Future<void> logout();

  @POST(ApiEndpoints.pushToken)
  Future<void> registerPushToken(@Body() PushTokenDto body);
}
