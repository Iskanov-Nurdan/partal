import '../../features/staff/data/staff_data.dart' show CriteriaKind;
import '../utils/json.dart' show apiDate;

/// Пути приложения. Ветки `/student/*` и `/teacher/*` разделены по ролям —
/// роутер не пустит пользователя в раздел чужой роли.
abstract final class Routes {
  static const splash = '/splash';
  static const login = '/login';

  // ---------- Студент: вкладки ----------
  static const studentRoot = '/student';
  static const studentHome = '/student/home';
  static const studentSchedule = '/student/schedule';
  static const studentGrades = '/student/grades';
  static const studentNews = '/student/news';
  static const studentProfile = '/student/profile';

  // ---------- Студент: экраны поверх вкладок ----------
  static const contract = '/student/contract';
  static const teachers = '/student/teachers';
  static const group = '/student/group';
  static const elearning = '/student/elearning';
  static const tests = '/student/tests';

  static String subjectMaterials(String id, String title) =>
      Uri(path: '$elearning/$id', queryParameters: {'title': title}).toString();

  // ---------- Преподаватель: вкладки ----------
  static const teacherRoot = '/teacher';
  static const teacherHome = '/teacher/home';
  static const teacherSchedule = '/teacher/schedule';
  static const teacherJournal = '/teacher/journal';
  static const teacherNews = '/teacher/news';
  static const teacherProfile = '/teacher/profile';

  // ---------- Преподаватель: экраны поверх вкладок ----------
  static const otrabotki = '/teacher/otrabotki';
  static const resources = '/teacher/resources';
  static const attestation = '/teacher/attestation';
  static const science = '/teacher/science';
  static const myTests = '/teacher/my-tests';
  static const reports = '/teacher/reports';
  static const journalGroupPage = '/teacher/journal-group';

  static String testThemes(String id, String title) =>
      Uri(path: '$myTests/$id', queryParameters: {'title': title}).toString();

  static String criteriaItem(CriteriaKind kind, String id) =>
      '${kind == CriteriaKind.attestation ? attestation : science}/item/$id';

  static String questionEdit(String themeId) => '$myTests/theme/$themeId/question';

  static String themeQuestions(String id, String title) =>
      Uri(path: '$myTests/theme/$id', queryParameters: {'title': title}).toString();

  /// Группа в журнале. [overCurrentTab] — открыть поверх текущей вкладки
  /// (с главной), не переключая нижнюю навигацию на «Журнал».
  static String journalGroup({
    required String semesterId,
    required String subjectId,
    required String groupId,
    required String groupName,
    required String subjectName,
    bool overCurrentTab = false,
  }) => Uri(
    path: overCurrentTab ? journalGroupPage : '$teacherJournal/group',
    queryParameters: {
      'semesterId': semesterId,
      'subjectId': subjectId,
      'groupId': groupId,
      'groupName': groupName,
      'subjectName': subjectName,
    },
  ).toString();

  // ---------- Общие экраны (внутри ветки своей роли) ----------
  static String root({required bool teacher}) => teacher ? teacherRoot : studentRoot;

  static String messages({required bool teacher}) => '${root(teacher: teacher)}/messages';

  static String message(String id, {required bool teacher}) =>
      '${messages(teacher: teacher)}/$id';

  /// Объявление. [overCurrentTab] — открыть поверх текущей вкладки
  /// (с главной), не переключая нижнюю навигацию на «Новости».
  static String announcement(String id, {required bool teacher, bool overCurrentTab = false}) =>
      overCurrentTab
          ? '${root(teacher: teacher)}/announcement/$id'
          : '${teacher ? teacherNews : studentNews}/$id';

  /// Подробно о занятии: пара [lessonId] в день [date] (поверх вкладок).
  static String lesson(DateTime date, String lessonId, {required bool teacher}) => Uri(
    path: '${root(teacher: teacher)}/lesson',
    queryParameters: {'date': apiDate(date), 'id': lessonId},
  ).toString();

  static String changePassword({required bool teacher}) =>
      '${root(teacher: teacher)}/password';
}
