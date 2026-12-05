import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/ui.dart';
import '../../schedule/data/schedule_data.dart';
import 'home_widgets.dart';

/// Главная преподавателя: только имя, должность и пары на сегодня.
/// Остальные сервисы — во вкладках и в профиле.
class TeacherHomeScreen extends ConsumerWidget {
  const TeacherHomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(scheduleProvider);
    try {
      await ref.read(scheduleProvider.future);
    } catch (_) {
      // Ошибку покажет сама секция
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = AppPalette.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: p.accent,
          backgroundColor: p.card,
          onRefresh: () => _refresh(ref),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            padding: const EdgeInsets.only(bottom: 32),
            children: const [
              HomeHeader(),
              Padding(
                padding: EdgeInsets.fromLTRB(AppSpacing.page, 16, AppSpacing.page, 0),
                child: TodayLessonsSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
