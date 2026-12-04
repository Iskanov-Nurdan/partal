import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/settings/settings_providers.dart';
import 'core/storage/local_cache.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Рисуем под статус-баром и системной навигацией (edge-to-edge):
  // иначе под нижней панелью остаётся полоса другого цвета, а затемнение
  // модальных окон не доходит до низа экрана. Отступы даёт MediaQuery.padding.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  // Асинхронная инициализация хранилищ до старта UI
  final prefs = await SharedPreferences.getInstance();
  final dir = await getApplicationSupportDirectory();
  Hive.init(dir.path);
  final cacheBox = await Hive.openBox<String>(LocalCache.boxName);

  runApp(
    ProviderScope(
      // Отключаем авто-повтор Riverpod 3: ошибки показываем сразу,
      // повтор — по кнопке или pull-to-refresh
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        cacheBoxProvider.overrideWithValue(cacheBox),
      ],
      child: const OshtuApp(),
    ),
  );
}
