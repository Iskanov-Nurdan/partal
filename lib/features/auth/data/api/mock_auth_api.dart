import 'dart:convert';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/mock_utils.dart';
import '../../../../core/storage/token_storage.dart';
import '../dto/auth_dto.dart';
import 'auth_api.dart';

/// Демо-реализация [AuthApi]: `student / student`, `teacher / teacher`.
///
/// Капча рисуется на устройстве и проверяется так же, как на портале.
class MockAuthApi implements AuthApi {
  MockAuthApi(this._tokens);

  final TokenStorage _tokens;
  final _captchas = <String, String>{};
  final _passwords = <String, String>{'student': 'student', 'teacher': 'teacher'};
  final _rnd = Random();

  /// Код последней выданной капчи — чтобы автотесты могли войти.
  @visibleForTesting
  static String? lastCode;

  static const _users = {
    'student': UserDto(
      userId: '48213',
      login: 'student',
      fullName: 'Абдыкадыров Нурбек Талантович',
      userType: 2,
      groupId: '1187',
      groupName: 'ПИ-1-23',
      departmentId: '41',
      departmentName: 'Программная инженерия',
      facultyName: 'Институт информатики и информационных технологий',
      rate: 3,
      academicYearId: '2026',
      academicYearName: '2026–2027',
      recordBookNumber: '23-ПИ-0412',
      email: 'n.abdykadyrov@oshtu.kg',
      phone: '+996 555 12 34 56',
    ),
    'teacher': UserDto(
      userId: '9021',
      login: 'teacher',
      fullName: 'Мамытова Гулзат Асановна',
      userType: 1,
      employeeId: '9021',
      departmentId: '41',
      departmentName: 'Кафедра программной инженерии',
      facultyName: 'Институт информатики и информационных технологий',
      position: 'Доцент',
      academicYearId: '2026',
      academicYearName: '2026–2027',
      email: 'g.mamytova@oshtu.kg',
      phone: '+996 770 45 67 89',
    ),
  };

  @override
  Future<CaptchaDto> captcha() async {
    await mockDelay(300);
    final code = List.generate(5, (_) => _rnd.nextInt(10)).join();
    final id = 'c${DateTime.now().microsecondsSinceEpoch}';
    _captchas[id] = code;
    lastCode = code;
    return CaptchaDto(captchaId: id, image: await _render(code));
  }

  @override
  Future<TokenPairDto> login(LoginRequestDto body) async {
    await mockDelay(700);
    // Капча одноразовая, как на портале
    final expected = _captchas.remove(body.captchaId);
    if (expected == null || expected != body.captchaCode.trim()) {
      throw mockError(ApiEndpoints.login, 400, code: 'invalid_captcha');
    }
    final login = body.login.trim().toLowerCase();
    if (!_users.containsKey(login) || _passwords[login] != body.password) {
      throw mockError(ApiEndpoints.login, 401, code: 'invalid_credentials');
    }
    return TokenPairDto(
      accessToken: 'mock-access-$login',
      refreshToken: 'mock-refresh-$login',
      expiresIn: 3600,
    );
  }

  @override
  Future<TokenPairDto> refresh(Map<String, dynamic> body) async {
    final rt = body['refreshToken'] as String? ?? '';
    final login = rt.replaceFirst('mock-refresh-', '');
    if (!_users.containsKey(login)) {
      throw mockError(ApiEndpoints.refresh, 401);
    }
    return TokenPairDto(accessToken: 'mock-access-$login', refreshToken: rt);
  }

  @override
  Future<UserDto> me() async {
    await mockDelay(300);
    final user = _users[await _login()];
    if (user == null) throw mockError(ApiEndpoints.me, 401);
    return user;
  }

  @override
  Future<void> changePassword(ChangePasswordDto body) async {
    await mockDelay(700);
    final login = await _login();
    if (_passwords[login] != body.oldPassword) {
      throw mockError(
        ApiEndpoints.changePassword,
        400,
        code: 'invalid_old_password',
      );
    }
    _passwords[login] = body.newPassword;
  }

  @override
  Future<void> logout() async {}

  @override
  Future<void> registerPushToken(PushTokenDto body) async {}

  Future<String> _login() async =>
      (await _tokens.readAccessToken() ?? '').replaceFirst('mock-access-', '');

  /// Картинка капчи: цифры с наклоном и шумовые линии.
  Future<String> _render(String code) async {
    const w = 180.0, h = 60.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, w, h),
      Paint()..color = const Color(0xFFF1F3F4),
    );
    final noise = Paint()
      ..strokeWidth = 1.4
      ..color = const Color(0xFF9AA5AD);
    for (var i = 0; i < 7; i++) {
      canvas.drawLine(
        Offset(_rnd.nextDouble() * w, _rnd.nextDouble() * h),
        Offset(_rnd.nextDouble() * w, _rnd.nextDouble() * h),
        noise,
      );
    }
    for (var i = 0; i < code.length; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: code[i],
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Color.lerp(
              const Color(0xFF1F2A33),
              const Color(0xFF005E82),
              _rnd.nextDouble(),
            ),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      canvas
        ..save()
        ..translate(18 + i * 30.0, h / 2)
        ..rotate((_rnd.nextDouble() - 0.5) * 0.6);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
      tp.dispose();
    }
    final image = await recorder.endRecording().toImage(w.toInt(), h.toInt());
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return base64Encode(data!.buffer.asUint8List());
  }
}
