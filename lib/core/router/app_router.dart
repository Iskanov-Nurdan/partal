import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/announcements/presentation/announcements_screen.dart';
import '../../features/auth/presentation/providers/auth_controller.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/contract/presentation/contract_screen.dart';
import '../../features/directory/presentation/directory_screens.dart';
import '../../features/elearning/presentation/elearning_screens.dart';
import '../../features/grades/presentation/grades_screen.dart';
import '../../features/home/presentation/role_shell.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/journal/presentation/journal_screens.dart';
import '../../features/messages/presentation/messages_screen.dart';
import '../../features/profile/presentation/change_password_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/schedule/presentation/lesson_detail_screen.dart';
import '../../features/schedule/presentation/schedule_screen.dart';
import '../../features/staff/data/staff_data.dart';
import '../../features/staff/presentation/staff_edit_screens.dart';
import '../../features/staff/presentation/staff_screens.dart';
import 'routes.dart';

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final routerProvider = Provider<GoRouter>((ref) {
  // GoRouter пересчитывает redirect при каждом изменении этого Listenable
  final auth = ValueNotifier<AuthState>(ref.read(authControllerProvider));
  ref.listen(authControllerProvider, (_, next) => auth.value = next);

  final router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: Routes.splash,
    refreshListenable: auth,
    redirect: (context, state) => _redirect(auth.value, state.matchedLocation),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),

      // ---------------- Студент ----------------
      StatefulShellRoute(
        navigatorContainerBuilder: animatedBranchContainer,
        builder: (_, _, shell) => RoleShell(navigationShell: shell, tabs: studentTabs),
        branches: [
          _branch(Routes.studentHome, const HomeScreen()),
          _branch(Routes.studentSchedule, const ScheduleScreen()),
          _branch(Routes.studentGrades, const GradesScreen()),
          _branch(Routes.studentNews, const AnnouncementsScreen(), [_announcementDetail()]),
          _branch(Routes.studentProfile, const ProfileScreen()),
        ],
      ),
      _page(Routes.contract, (_) => const ContractScreen()),
      _page(Routes.teachers, (_) => const TeachersScreen()),
      _page(Routes.group, (_) => const GroupScreen()),
      _page(
        Routes.elearning,
        (_) => const ElearningScreen(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, s) => SubjectMaterialsScreen(
              subjectId: s.pathParameters['id']!,
              title: s.uri.queryParameters['title'] ?? '',
            ),
          ),
        ],
      ),
      _page(Routes.tests, (_) => const TestsScreen()),
      ..._shared(teacher: false),

      // ---------------- Преподаватель ----------------
      StatefulShellRoute(
        navigatorContainerBuilder: animatedBranchContainer,
        builder: (_, _, shell) => RoleShell(navigationShell: shell, tabs: teacherTabs),
        branches: [
          _branch(Routes.teacherHome, const HomeScreen()),
          _branch(Routes.teacherSchedule, const ScheduleScreen()),
          _branch(Routes.teacherJournal, const JournalScreen(), [
            GoRoute(
              path: 'group',
              parentNavigatorKey: _rootKey,
              builder: (_, s) => _journalGroup(s),
            ),
          ]),
          _branch(Routes.teacherNews, const AnnouncementsScreen(), [_announcementDetail()]),
          _branch(Routes.teacherProfile, const ProfileScreen()),
        ],
      ),
      _page(Routes.journalGroupPage, _journalGroup),
      _page(Routes.otrabotki, (_) => const OtrabotkiScreen()),
      _page(Routes.resources, (_) => const ResourcesScreen()),
      _page(
        Routes.attestation,
        (_) => const AttestationScreen(),
        routes: [_criteriaItemRoute(CriteriaKind.attestation)],
      ),
      _page(
        Routes.science,
        (_) => const ScienceScreen(),
        routes: [_criteriaItemRoute(CriteriaKind.science)],
      ),
      _page(Routes.reports, (_) => const ReportsScreen()),
      _page(
        Routes.myTests,
        (_) => const MyTestsScreen(),
        routes: [
          GoRoute(
            path: 'theme/:id',
            builder: (_, s) => ThemeQuestionsScreen(
              themeId: s.pathParameters['id']!,
              title: s.uri.queryParameters['title'] ?? '',
            ),
            routes: [
              GoRoute(
                path: 'question',
                builder: (_, s) => QuestionEditScreen(
                  themeId: s.pathParameters['id']!,
                  question: s.extra is TestQuestionDto ? s.extra! as TestQuestionDto : null,
                ),
              ),
            ],
          ),
          GoRoute(
            path: ':id',
            builder: (_, s) => TestThemesScreen(
              testId: s.pathParameters['id']!,
              title: s.uri.queryParameters['title'] ?? '',
            ),
          ),
        ],
      ),
      ..._shared(teacher: true),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    auth.dispose();
  });
  return router;
});

