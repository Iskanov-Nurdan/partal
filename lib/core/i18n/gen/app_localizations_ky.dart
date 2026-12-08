// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kirghiz Kyrgyz (`ky`).
class AppLocalizationsKy extends AppLocalizations {
  AppLocalizationsKy([String locale = 'ky']) : super(locale);

  @override
  String get appTitle => 'ОшТУ Портал';

  @override
  String get universityName => 'Ош технологиялык университети';

  @override
  String get universityShort => 'ОшТУ';

  @override
  String get loginTitle => 'Кирүү';

  @override
  String get loginSubtitle => 'Логин жана сырсөз — UNIVER+ порталындагыдай';

  @override
  String get loginField => 'Логин';

  @override
  String get passwordField => 'Сырсөз';

  @override
  String get loginButton => 'Кирүү';

  @override
  String get showPassword => 'Сырсөздү көрсөтүү';

  @override
  String get hidePassword => 'Сырсөздү жашыруу';

  @override
  String get fieldRequired => 'Милдеттүү талаа';

  @override
  String get captchaTitle => 'Сүрөттөгү код';

  @override
  String get captchaField => 'Кодду жазыңыз';

  @override
  String get captchaRefresh => 'Башка сүрөт';

  @override
  String get demoHint => 'Демо-режим: student / student же teacher / teacher';

  @override
  String get sessionExpired => 'Сессия бүттү, кайра кириңиз';

  @override
  String get language => 'Тил';

  @override
  String get langRu => 'Орусча';

  @override
  String get langKy => 'Кыргызча';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Системадагыдай';

  @override
  String get themeLight => 'Жарык';

  @override
  String get themeDark => 'Караңгы';

  @override
  String get errorNetwork => 'Интернет байланышы жок';

  @override
  String get errorPortal =>
      'Портал убактылуу иштебей жатат, кийинчерээк аракет кылыңыз';

  @override
  String get errorInvalidCredentials => 'Логин же сырсөз туура эмес';

  @override
  String get errorInvalidCaptcha => 'Сүрөттөгү код туура эмес';

  @override
  String get errorInvalidOldPassword => 'Учурдагы сырсөз туура эмес';

  @override
  String get errorUnauthorized => 'Сессия бүттү, кайра кириңиз';

  @override
  String errorServer(int code) {
    return 'Сервер катасы ($code)';
  }

  @override
  String get errorUnknown => 'Бир нерсе туура эмес болду';

  @override
  String get retry => 'Кайталоо';

  @override
  String get emptyTitle => 'Азырынча бош';

  @override
  String get notFound => 'Табылган жок';

  @override
  String offlineBanner(String date) {
    return 'Тармак жок. Маалымат $date боюнча';
  }

  @override
  String get cannotOpenLink => 'Шилтемени ачуу мүмкүн болгон жок';

  @override
  String get navHome => 'Башкы';

  @override
  String get navSchedule => 'Жадыбал';

  @override
  String get navGrades => 'Баалар';

  @override
  String get navNews => 'Жаңылыктар';

  @override
  String get navProfile => 'Профиль';

  @override
  String get navJournal => 'Журнал';

  @override
  String get welcome => 'Кош келиңиз!';

  @override
  String get nextLesson => 'Жакынкы сабак';

  @override
  String get noUpcomingLessons => 'Бул жумада башка сабак жок';

  @override
  String get session => 'Сессия';

  @override
  String get academicPerformance => 'Үлгүрүү';

  @override
  String get openGradebook => 'Зачётка';

  @override
  String get details => 'Кененирээк';

  @override
  String get services => 'Кызматтар';

  @override
  String get latestNews => 'Жарыялар';

  @override
  String get all => 'Баары';

  @override
  String get semesterInProgress => 'Семестр жүрүп жатат';

  @override
  String modulesSet(int done, int total) {
    return '1-модуль: $done / $total';
  }

  @override
  String subjectsCount(int count) {
    return '$count сабак';
  }

