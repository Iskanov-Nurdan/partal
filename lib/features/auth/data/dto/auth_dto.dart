import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/app_user.dart';

part 'auth_dto.freezed.dart';
part 'auth_dto.g.dart';

// DTO повторяют JSON прокси-сервера. Поля профиля — те же, что приходят
// с портала в ответе user-auth, в camelCase.

@freezed
abstract class CaptchaDto with _$CaptchaDto {
  const factory CaptchaDto({
    required String captchaId,

    /// PNG в base64.
    required String image,
  }) = _CaptchaDto;

  factory CaptchaDto.fromJson(Map<String, dynamic> json) =>
      _$CaptchaDtoFromJson(json);
}

@freezed
abstract class LoginRequestDto with _$LoginRequestDto {
  const factory LoginRequestDto({
    required String login,
    required String password,
    required String captchaId,
    required String captchaCode,
  }) = _LoginRequestDto;

  factory LoginRequestDto.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestDtoFromJson(json);
}

@freezed
abstract class TokenPairDto with _$TokenPairDto {
  const factory TokenPairDto({
    required String accessToken,
    required String refreshToken,
    int? expiresIn,
  }) = _TokenPairDto;

  factory TokenPairDto.fromJson(Map<String, dynamic> json) =>
      _$TokenPairDtoFromJson(json);
}

@freezed
abstract class ChangePasswordDto with _$ChangePasswordDto {
  const factory ChangePasswordDto({
    required String oldPassword,
    required String newPassword,
  }) = _ChangePasswordDto;

  factory ChangePasswordDto.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordDtoFromJson(json);
}

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required String userId,
    required String login,
    required String fullName,

    /// 1 — ППС, 2 — студент.
    required int userType,
    String? groupId,
    String? groupName,
    String? departmentId,
    String? departmentName,
    String? facultyName,

    /// Курс.
    int? rate,
    String? academicYearId,
    String? academicYearName,
    String? employeeId,
    String? position,
    String? recordBookNumber,
    String? email,
    String? phone,
    @Default(false) bool hasPhoto,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

@freezed
abstract class PushTokenDto with _$PushTokenDto {
  const factory PushTokenDto({
    required String token,
    required String platform,
  }) = _PushTokenDto;

  factory PushTokenDto.fromJson(Map<String, dynamic> json) =>
      _$PushTokenDtoFromJson(json);
}

extension UserDtoMapper on UserDto {
  AppUser toDomain() => AppUser(
    id: userId,
    login: login,
    fullName: fullName,
    role: UserRole.fromUserType(userType),
    groupId: groupId,
    groupName: groupName,
    departmentId: departmentId,
    departmentName: departmentName,
    facultyName: facultyName,
    course: rate,
    academicYearId: academicYearId,
    academicYearName: academicYearName,
    employeeId: employeeId,
    position: position,
    recordBookNumber: recordBookNumber,
    email: email,
    phone: phone,
    hasPhoto: hasPhoto,
  );
}

extension CaptchaDtoMapper on CaptchaDto {
  Captcha toDomain() => Captcha(id: captchaId, image: base64Decode(image));
}