/// Экраны, общие для обеих ролей, — в ветке своей роли.
List<RouteBase> _shared({required bool teacher}) => [
  _page(
    Routes.messages(teacher: teacher),
    (_) => const MessagesScreen(),
    routes: [
      GoRoute(
        path: ':id',
        builder: (_, s) => MessageDetailScreen(id: s.pathParameters['id']!),
      ),
    ],
  ),
  _page(Routes.changePassword(teacher: teacher), (_) => const ChangePasswordScreen()),
  _page(
    '${Routes.root(teacher: teacher)}/lesson',
    (s) => LessonDetailScreen(
      date: DateTime.tryParse(s.uri.queryParameters['date'] ?? ''),
      lessonId: s.uri.queryParameters['id'] ?? '',
    ),
  ),
  // Объявление, открытое с главной, — поверх текущей вкладки
  _page(
    '${Routes.root(teacher: teacher)}/announcement/:id',
    (s) => AnnouncementDetailScreen(id: s.pathParameters['id']!),
  ),
];

Widget _journalGroup(GoRouterState s) {
  final q = s.uri.queryParameters;
  return JournalGroupScreen(
    journalKey: (
      semesterId: q['semesterId'] ?? '',
      subjectId: q['subjectId'] ?? '',
      groupId: q['groupId'] ?? '',
    ),
    groupName: q['groupName'] ?? '',
    subjectName: q['subjectName'] ?? '',
  );
}

GoRoute _criteriaItemRoute(CriteriaKind kind) => GoRoute(
  path: 'item/:id',
  builder: (_, s) => CriteriaItemScreen(kind: kind, itemId: s.pathParameters['id']!),
);

GoRoute _announcementDetail() => GoRoute(
  path: ':id',
  parentNavigatorKey: _rootKey, // поверх нижней навигации
  builder: (_, s) => AnnouncementDetailScreen(id: s.pathParameters['id']!),
);

/// Экран поверх вкладок (без нижней навигации).
GoRoute _page(
  String path,
  Widget Function(GoRouterState state) builder, {
  List<RouteBase> routes = const [],
}) => GoRoute(
  path: path,
  parentNavigatorKey: _rootKey,
  builder: (_, s) => builder(s),
  routes: routes,
);

StatefulShellBranch _branch(
  String path,
  Widget screen, [
  List<RouteBase> routes = const [],
]) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => screen, routes: routes)],
);

/// Правила доступа:
/// * сессия восстанавливается → сплэш;
/// * не вошёл → только экран входа;
/// * вошёл → только разделы своей роли (userType).
String? _redirect(AuthState auth, String location) {
  switch (auth) {
    case AuthUnknown():
      return location == Routes.splash ? null : Routes.splash;
    case AuthUnauthenticated():
      return location == Routes.login ? null : Routes.login;
    case AuthAuthenticated(:final user):
      final home = user.isTeacher ? Routes.teacherHome : Routes.studentHome;
      final root = Routes.root(teacher: user.isTeacher);
      if (location == Routes.splash || location == Routes.login) return home;
      if (!location.startsWith('$root/')) return home;
      return null;
  }
}
