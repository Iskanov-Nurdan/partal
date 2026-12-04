// Смоук-сценарий на реальном приложении (демо-режим):
// вход с капчей → главная → оценки → расписание → профиль.
//
// Запуск:  flutter test integration_test -d <эмулятор>
// Скриншоты: --dart-define=SHOT_DIR=<папка>
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:oshtu_portal/features/auth/data/api/mock_auth_api.dart';
import 'package:oshtu_portal/features/grades/presentation/grade_widgets.dart';
import 'package:oshtu_portal/main.dart' as app;

const _shotDir = String.fromEnvironment('SHOT_DIR');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('вход студента, главная, оценки и профиль', (tester) async {
    await app.main();

    await _pumpUntil(tester, find.text('Код с картинки'));
    await _pumpUntil(tester, find.byType(Image));
    await _shot(tester, '1_login');

    // Неверный код с картинки — понятная ошибка и новая капча
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'student');
    await tester.enterText(fields.at(1), 'student');
    await tester.enterText(fields.at(2), '00000');
    await tester.tap(find.text('Войти'));
    await _pumpUntil(tester, find.text('Неверный код с картинки'));

    await tester.enterText(fields.at(2), MockAuthApi.lastCode!);
    await tester.tap(find.text('Войти'));

    await _pumpUntil(tester, find.text('Добро пожаловать!'));
    await _pumpUntil(tester, find.text('Не допущен'));
    await _shot(tester, '2_home');

    await tester.tap(find.text('Оценки'));
    await _pumpUntil(tester, find.byType(GradeCard));
    await _shot(tester, '3_grades');

    await tester.tap(find.text('Профиль'));
    await _pumpUntil(tester, find.text('Выйти'));
    await _shot(tester, '4_profile');
  });
}

/// pumpAndSettle не подходит: shimmer анимируется бесконечно.
Future<void> _pumpUntil(WidgetTester tester, Finder finder, {int seconds = 15}) async {
  final end = DateTime.now().add(Duration(seconds: seconds));
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) {
      await tester.pump(const Duration(milliseconds: 500));
      return;
    }
  }
  throw TestFailure('Не дождались: $finder');
}

Future<void> _shot(WidgetTester tester, String name) async {
  if (_shotDir.isEmpty) return;
  final view = tester.binding.renderViews.first;
  final layer = view.debugLayer! as OffsetLayer;
  final image = await layer.toImage(
    Offset.zero & view.size,
    pixelRatio: view.flutterView.devicePixelRatio,
  );
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  File('$_shotDir/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}
