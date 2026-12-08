import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/design_system.dart';
import '../../announcements/data/announcements_data.dart';
import '../../auth/presentation/providers/auth_controller.dart';
import '../../grades/data/grades_data.dart';
import '../../journal/data/journal_data.dart';
import '../../schedule/data/schedule_data.dart';
import 'home_widgets.dart';

/// Главная (общая для студента и преподавателя).
///
/// * Студент: шапка, пары, успеваемость, новости (контракт — в профиле).
/// * Преподаватель: шапка, пары, группы в журнале, новости.
///
/// Каждый блок грузится сам и при ошибке показывает компактный повтор;
/// пустые блоки скрываются.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref, {required bool teacher}) async {
    ref
      ..invalidate(scheduleProvider)
      ..invalidate(adsProvider);
    if (teacher) {
      ref
        ..invalidate(teacherSemestersProvider)
        ..invalidate(currentJournalSubjectsProvider);
    } else {
      ref
        ..invalidate(studentSemestersProvider)
        ..invalidate(currentGradebookProvider);
    }
    try {
      await ref.read(scheduleProvider.future);
    } catch (_) {
      // Ошибку покажет сама секция
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = AppPalette.of(context);
    final teacher = ref.watch(currentUserProvider)?.isTeacher ?? false;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: p.accent,
          backgroundColor: p.card,
          onRefresh: () => _refresh(ref, teacher: teacher),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            // Снизу — место под плавающую навигацию
            padding: EdgeInsets.only(bottom: 32 + MediaQuery.paddingOf(context).bottom),
            children: [
              const HomeHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.page, 16, AppSpacing.page, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: teacher
                      ? const [LessonsSection(), JournalSection(), NewsSection()]
                      : const [LessonsSection(), StudySection(), NewsSection()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