  @override
  String noAdmissionCount(int count) {
    return 'Уруксатсыз: $count';
  }

  @override
  String get admissionTitle => 'Сессияга уруксат';

  @override
  String get admissionYes => 'Уруксат бар';

  @override
  String get admissionNo => 'Уруксат жок';

  @override
  String get admissionAcademic => 'Академиялык уруксат';

  @override
  String get admissionContract => 'Келишим боюнча уруксат';

  @override
  String get admissionOpen => 'Бар';

  @override
  String get admissionClosed => 'Жок';

  @override
  String get admissionReason => 'Себеби';

  @override
  String get openContract => 'Келишимди ачуу';

  @override
  String get thisWeek => 'Ушул жума';

  @override
  String get today => 'Бүгүн';

  @override
  String get yesterday => 'Кечээ';

  @override
  String get tomorrow => 'Эртең';

  @override
  String get lessonsDoneToday => 'Бүгүнкү сабактар бүттү';

  @override
  String get noLessonsWeek => 'Жакынкы жумада сабак жок';

  @override
  String get prevWeek => 'Мурунку жума';

  @override
  String get nextWeek => 'Кийинки жума';

  @override
  String get noLessons => 'Сабак жок';

  @override
  String get noLessonsHint => 'Бул күнү жадыбал боюнча сабак жок';

  @override
  String get lessonNow => 'Азыр жүрүп жатат';

  @override
  String lessonNowLeft(int minutes) {
    return 'Азыр жүрүп жатат · дагы $minutes мүн';
  }

  @override
  String startsInMinutes(int minutes) {
    return '$minutes мүнөттөн кийин';
  }

  @override
  String todayAt(String time) {
    return 'Бүгүн саат $time';
  }

  @override
  String tomorrowAt(String time) {
    return 'Эртең саат $time';
  }

  @override
  String breakMinutes(int minutes) {
    return 'Тыныгуу · $minutes мүн';
  }

  @override
  String pairNumber(int n) {
    return '$n-сабак';
  }

  @override
  String pairRange(int from, int to) {
    return '$from–$to-сабактар';
  }

  @override
  String subgroup(int n) {
    return '$n-топча';
  }

  @override
  String get weekOdd => 'Алымы';

  @override
  String get weekEven => 'Бөлүмү';

  @override
  String room(String room) {
    return '$room-ауд.';
  }

  @override
  String get lessonLecture => 'Лекция';

  @override
  String get lessonPractice => 'Практика';

  @override
  String get lessonLab => 'Лабораториялык';

  @override
  String get lessonOther => 'Сабак';

  @override
  String get gradesTitle => 'Үлгүрүү';

  @override
  String get noSemesters => 'Семестрлер боюнча маалымат жок';

  @override
  String get noDisciplines => 'Бул семестрде сабак жок';

  @override
  String get module1 => '1-модуль';

  @override
  String get module2 => '2-модуль';

  @override
  String get examScore => 'Экзамен';

  @override
  String get totalScoreShort => 'жыйынтык';

  @override
  String get noFinalGrade => 'Жыйынтык азырынча жок';

  @override
  String get noAdmissionNb => 'Уруксат жок (НБ)';

  @override
  String get averageTotal => 'Орточо жыйынтык балл';

  @override
  String get finalsSet => 'Жыйынтык коюлду';

  @override
  String get noAdmissionShort => 'Уруксатсыз';

  @override
  String get contractTitle => 'Келишим';

  @override
  String get contractRemaining => 'Төлөнө турган калдык';

  @override
  String get contractPaid => 'Келишим төлөндү';

  @override
  String get paidInFull => 'Төлөндү';

  @override
  String get contractSum => 'Келишимдин суммасы';

  @override
  String get contractPaidSum => 'Төлөндү';

  @override
  String paidPercent(int percent) {
    return '$percent% төлөндү';
  }

  @override
  String get paymentHistory => 'Төлөмдөр тарыхы';

