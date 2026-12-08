// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'ОшТУ Портал';

  @override
  String get universityName => 'Ошский технологический университет';

  @override
  String get universityShort => 'ОшТУ';

  @override
  String get loginTitle => 'Вход';

  @override
  String get loginSubtitle => 'Логин и пароль — те же, что на портале UNIVER+';

  @override
  String get loginField => 'Логин';

  @override
  String get passwordField => 'Пароль';

  @override
  String get loginButton => 'Войти';

  @override
  String get showPassword => 'Показать пароль';

  @override
  String get hidePassword => 'Скрыть пароль';

  @override
  String get fieldRequired => 'Обязательное поле';

  @override
  String get captchaTitle => 'Код с картинки';

  @override
  String get captchaField => 'Введите код';

  @override
  String get captchaRefresh => 'Другая картинка';

  @override
  String get demoHint => 'Демо-режим: student / student или teacher / teacher';

  @override
  String get sessionExpired => 'Сессия истекла, войдите снова';

  @override
  String get language => 'Язык';

  @override
  String get langRu => 'Русский';

  @override
  String get langKy => 'Кыргызча';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Как в системе';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get errorNetwork => 'Нет подключения к интернету';

  @override
  String get errorPortal => 'Портал временно недоступен, попробуйте позже';

  @override
  String get errorInvalidCredentials => 'Неверный логин или пароль';

  @override
  String get errorInvalidCaptcha => 'Неверный код с картинки';

  @override
  String get errorInvalidOldPassword => 'Текущий пароль указан неверно';

  @override
  String get errorUnauthorized => 'Сессия истекла, войдите снова';

  @override
  String errorServer(int code) {
    return 'Ошибка сервера ($code)';
  }

  @override
  String get errorUnknown => 'Что-то пошло не так';

  @override
  String get retry => 'Повторить';

  @override
  String get emptyTitle => 'Здесь пока пусто';

  @override
  String get notFound => 'Не найдено';

  @override
  String offlineBanner(String date) {
    return 'Нет сети. Данные от $date';
  }

  @override
  String get cannotOpenLink => 'Не удалось открыть ссылку';

  @override
  String get navHome => 'Главная';

  @override
  String get navSchedule => 'Расписание';

  @override
  String get navGrades => 'Оценки';

  @override
  String get navNews => 'Новости';

  @override
  String get navProfile => 'Профиль';

  @override
  String get navJournal => 'Журнал';

  @override
  String get welcome => 'Добро пожаловать!';

  @override
  String get nextLesson => 'Ближайшая пара';

  @override
  String get noUpcomingLessons => 'На этой неделе пар больше нет';

  @override
  String get session => 'Сессия';

  @override
  String get academicPerformance => 'Успеваемость';

  @override
  String get openGradebook => 'Зачётка';

  @override
  String get details => 'Подробнее';

  @override
  String get services => 'Сервисы';

  @override
  String get latestNews => 'Объявления';

  @override
  String get all => 'Все';

  @override
  String get semesterInProgress => 'Идёт семестр';

  @override
  String modulesSet(int done, int total) {
    return 'Модуль 1: $done из $total';
  }

  @override
  String subjectsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count предмета',
      many: '$count предметов',
      few: '$count предмета',
      one: '$count предмет',
    );
    return '$_temp0';
  }

  @override
  String noAdmissionCount(int count) {
    return 'Без допуска: $count';
  }

  @override
  String get admissionTitle => 'Допуск к сессии';

  @override
  String get admissionYes => 'Допущен';

  @override
  String get admissionNo => 'Не допущен';

  @override
  String get admissionAcademic => 'Академический допуск';

  @override
  String get admissionContract => 'Допуск по контракту';

  @override
  String get admissionOpen => 'Есть';

  @override
  String get admissionClosed => 'Нет';

  @override
  String get admissionReason => 'Причина';

  @override
  String get openContract => 'Открыть контракт';

  @override
  String get thisWeek => 'Эта неделя';

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String get tomorrow => 'Завтра';

  @override
  String get lessonsDoneToday => 'На сегодня пары закончились';

  @override
  String get noLessonsWeek => 'На ближайшую неделю пар нет';

  @override
  String get prevWeek => 'Предыдущая неделя';

  @override
  String get nextWeek => 'Следующая неделя';

  @override
  String get noLessons => 'Пар нет';

  @override
  String get noLessonsHint => 'В этот день занятий по расписанию нет';

  @override
  String get lessonNow => 'Идёт сейчас';

  @override
  String lessonNowLeft(int minutes) {
    return 'Идёт сейчас · ещё $minutes мин';
  }

  @override
  String startsInMinutes(int minutes) {
    return 'Через $minutes мин';
  }

  @override
  String todayAt(String time) {
    return 'Сегодня в $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Завтра в $time';
  }

  @override
  String breakMinutes(int minutes) {
    return 'Перерыв · $minutes мин';
  }

  @override
  String pairNumber(int n) {
    return '$n пара';
  }

  @override
  String pairRange(int from, int to) {
    return '$from–$to пары';
  }

  @override
  String subgroup(int n) {
    return '$n подгруппа';
  }

  @override
  String get weekOdd => 'Числитель';

  @override
  String get weekEven => 'Знаменатель';

  @override
  String room(String room) {
    return 'ауд. $room';
  }

  @override
  String get lessonLecture => 'Лекция';

  @override
  String get lessonPractice => 'Практика';

  @override
  String get lessonLab => 'Лабораторная';

  @override
  String get lessonOther => 'Занятие';

  @override
  String get gradesTitle => 'Успеваемость';

  @override
  String get noSemesters => 'Нет данных о семестрах';

  @override
  String get noDisciplines => 'В этом семестре нет предметов';

  @override
  String get module1 => 'Модуль 1';

  @override
  String get module2 => 'Модуль 2';

  @override
  String get examScore => 'Экзамен';

  @override
  String get totalScoreShort => 'итог';

  @override
  String get noFinalGrade => 'Итога пока нет';

  @override
  String get noAdmissionNb => 'Нет допуска (НБ)';

  @override
  String get averageTotal => 'Средний итоговый балл';

  @override
  String get finalsSet => 'Итоги выставлены';

  @override
  String get noAdmissionShort => 'Без допуска';

  @override
  String get contractTitle => 'Контракт';

  @override
  String get contractRemaining => 'Осталось оплатить';

  @override
  String get contractPaid => 'Контракт оплачен';

  @override
  String get paidInFull => 'Оплачено';

  @override
  String get contractSum => 'Сумма контракта';

  @override
  String get contractPaidSum => 'Оплачено';

  @override
  String paidPercent(int percent) {
    return 'Оплачено $percent%';
  }

  @override
  String get paymentHistory => 'История платежей';

  @override
  String get noPayments => 'Платежей пока нет';

  @override
  String get payment => 'Платёж';

  @override
  String get contractNote =>
      'Данные бухгалтерии ОшТУ. Оплата — по реквизитам вуза, в приложении платежей нет.';

  @override
  String get currencySom => 'сом';

  @override
  String get teachersTitle => 'Преподаватели';

  @override
  String get noTeachers => 'Список преподавателей пуст';

  @override
  String get call => 'Позвонить';

  @override
  String get writeEmail => 'Написать';

  @override
  String get groupTitle => 'Моя группа';

  @override
  String get noClassmates => 'В группе нет студентов';

  @override
  String get thisIsYou => 'Это вы';

  @override
  String studentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count студента',
      many: '$count студентов',
      few: '$count студента',
      one: '$count студент',
    );
    return '$_temp0';
  }

  @override
  String get elearningTitle => 'Эл. обучение';

  @override
  String materialsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count материала',
      many: '$count материалов',
      few: '$count материала',
      one: '$count материал',
      zero: 'нет материалов',
    );
    return '$_temp0';
  }

  @override
  String get noMaterials => 'Материалов пока нет';

  @override
  String get noMaterialsHint =>
      'Преподаватель ещё не загрузил файлы по этому предмету';

  @override
  String get download => 'Скачать';

  @override
  String get fileUnavailable => 'Файл недоступен в демо-режиме';

  @override
  String get testsTitle => 'Тесты';

  @override
  String get noTests => 'Доступных тестов нет';

  @override
  String get testAvailable => 'Доступен';

  @override
  String get testUpcoming => 'Скоро';

  @override
  String get testFinished => 'Пройден';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String questionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вопроса',
      many: '$count вопросов',
      few: '$count вопроса',
      one: '$count вопрос',
    );
    return '$_temp0';
  }

  @override
  String get openOnPortal => 'Открыть на портале';

  @override
  String get testOnPortalHint =>
      'Тест проходится на портале UNIVER+. Результат появится здесь.';

  @override
  String get newsTitle => 'Объявления';

  @override
  String get announcement => 'Объявление';

  @override
  String get noAnnouncements => 'Объявлений пока нет';

  @override
  String get important => 'Важно';

  @override
  String get messagesTitle => 'Сообщения';

  @override
  String get message => 'Сообщение';

  @override
  String get noMessages => 'Сообщений нет';

  @override
  String get replyOnPortalHint => 'Ответить можно на портале UNIVER+.';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанного',
      many: '$count непрочитанных',
      few: '$count непрочитанных',
      one: '$count непрочитанное',
    );
    return '$_temp0';
  }

  @override
  String get noUnread => 'Нет новых сообщений';

  @override
  String get journalTitle => 'Электронный журнал';

  @override
  String get noSubjects => 'В этом семестре нет предметов';

  @override
  String get journalTab => 'Журнал';

  @override
  String get vedomostTab => 'Ведомость';

  @override
  String get journalViewOnly =>
      'Только просмотр. Отметки выставляются на портале.';

  @override
  String get vedomostViewOnly =>
      'Только просмотр. Ведомость заполняется на портале.';

  @override
  String get noJournalLessons => 'Занятий в журнале пока нет';

  @override
  String get noStudents => 'В группе нет студентов';

  @override
  String journalWorkedOff(int count) {
    return 'из них отработанных НБ: $count';
  }

  @override
  String get markWorkedOff => 'НБ отработана';

  @override
  String markWorkedOffWith(String mark) {
    return 'НБ отработана, оценка $mark';
  }

  @override
  String get markAbsent => 'НБ, не отработана';

  @override
  String journalAttendance(int present, int total) {
    return 'Присутствовали $present из $total';
  }

  @override
  String get otrabotkiTitle => 'Отработки НБ';

  @override
  String get noOtrabotki => 'Отработок нет';

  @override
  String get otrabotkaPending => 'Ожидает';

  @override
  String get otrabotkaDone => 'Отработано';

  @override
  String missedOn(String date) {
    return 'Пропуск $date';
  }

  @override
  String doneOn(String date) {
    return 'отработано $date';
  }

  @override
  String get resourcesTitle => 'Мои эл. ресурсы';

  @override
  String get onPortal => 'Работа ППС';

  @override
  String get portalAttestation => 'Аттестация';

  @override
  String get portalScience => 'Научная деятельность';

  @override
  String get portalTests => 'Создание тестов';

  @override
  String get portalReports => 'Отчёты';

  @override
  String get roleStudent => 'Студент';

  @override
  String get roleTeacher => 'Преподаватель';

  @override
  String get personalData => 'Личные данные';

  @override
  String get recordBook => 'Номер зачётки';

  @override
  String get faculty => 'Институт / факультет';

  @override
  String get department => 'Направление';

  @override
  String get chair => 'Кафедра';

  @override
  String get group => 'Группа';

  @override
  String courseNumber(int course) {
    return '$course курс';
  }

  @override
  String get academicYearLabel => 'Учебный год';

  @override
  String get email => 'Эл. почта';

  @override
  String get phone => 'Телефон';

  @override
  String get settings => 'Настройки';

  @override
  String get changePassword => 'Сменить пароль';

  @override
  String changePasswordHint(int min) {
    return 'Пароль меняется и на портале UNIVER+. Не короче $min символов.';
  }

  @override
  String get oldPassword => 'Текущий пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get repeatPassword => 'Повторите новый пароль';

  @override
  String passwordTooShort(int min) {
    return 'Не короче $min символов';
  }

  @override
  String get passwordSameAsOld => 'Новый пароль совпадает с текущим';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают';

  @override
  String get passwordChanged => 'Пароль изменён';

  @override
  String get openPortal => 'Открыть портал';

  @override
  String get logout => 'Выйти';

  @override
  String get logoutConfirm => 'Выйти из аккаунта?';

  @override
  String get logoutHint => 'Сохранённые на устройстве данные будут удалены.';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get myQuestionnaire => 'Моя анкета';

  @override
  String get ratingPps => 'Рейтинг ППС';

  @override
  String get ratingKafedra => 'Рейтинг кафедр';

  @override
  String get noCriteria => 'Критерии на этот учебный год не заданы';

  @override
  String get totalBall => 'Итоговый балл';

  @override
  String get approved => 'Утверждено';

  @override
  String get notApproved => 'Не утверждено';

  @override
  String get occupationCategory => 'Категория должности';

  @override
  String get coef => 'коэф.';

  @override
  String get noRating => 'Рейтинг пока не сформирован';

  @override
  String get myTestsTab => 'Мои тесты';

  @override
  String get testSessionsTab => 'Сеансы';

  @override
  String get noTestSessions => 'Сеансов тестирования нет';

  @override
  String get inArchive => 'В архиве';

  @override
  String get noThemes => 'В тесте нет тем';

  @override
  String get noQuestions => 'В теме нет вопросов';

  @override
  String get noReports => 'Доступных отчётов нет';

  @override
  String get reportUnavailable => 'Ссылка на отчёт недоступна в демо-режиме';

  @override
  String additionalBall(String ball) {
    return 'Дополнительно: $ball';
  }

  @override
  String questionNumber(int n) {
    return 'Вопрос $n';
  }

  @override
  String get criteriaEditHint =>
      'Нажмите на пункт, чтобы отметить его или изменить.';

  @override
  String get criteriaLocked => 'Анкета утверждена — изменения запрещены.';

  @override
  String get criteriaItem => 'Пункт анкеты';

  @override
  String get itemDone => 'Выполнено';

  @override
  String get chooseVariant => 'Вариант';

  @override
  String get enterNumber => 'Количество N';

  @override
  String get proofs => 'Подтверждение';

  @override
  String get addLink => 'Добавить ссылку';

  @override
  String get proofRequiredHint =>
      'Для этого пункта обязателен документ или ссылка.';

  @override
  String get noProofs => 'Документов и ссылок нет';

  @override
  String get filesOnPortalHint =>
      'Документы-файлы загружаются на портале; здесь можно добавить ссылку.';

  @override
  String get variantRequired => 'Выберите вариант из списка';

  @override
  String get proofRequired => 'Добавление документа или ссылки обязательно';

  @override
  String get linkTitle => 'Название ссылки';

  @override
  String get linkUrl => 'URL ссылка';

  @override
  String get linkTitleRequired => 'Введите название ссылки';

  @override
  String get linkUrlRequired => 'Введите URL ссылку';

  @override
  String get linkAdded => 'Ссылка добавлена';

  @override
  String get saved => 'Сохранено';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get deleteConfirm => 'Удалить запись?';

  @override
  String get newTest => 'Новый тест';

  @override
  String get editTest => 'Изменить тест';

  @override
  String get testName => 'Название теста';

  @override
  String get testNameRequired => 'Введите название теста';

  @override
  String get note => 'Примечание';

  @override
  String get createdOn => 'Дата создания';

  @override
  String get newTheme => 'Новая тема';

  @override
  String get editTheme => 'Изменить тему';

  @override
  String get themeName => 'Название темы';

  @override
  String get themeNameRequired => 'Введите название темы';

  @override
  String get newQuestion => 'Новый вопрос';

  @override
  String get editQuestion => 'Вопрос';

  @override
  String get questionText => 'Вопрос';

  @override
  String get answersHint => 'Заполните варианты ответа и отметьте правильный.';

  @override
  String get rightAnswerRequired => 'Отметьте правильный ответ';

  @override
  String numberRange(int max) {
    return 'Количество должно быть от 1 до $max';
  }

  @override
  String answerRequired(int n) {
    return 'Введите ответ $n';
  }

  @override
  String answerN(int n) {
    return 'Ответ $n';
  }

  @override
  String get lessonTitle => 'Занятие';

  @override
  String get lessonEnded => 'Занятие закончилось';

  @override
  String get lessonDate => 'Дата';

  @override
  String get lessonTime => 'Время';

  @override
  String get lessonRoom => 'Аудитория';

  @override
  String get lessonTeacher => 'Преподаватель';

  @override
  String get lessonGroup => 'Группа';

  @override
  String get lessonWeek => 'Неделя';

  @override
  String get everyWeek => 'Каждую неделю';

  @override
  String get lessonAllOfSubject => 'Все занятия по предмету';

  @override
  String get lessonThis => 'Это занятие';

  @override
  String get lessonMaterials => 'Материалы курса';

  @override
  String get lessonNotFound => 'Занятие не найдено в расписании';

  @override
  String lessonOpenJournal(String group) {
    return 'Журнал группы $group';
  }
}
