/// Пути API прокси-сервера приложения (Django), см. ТЗ, раздел 2.
///
/// Приложение не ходит в portal.oshtu.kg напрямую: прокси вызывает
/// `POST https://portal.oshtu.kg/api/<модуль>.ashx` (FormData с operation,
/// userLogin, userType, userId, sessionId), разбирает ответ
/// `{Result, Msg, Data, ArrayData}` и отдаёт приложению чистый JSON.
/// userId и sessionId прокси подставляет сам из сессии — клиент не может
/// запросить чужие данные.
///
/// В комментарии к каждому пути — метод портала, который за ним стоит.
abstract final class ApiEndpoints {
  static const _v = '/api/v1';

  // ---------- Авторизация (authorize.ashx) ----------
  /// captcha.ashx → `{captchaId, image}` (PNG в base64).
  static const captcha = '$_v/auth/captcha';

  /// operation=user-auth → JWT прокси. Пароль нигде не сохраняется.
  static const login = '$_v/auth/login';
  static const refresh = '$_v/auth/refresh';

  /// operation=user-logout.
  static const logout = '$_v/auth/logout';

  // ---------- Профиль ----------
  /// Профиль из ответа user-auth (+ справочники common.ashx).
  static const me = '$_v/me';

  /// common-userPhoto.ashx.
  static const photo = '$_v/me/photo';

  /// update-student-password.
  static const changePassword = '$_v/me/password';

  /// FCM-токен для push (Celery опрашивает портал, шлёт через FCM).
  static const pushToken = '$_v/push/register';

  // ---------- Общее ----------
  /// schedule → get-schedule-list (semesterId + groupId / employeeId).
  /// HTML WeekDay1…6 прокси разбирает в список пар.
  static const schedule = '$_v/schedule';

  /// ads → get-ad-list (adPageNumber, adNumber).
  static const ads = '$_v/ads';

  /// messages.ashx (формат уточняется на этапе 1).
  static const messages = '$_v/messages';

  // ---------- Студент ----------
  /// common → get-semester-by-rates.
  static const studentSemesters = '$_v/student/semesters';

  /// elbook → get-el-book → MarkMagList[].
  static const elbook = '$_v/student/elbook';

  /// elbook → get-student-dopusk-status.
  static const dopusk = '$_v/student/dopusk';

  /// buh → get-student-contract + get-student-payment-list.
  static const contract = '$_v/student/contract';

  /// common → get-employee-list-by-group.
  static const teachers = '$_v/student/teachers';

  /// common → get-student-list-by-group.
  static const groupmates = '$_v/student/group';

  /// workplan → get-student-subject-list.
  static const subjects = '$_v/student/subjects';

  /// Материалы предмета (*-downloadFile.ashx — через прокси).
  static const subjectMaterials = '$_v/student/subjects/{id}/materials';

  /// tests → get-test-session-list.
  static const tests = '$_v/student/tests';

  // ---------- Преподаватель ----------
  /// eresources → get-employee-semester-by-rate-list.
  static const teacherSemesters = '$_v/teacher/semesters';

  /// Предметы и группы преподавателя в семестре.
  static const journalSubjects = '$_v/teacher/journal/subjects';

  /// get-el-journal-by-group + get-el-journal-work-plan-by-date
  /// + get-el-journal-work-plan-student-list-and-mark.
  static const journal = '$_v/teacher/journal';

  /// get-vedomost-form-data.
  static const vedomost = '$_v/teacher/vedomost';

  /// get-el-journal-otrabotka-nb-list.
  static const otrabotki = '$_v/teacher/otrabotki';

  /// eresources.ashx, workplan.ashx.
  static const resources = '$_v/teacher/resources';

  // ---------- Преподаватель: разделы портала ----------
  /// attestation.ashx → get-attestation-employee-criteria
  /// + get-attestation-employee-total-ball (academicYearId, employeeId).
  static const attestation = '$_v/teacher/attestation';

  /// attestation.ashx → get-attestation-employee-pps-results.
  static const attestationRating = '$_v/teacher/attestation/rating';

  /// scientific-activity.ashx → get-scientific-activity-employee-criteria
  /// + get-scientific-activity-employee-total-ball.
  static const science = '$_v/teacher/science';

  /// scientific-activity.ashx → get-scientific-activity-employee-pps-results.
  static const scienceRating = '$_v/teacher/science/rating';

  /// scientific-activity.ashx → get-scientific-activity-kafedra-results.
  static const scienceKafedraRating = '$_v/teacher/science/kafedra-rating';

  /// tests.ashx → get-my-test-list (testPageNumber, testNumber, inArchive).
  static const myTests = '$_v/teacher/tests';

  /// tests.ashx → get-theme-list (testId).
  static const testThemes = '$_v/teacher/tests/{id}/themes';

  /// tests.ashx → get-question-list (themeId).
  static const themeQuestions = '$_v/teacher/themes/{id}/questions';

  /// tests.ashx → get-my-test-session-list (academicYearId).
  static const myTestSessions = '$_v/teacher/test-sessions';

  // Редактирование. {kind}: attestation | science.
  /// get-…-record-employee-item (+ …-url-links, …-files) / save-…-employee-item.
  static const criteriaItem = '$_v/teacher/{kind}/items/{id}';

  /// save-…-employee-url-link (urlTitle, urlLink).
  static const criteriaItemLinks = '$_v/teacher/{kind}/items/{id}/links';

  /// delete-…-employee-url-link (ids).
  static const criteriaLink = '$_v/teacher/{kind}/links/{id}';

  /// save-test (id = 0 — новый) / delete-test.
  static const myTest = '$_v/teacher/tests/{id}';

  /// save-theme / delete-theme.
  static const testTheme = '$_v/teacher/tests/{testId}/themes/{id}';

  /// save-question / delete-question.
  static const themeQuestion = '$_v/teacher/themes/{themeId}/questions/{id}';

  /// reports.ashx → get-user-reports.
  static const reports = '$_v/teacher/reports';

  /// Запросы без токена; 401 на них не означает истёкшую сессию.
  static const publicPaths = {captcha, login, refresh};
}

/// Веб-портал — для разделов, которые остаются только там
/// (аттестация, наука, создание тестов, отчёты).
const kPortalUrl = 'https://portal.oshtu.kg';