  @override
  String get noPayments => 'Азырынча төлөм жок';

  @override
  String get payment => 'Төлөм';

  @override
  String get contractNote =>
      'ОшТУнун бухгалтериясынын маалыматы. Төлөм — университеттин реквизиттери боюнча, тиркемеде төлөм жок.';

  @override
  String get currencySom => 'сом';

  @override
  String get teachersTitle => 'Окутуучулар';

  @override
  String get noTeachers => 'Окутуучулардын тизмеси бош';

  @override
  String get call => 'Чалуу';

  @override
  String get writeEmail => 'Жазуу';

  @override
  String get groupTitle => 'Менин тайпам';

  @override
  String get noClassmates => 'Тайпада студент жок';

  @override
  String get thisIsYou => 'Бул сиз';

  @override
  String studentsCount(int count) {
    return '$count студент';
  }

  @override
  String get elearningTitle => 'Эл. окутуу';

  @override
  String materialsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count материал',
      zero: 'материал жок',
    );
    return '$_temp0';
  }

  @override
  String get noMaterials => 'Азырынча материал жок';

  @override
  String get noMaterialsHint => 'Окутуучу бул сабак боюнча файл жүктөй элек';

  @override
  String get download => 'Жүктөп алуу';

  @override
  String get fileUnavailable => 'Демо-режимде файл жеткиликсиз';

  @override
  String get testsTitle => 'Тесттер';

  @override
  String get noTests => 'Жеткиликтүү тест жок';

  @override
  String get testAvailable => 'Жеткиликтүү';

  @override
  String get testUpcoming => 'Жакында';

  @override
  String get testFinished => 'Тапшырылды';

  @override
  String minutesShort(int minutes) {
    return '$minutes мүн';
  }

  @override
  String questionsCount(int count) {
    return '$count суроо';
  }

  @override
  String get openOnPortal => 'Порталда ачуу';

  @override
  String get testOnPortalHint =>
      'Тест UNIVER+ порталында тапшырылат. Жыйынтык ушул жерде чыгат.';

  @override
  String get newsTitle => 'Жарыялар';

  @override
  String get announcement => 'Жарыя';

  @override
  String get noAnnouncements => 'Азырынча жарыя жок';

  @override
  String get important => 'Маанилүү';

  @override
  String get messagesTitle => 'Билдирүүлөр';

  @override
  String get message => 'Билдирүү';

  @override
  String get noMessages => 'Билдирүү жок';

  @override
  String get replyOnPortalHint => 'Жоопту UNIVER+ порталынан жазсаңыз болот.';

  @override
  String unreadCount(int count) {
    return '$count окула элек';
  }

  @override
  String get noUnread => 'Жаңы билдирүү жок';

  @override
  String get journalTitle => 'Электрондук журнал';

  @override
  String get noSubjects => 'Бул семестрде сабак жок';

  @override
  String get journalTab => 'Журнал';

  @override
  String get vedomostTab => 'Ведомость';

  @override
  String get journalViewOnly => 'Көрүү гана. Белгилер порталда коюлат.';

  @override
  String get vedomostViewOnly => 'Көрүү гана. Ведомость порталда толтурулат.';

  @override
  String get noJournalLessons => 'Журналда азырынча сабак жок';

  @override
  String get noStudents => 'Тайпада студент жок';

  @override
  String journalWorkedOff(int count) {
    return 'анын ичинде иштелген НБ: $count';
  }

  @override
  String get markWorkedOff => 'НБ иштелди';

  @override
  String markWorkedOffWith(String mark) {
    return 'НБ иштелди, баа $mark';
  }

  @override
  String get markAbsent => 'НБ, иштеле элек';

  @override
  String journalAttendance(int present, int total) {
    return '$total студенттен $present катышты';
  }

  @override
  String get otrabotkiTitle => 'НБ иштеп берүү';

  @override
  String get noOtrabotki => 'Иштеп берүү жок';

  @override
  String get otrabotkaPending => 'Күтүүдө';

  @override
  String get otrabotkaDone => 'Иштелди';

  @override
  String missedOn(String date) {
    return 'Калтырылган: $date';
  }

  @override
  String doneOn(String date) {
    return 'иштелди: $date';
  }

  @override
  String get resourcesTitle => 'Менин эл. ресурстарым';

  @override
  String get onPortal => 'ПОК иши';

  @override
  String get portalAttestation => 'Аттестация';

  @override
  String get portalScience => 'Илимий иш';

  @override
  String get portalTests => 'Тест түзүү';

  @override
  String get portalReports => 'Отчёттор';

  @override
  String get roleStudent => 'Студент';

  @override
  String get roleTeacher => 'Окутуучу';

  @override
  String get personalData => 'Жеке маалымат';

  @override
  String get recordBook => 'Зачётканын номери';

  @override
  String get faculty => 'Институт / факультет';

  @override
  String get department => 'Багыт';

  @override
  String get chair => 'Кафедра';

  @override
  String get group => 'Тайпа';

  @override
  String courseNumber(int course) {
    return '$course-курс';
  }

  @override
  String get academicYearLabel => 'Окуу жылы';

  @override
  String get email => 'Эл. почта';

  @override
  String get phone => 'Телефон';

  @override
  String get settings => 'Жөндөөлөр';

  @override
  String get changePassword => 'Сырсөздү өзгөртүү';

  @override
  String changePasswordHint(int min) {
    return 'Сырсөз UNIVER+ порталында да өзгөрөт. Кеминде $min белги.';
  }

  @override
  String get oldPassword => 'Учурдагы сырсөз';

  @override
  String get newPassword => 'Жаңы сырсөз';

  @override
  String get repeatPassword => 'Жаңы сырсөздү кайталаңыз';

  @override
  String passwordTooShort(int min) {
    return 'Кеминде $min белги';
  }

  @override
  String get passwordSameAsOld => 'Жаңы сырсөз учурдагы менен бирдей';

  @override
  String get passwordsDontMatch => 'Сырсөздөр дал келбейт';

  @override
  String get passwordChanged => 'Сырсөз өзгөртүлдү';

  @override
  String get openPortal => 'Порталды ачуу';

  @override
  String get logout => 'Чыгуу';

  @override
  String get logoutConfirm => 'Аккаунттан чыгасызбы?';

  @override
  String get logoutHint => 'Түзмөктө сакталган маалымат өчүрүлөт.';

  @override
  String get cancel => 'Жокко чыгаруу';

  @override
  String get save => 'Сактоо';

  @override
  String get myQuestionnaire => 'Менин анкетам';

  @override
  String get ratingPps => 'ПОК рейтинги';

  @override
  String get ratingKafedra => 'Кафедралар рейтинги';

  @override
  String get noCriteria => 'Бул окуу жылына критерийлер берилген эмес';

  @override
  String get totalBall => 'Жыйынтык балл';

  @override
  String get approved => 'Бекитилди';

  @override
  String get notApproved => 'Бекитиле элек';

  @override
  String get occupationCategory => 'Кызмат категориясы';

  @override
  String get coef => 'коэф.';

  @override
  String get noRating => 'Рейтинг азырынча түзүлө элек';

  @override
  String get myTestsTab => 'Менин тесттерим';

  @override
  String get testSessionsTab => 'Сеанстар';

  @override
  String get noTestSessions => 'Тестирлөө сеанстары жок';

  @override
  String get inArchive => 'Архивде';

  @override
  String get noThemes => 'Тестте тема жок';

  @override
  String get noQuestions => 'Темада суроо жок';

  @override
  String get noReports => 'Жеткиликтүү отчёт жок';

  @override
  String get reportUnavailable => 'Демо-режимде отчёттун шилтемеси жеткиликсиз';

  @override
  String additionalBall(String ball) {
    return 'Кошумча: $ball';
  }

  @override
  String questionNumber(int n) {
    return '$n-суроо';
  }

  @override
  String get criteriaEditHint => 'Белгилөө же өзгөртүү үчүн пунктту басыңыз.';

  @override
  String get criteriaLocked => 'Анкета бекитилген — өзгөртүүгө болбойт.';

  @override
  String get criteriaItem => 'Анкетанын пункту';

  @override
  String get itemDone => 'Аткарылды';

  @override
  String get chooseVariant => 'Вариант';

  @override
  String get enterNumber => 'Саны N';

  @override
  String get proofs => 'Тастыктоо';

  @override
  String get addLink => 'Шилтеме кошуу';

  @override
  String get proofRequiredHint =>
      'Бул пункт үчүн документ же шилтеме милдеттүү.';

  @override
  String get noProofs => 'Документ жана шилтеме жок';

  @override
  String get filesOnPortalHint =>
      'Файлдар порталда жүктөлөт; бул жерде шилтеме кошсо болот.';

  @override
  String get variantRequired => 'Тизмеден вариант тандаңыз';

  @override
  String get proofRequired => 'Документ же шилтеме кошуу милдеттүү';

  @override
  String get linkTitle => 'Шилтеменин аталышы';

  @override
  String get linkUrl => 'URL шилтеме';

  @override
  String get linkTitleRequired => 'Шилтеменин аталышын жазыңыз';

  @override
  String get linkUrlRequired => 'URL шилтемени жазыңыз';

  @override
  String get linkAdded => 'Шилтеме кошулду';

  @override
  String get saved => 'Сакталды';

  @override
  String get delete => 'Өчүрүү';

  @override
  String get edit => 'Өзгөртүү';

  @override
  String get deleteConfirm => 'Жазууну өчүрөсүзбү?';

  @override
  String get newTest => 'Жаңы тест';

  @override
  String get editTest => 'Тестти өзгөртүү';

  @override
  String get testName => 'Тесттин аталышы';

  @override
  String get testNameRequired => 'Тесттин аталышын жазыңыз';

  @override
  String get note => 'Эскертүү';

  @override
  String get createdOn => 'Түзүлгөн күнү';

  @override
  String get newTheme => 'Жаңы тема';

  @override
  String get editTheme => 'Теманы өзгөртүү';

  @override
  String get themeName => 'Теманын аталышы';

  @override
  String get themeNameRequired => 'Теманын аталышын жазыңыз';

  @override
  String get newQuestion => 'Жаңы суроо';

  @override
  String get editQuestion => 'Суроо';

  @override
  String get questionText => 'Суроо';

  @override
  String get answersHint =>
      'Жооптордун варианттарын толтуруп, туурасын белгилеңиз.';

  @override
  String get rightAnswerRequired => 'Туура жоопту белгилеңиз';

  @override
  String numberRange(int max) {
    return 'Саны 1ден $maxга чейин болушу керек';
  }

  @override
  String answerRequired(int n) {
    return '$n-жоопту жазыңыз';
  }

  @override
  String answerN(int n) {
    return '$n-жооп';
  }

  @override
  String get lessonTitle => 'Сабак';

  @override
  String get lessonEnded => 'Сабак бүттү';

  @override
  String get lessonDate => 'Күнү';

  @override
  String get lessonTime => 'Убактысы';

  @override
  String get lessonRoom => 'Аудитория';

  @override
  String get lessonTeacher => 'Окутуучу';

  @override
  String get lessonGroup => 'Топ';

  @override
  String get lessonWeek => 'Жума';

  @override
  String get everyWeek => 'Ар жума сайын';

  @override
  String get lessonAllOfSubject => 'Предмет боюнча бардык сабактар';

  @override
  String get lessonThis => 'Ушул сабак';

  @override
  String get lessonMaterials => 'Курстун материалдары';

  @override
  String get lessonNotFound => 'Сабак расписаниеден табылган жок';

  @override
  String lessonOpenJournal(String group) {
    return '$group тобунун журналы';
  }
}
