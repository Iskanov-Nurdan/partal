// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CaptchaDto _$CaptchaDtoFromJson(Map<String, dynamic> json) => _CaptchaDto(
  captchaId: json['captchaId'] as String,
  image: json['image'] as String,
);

Map<String, dynamic> _$CaptchaDtoToJson(_CaptchaDto instance) =>
    <String, dynamic>{'captchaId': instance.captchaId, 'image': instance.image};

_LoginRequestDto _$LoginRequestDtoFromJson(Map<String, dynamic> json) =>
    _LoginRequestDto(
      login: json['login'] as String,
      password: json['password'] as String,
      captchaId: json['captchaId'] as String,
      captchaCode: json['captchaCode'] as String,
    );

Map<String, dynamic> _$LoginRequestDtoToJson(_LoginRequestDto instance) =>
    <String, dynamic>{
      'login': instance.login,
      'password': instance.password,
      'captchaId': instance.captchaId,
      'captchaCode': instance.captchaCode,
    };

_TokenPairDto _$TokenPairDtoFromJson(Map<String, dynamic> json) =>
    _TokenPairDto(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      expiresIn: (json['expiresIn'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TokenPairDtoToJson(_TokenPairDto instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiresIn': ?instance.expiresIn,
    };

_ChangePasswordDto _$ChangePasswordDtoFromJson(Map<String, dynamic> json) =>
    _ChangePasswordDto(
      oldPassword: json['oldPassword'] as String,
      newPassword: json['newPassword'] as String,
    );

Map<String, dynamic> _$ChangePasswordDtoToJson(_ChangePasswordDto instance) =>
    <String, dynamic>{
      'oldPassword': instance.oldPassword,
      'newPassword': instance.newPassword,
    };

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  userId: json['userId'] as String,
  login: json['login'] as String,
  fullName: json['fullName'] as String,
  userType: (json['userType'] as num).toInt(),
  groupId: json['groupId'] as String?,
  groupName: json['groupName'] as String?,
  departmentId: json['departmentId'] as String?,
  departmentName: json['departmentName'] as String?,
  facultyName: json['facultyName'] as String?,
  rate: (json['rate'] as num?)?.toInt(),
  academicYearId: json['academicYearId'] as String?,
  academicYearName: json['academicYearName'] as String?,
  employeeId: json['employeeId'] as String?,
  position: json['position'] as String?,
  recordBookNumber: json['recordBookNumber'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  hasPhoto: json['hasPhoto'] as bool? ?? false,
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'userId': instance.userId,
  'login': instance.login,
  'fullName': instance.fullName,
  'userType': instance.userType,
  'groupId': ?instance.groupId,
  'groupName': ?instance.groupName,
  'departmentId': ?instance.departmentId,
  'departmentName': ?instance.departmentName,
  'facultyName': ?instance.facultyName,
  'rate': ?instance.rate,
  'academicYearId': ?instance.academicYearId,
  'academicYearName': ?instance.academicYearName,
  'employeeId': ?instance.employeeId,
  'position': ?instance.position,
  'recordBookNumber': ?instance.recordBookNumber,
  'email': ?instance.email,
  'phone': ?instance.phone,
  'hasPhoto': instance.hasPhoto,
};

_PushTokenDto _$PushTokenDtoFromJson(Map<String, dynamic> json) =>
    _PushTokenDto(
      token: json['token'] as String,
      platform: json['platform'] as String,
    );

Map<String, dynamic> _$PushTokenDtoToJson(_PushTokenDto instance) =>
    <String, dynamic>{'token': instance.token, 'platform': instance.platform};
