import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ky.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ky'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'ОшТУ Портал'**
  String get appTitle;

  /// No description provided for @universityName.
  ///
  /// In ru, this message translates to:
  /// **'Ошский технологический университет'**
  String get universityName;

  /// No description provided for @universityShort.
  ///
  /// In ru, this message translates to:
  /// **'ОшТУ'**
  String get universityShort;

  /// No description provided for @loginTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вход'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Логин и пароль — те же, что на портале UNIVER+'**
  String get loginSubtitle;

  /// No description provided for @loginField.
  ///
  /// In ru, this message translates to:
  /// **'Логин'**
  String get loginField;

  /// No description provided for @passwordField.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get passwordField;

  /// No description provided for @loginButton.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get loginButton;

  /// No description provided for @showPassword.
  ///
  /// In ru, this message translates to:
  /// **'Показать пароль'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In ru, this message translates to:
  /// **'Скрыть пароль'**
  String get hidePassword;

  /// No description provided for @fieldRequired.
  ///
  /// In ru, this message translates to:
  /// **'Обязательное поле'**
  String get fieldRequired;

  /// No description provided for @captchaTitle.
  ///
  /// In ru, this message translates to:
  /// **'Код с картинки'**
  String get captchaTitle;

  /// No description provided for @captchaField.
  ///
  /// In ru, this message translates to:
  /// **'Введите код'**
  String get captchaField;

  /// No description provided for @captchaRefresh.
  ///
  /// In ru, this message translates to:
  /// **'Другая картинка'**
  String get captchaRefresh;

  /// No description provided for @demoHint.
  ///
  /// In ru, this message translates to:
  /// **'Демо-режим: student / student или teacher / teacher'**
  String get demoHint;

  /// No description provided for @sessionExpired.
  ///
  /// In ru, this message translates to:
  /// **'Сессия истекла, войдите снова'**
  String get sessionExpired;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @langRu.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get langRu;

  /// No description provided for @langKy.
  ///
  /// In ru, this message translates to:
  /// **'Кыргызча'**
  String get langKy;

  /// No description provided for @theme.
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Как в системе'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @errorNetwork.
  ///
  /// In ru, this message translates to:
  /// **'Нет подключения к интернету'**
  String get errorNetwork;

  /// No description provided for @errorPortal.
  ///
  /// In ru, this message translates to:
  /// **'Портал временно недоступен, попробуйте позже'**
  String get errorPortal;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In ru, this message translates to:
  /// **'Неверный логин или пароль'**
  String get errorInvalidCredentials;

  /// No description provided for @errorInvalidCaptcha.
  ///
  /// In ru, this message translates to:
  /// **'Неверный код с картинки'**
  String get errorInvalidCaptcha;

  /// No description provided for @errorInvalidOldPassword.
  ///
  /// In ru, this message translates to:
  /// **'Текущий пароль указан неверно'**
  String get errorInvalidOldPassword;

  /// No description provided for @errorUnauthorized.
  ///
  /// In ru, this message translates to:
  /// **'Сессия истекла, войдите снова'**
  String get errorUnauthorized;

  /// No description provided for @errorServer.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка сервера ({code})'**
  String errorServer(int code);

  /// No description provided for @errorUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так'**
  String get errorUnknown;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;

  /// No description provided for @emptyTitle.
  ///
  /// In ru, this message translates to:
  /// **'Здесь пока пусто'**
  String get emptyTitle;

  /// No description provided for @notFound.
  ///
  /// In ru, this message translates to:
  /// **'Не найдено'**
  String get notFound;

  /// No description provided for @offlineBanner.
  ///
  /// In ru, this message translates to:
  /// **'Нет сети. Данные от {date}'**
  String offlineBanner(String date);

  /// No description provided for @cannotOpenLink.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть ссылку'**
  String get cannotOpenLink;

  /// No description provided for @navHome.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navHome;

  /// No description provided for @navSchedule.
  ///
  /// In ru, this message translates to:
  /// **'Расписание'**
  String get navSchedule;

  /// No description provided for @navGrades.
  ///
  /// In ru, this message translates to:
  /// **'Оценки'**
  String get navGrades;

  /// No description provided for @navNews.
  ///
  /// In ru, this message translates to:
  /// **'Новости'**
  String get navNews;

  /// No description provided for @navProfile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get navProfile;

  /// No description provided for @navJournal.
  ///
  /// In ru, this message translates to:
  /// **'Журнал'**
  String get navJournal;

  /// No description provided for @welcome.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать!'**
  String get welcome;

  /// No description provided for @nextLesson.
  ///
  /// In ru, this message translates to:
  /// **'Ближайшая пара'**
  String get nextLesson;

  /// No description provided for @noUpcomingLessons.
  ///
  /// In ru, this message translates to:
  /// **'На этой неделе пар больше нет'**
  String get noUpcomingLessons;

  /// No description provided for @session.
  ///
  /// In ru, this message translates to:
  /// **'Сессия'**
  String get session;

  /// No description provided for @academicPerformance.
  ///
  /// In ru, this message translates to:
  /// **'Успеваемость'**
  String get academicPerformance;

  /// No description provided for @openGradebook.
  ///
  /// In ru, this message translates to:
  /// **'Зачётка'**
  String get openGradebook;

  /// No description provided for @details.
  ///
  /// In ru, this message translates to:
  /// **'Подробнее'**
  String get details;

  /// No description provided for @services.
  ///
  /// In ru, this message translates to:
  /// **'Сервисы'**
  String get services;

  /// No description provided for @latestNews.
  ///
  /// In ru, this message translates to:
  /// **'Объявления'**
  String get latestNews;

  /// No description provided for @all.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get all;

  /// No description provided for @semesterInProgress.
  ///
  /// In ru, this message translates to:
  /// **'Идёт семестр'**
  String get semesterInProgress;

  /// No description provided for @modulesSet.
  ///
  /// In ru, this message translates to:
  /// **'Модуль 1: {done} из {total}'**
  String modulesSet(int done, int total);

  /// No description provided for @subjectsCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} предмет} few{{count} предмета} many{{count} предметов} other{{count} предмета}}'**
  String subjectsCount(int count);

  /// No description provided for @noAdmissionCount.
  ///
  /// In ru, this message translates to:
  /// **'Без допуска: {count}'**
  String noAdmissionCount(int count);

  /// No description provided for @admissionTitle.
  ///
  /// In ru, this message translates to:
  /// **'Допуск к сессии'**
  String get admissionTitle;

  /// No description provided for @admissionYes.
  ///
  /// In ru, this message translates to:
  /// **'Допущен'**
  String get admissionYes;

  /// No description provided for @admissionNo.
  ///
  /// In ru, this message translates to:
  /// **'Не допущен'**
  String get admissionNo;

  /// No description provided for @admissionAcademic.
  ///
  /// In ru, this message translates to:
  /// **'Академический допуск'**
  String get admissionAcademic;

  /// No description provided for @admissionContract.
  ///
  /// In ru, this message translates to:
  /// **'Допуск по контракту'**
  String get admissionContract;

  /// No description provided for @admissionOpen.
  ///
  /// In ru, this message translates to:
  /// **'Есть'**
  String get admissionOpen;

  /// No description provided for @admissionClosed.
  ///
  /// In ru, this message translates to:
  /// **'Нет'**
  String get admissionClosed;

  /// No description provided for @admissionReason.
  ///
  /// In ru, this message translates to:
  /// **'Причина'**
  String get admissionReason;

  /// No description provided for @openContract.
  ///
  /// In ru, this message translates to:
  /// **'Открыть контракт'**
  String get openContract;

  /// No description provided for @thisWeek.
  ///
  /// In ru, this message translates to:
  /// **'Эта неделя'**
  String get thisWeek;

  /// No description provided for @today.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ru, this message translates to:
  /// **'Вчера'**
  String get yesterday;

  /// No description provided for @tomorrow.
  ///
  /// In ru, this message translates to:
  /// **'Завтра'**
  String get tomorrow;

  /// No description provided for @lessonsDoneToday.
  ///
  /// In ru, this message translates to:
  /// **'На сегодня пары закончились'**
  String get lessonsDoneToday;

  /// No description provided for @noLessonsWeek.
  ///
  /// In ru, this message translates to:
  /// **'На ближайшую неделю пар нет'**
  String get noLessonsWeek;

  /// No description provided for @prevWeek.
  ///
  /// In ru, this message translates to:
  /// **'Предыдущая неделя'**
  String get prevWeek;

  /// No description provided for @nextWeek.
  ///
  /// In ru, this message translates to:
  /// **'Следующая неделя'**
  String get nextWeek;

  /// No description provided for @noLessons.
  ///
  /// In ru, this message translates to:
  /// **'Пар нет'**
  String get noLessons;

  /// No description provided for @noLessonsHint.
  ///
  /// In ru, this message translates to:
  /// **'В этот день занятий по расписанию нет'**
  String get noLessonsHint;

  /// No description provided for @lessonNow.
  ///
  /// In ru, this message translates to:
  /// **'Идёт сейчас'**
  String get lessonNow;

  /// No description provided for @lessonNowLeft.
  ///
  /// In ru, this message translates to:
  /// **'Идёт сейчас · ещё {minutes} мин'**
  String lessonNowLeft(int minutes);

  /// No description provided for @startsInMinutes.
  ///
  /// In ru, this message translates to:
  /// **'Через {minutes} мин'**
  String startsInMinutes(int minutes);

  /// No description provided for @todayAt.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня в {time}'**
  String todayAt(String time);

  /// No description provided for @tomorrowAt.
  ///
  /// In ru, this message translates to:
  /// **'Завтра в {time}'**
  String tomorrowAt(String time);

  /// No description provided for @breakMinutes.
  ///
  /// In ru, this message translates to:
  /// **'Перерыв · {minutes} мин'**
  String breakMinutes(int minutes);

  /// No description provided for @pairNumber.
  ///
  /// In ru, this message translates to:
  /// **'{n} пара'**
  String pairNumber(int n);

  /// No description provided for @pairRange.
  ///
  /// In ru, this message translates to:
  /// **'{from}–{to} пары'**
  String pairRange(int from, int to);

  /// No description provided for @subgroup.
  ///
  /// In ru, this message translates to:
  /// **'{n} подгруппа'**
  String subgroup(int n);

  /// No description provided for @weekOdd.
  ///
  /// In ru, this message translates to:
  /// **'Числитель'**
  String get weekOdd;

  /// No description provided for @weekEven.
  ///
  /// In ru, this message translates to:
  /// **'Знаменатель'**
  String get weekEven;

  /// No description provided for @room.
  ///
  /// In ru, this message translates to:
  /// **'ауд. {room}'**
  String room(String room);

  /// No description provided for @lessonLecture.
  ///
  /// In ru, this message translates to:
  /// **'Лекция'**
  String get lessonLecture;

  /// No description provided for @lessonPractice.
  ///
  /// In ru, this message translates to:
  /// **'Практика'**
  String get lessonPractice;

  /// No description provided for @lessonLab.
  ///
  /// In ru, this message translates to:
  /// **'Лабораторная'**
  String get lessonLab;

  /// No description provided for @lessonOther.
  ///
  /// In ru, this message translates to:
  /// **'Занятие'**
  String get lessonOther;

  /// No description provided for @gradesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Успеваемость'**
  String get gradesTitle;

  /// No description provided for @noSemesters.
  ///
  /// In ru, this message translates to:
  /// **'Нет данных о семестрах'**
  String get noSemesters;

  /// No description provided for @noDisciplines.
  ///
  /// In ru, this message translates to:
  /// **'В этом семестре нет предметов'**
  String get noDisciplines;

  /// No description provided for @module1.
  ///
  /// In ru, this message translates to:
  /// **'Модуль 1'**
  String get module1;

  /// No description provided for @module2.
  ///
  /// In ru, this message translates to:
  /// **'Модуль 2'**
  String get module2;

  /// No description provided for @examScore.
  ///
  /// In ru, this message translates to:
  /// **'Экзамен'**
  String get examScore;

  /// No description provided for @totalScoreShort.
  ///
  /// In ru, this message translates to:
  /// **'итог'**
  String get totalScoreShort;

  /// No description provided for @noFinalGrade.
  ///
  /// In ru, this message translates to:
  /// **'Итога пока нет'**
  String get noFinalGrade;

  /// No description provided for @noAdmissionNb.
  ///
  /// In ru, this message translates to:
  /// **'Нет допуска (НБ)'**
  String get noAdmissionNb;

  /// No description provided for @averageTotal.
  ///
  /// In ru, this message translates to:
  /// **'Средний итоговый балл'**
  String get averageTotal;

  /// No description provided for @finalsSet.
  ///
  /// In ru, this message translates to:
  /// **'Итоги выставлены'**
  String get finalsSet;

  /// No description provided for @noAdmissionShort.
  ///
  /// In ru, this message translates to:
  /// **'Без допуска'**
  String get noAdmissionShort;

  /// No description provided for @contractTitle.
  ///
  /// In ru, this message translates to:
  /// **'Контракт'**
  String get contractTitle;

  /// No description provided for @contractRemaining.
  ///
  /// In ru, this message translates to:
  /// **'Осталось оплатить'**
  String get contractRemaining;

  /// No description provided for @contractPaid.
  ///
  /// In ru, this message translates to:
  /// **'Контракт оплачен'**
  String get contractPaid;

  /// No description provided for @paidInFull.
  ///
  /// In ru, this message translates to:
  /// **'Оплачено'**
  String get paidInFull;

  /// No description provided for @contractSum.
  ///
  /// In ru, this message translates to:
  /// **'Сумма контракта'**
  String get contractSum;

  /// No description provided for @contractPaidSum.
  ///
  /// In ru, this message translates to:
  /// **'Оплачено'**
  String get contractPaidSum;

  /// No description provided for @paidPercent.
  ///
  /// In ru, this message translates to:
  /// **'Оплачено {percent}%'**
  String paidPercent(int percent);

  /// No description provided for @paymentHistory.
  ///
  /// In ru, this message translates to:
  /// **'История платежей'**
  String get paymentHistory;

  /// No description provided for @noPayments.
  ///
  /// In ru, this message translates to:
  /// **'Платежей пока нет'**
  String get noPayments;

  /// No description provided for @payment.
  ///
  /// In ru, this message translates to:
  /// **'Платёж'**
  String get payment;

  /// No description provided for @contractNote.
  ///
  /// In ru, this message translates to:
  /// **'Данные бухгалтерии ОшТУ. Оплата — по реквизитам вуза, в приложении платежей нет.'**
  String get contractNote;

  /// No description provided for @currencySom.
  ///
  /// In ru, this message translates to:
  /// **'сом'**
  String get currencySom;

  /// No description provided for @teachersTitle.
  ///
  /// In ru, this message translates to:
  /// **'Преподаватели'**
  String get teachersTitle;

  /// No description provided for @noTeachers.
  ///
  /// In ru, this message translates to:
  /// **'Список преподавателей пуст'**
  String get noTeachers;

  /// No description provided for @call.
  ///
  /// In ru, this message translates to:
  /// **'Позвонить'**
  String get call;

  /// No description provided for @writeEmail.
  ///
  /// In ru, this message translates to:
  /// **'Написать'**
  String get writeEmail;

  /// No description provided for @groupTitle.
  ///
  /// In ru, this message translates to:
  /// **'Моя группа'**
  String get groupTitle;

  /// No description provided for @noClassmates.
  ///
  /// In ru, this message translates to:
  /// **'В группе нет студентов'**
  String get noClassmates;

  /// No description provided for @thisIsYou.
  ///
  /// In ru, this message translates to:
  /// **'Это вы'**
  String get thisIsYou;

  /// No description provided for @studentsCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} студент} few{{count} студента} many{{count} студентов} other{{count} студента}}'**
  String studentsCount(int count);

  /// No description provided for @elearningTitle.
  ///
  /// In ru, this message translates to:
  /// **'Эл. обучение'**
  String get elearningTitle;

  /// No description provided for @materialsCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, =0{нет материалов} one{{count} материал} few{{count} материала} many{{count} материалов} other{{count} материала}}'**
  String materialsCount(int count);

  /// No description provided for @noMaterials.
  ///
  /// In ru, this message translates to:
  /// **'Материалов пока нет'**
  String get noMaterials;

  /// No description provided for @noMaterialsHint.
  ///
  /// In ru, this message translates to:
  /// **'Преподаватель ещё не загрузил файлы по этому предмету'**
  String get noMaterialsHint;

  /// No description provided for @download.
  ///
  /// In ru, this message translates to:
  /// **'Скачать'**
  String get download;

  /// No description provided for @fileUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Файл недоступен в демо-режиме'**
  String get fileUnavailable;

  /// No description provided for @testsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Тесты'**
  String get testsTitle;

  /// No description provided for @noTests.
  ///
  /// In ru, this message translates to:
  /// **'Доступных тестов нет'**
  String get noTests;

  /// No description provided for @testAvailable.
  ///
  /// In ru, this message translates to:
  /// **'Доступен'**
  String get testAvailable;

  /// No description provided for @testUpcoming.
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get testUpcoming;

  /// No description provided for @testFinished.
  ///
  /// In ru, this message translates to:
  /// **'Пройден'**
  String get testFinished;

  /// No description provided for @minutesShort.
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин'**
  String minutesShort(int minutes);

  /// No description provided for @questionsCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} вопрос} few{{count} вопроса} many{{count} вопросов} other{{count} вопроса}}'**
  String questionsCount(int count);

  /// No description provided for @openOnPortal.
  ///
  /// In ru, this message translates to:
  /// **'Открыть на портале'**
  String get openOnPortal;

  /// No description provided for @testOnPortalHint.
  ///
  /// In ru, this message translates to:
  /// **'Тест проходится на портале UNIVER+. Результат появится здесь.'**
  String get testOnPortalHint;

  /// No description provided for @newsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Объявления'**
  String get newsTitle;

  /// No description provided for @announcement.
  ///
  /// In ru, this message translates to:
  /// **'Объявление'**
  String get announcement;

  /// No description provided for @noAnnouncements.
  ///
  /// In ru, this message translates to:
  /// **'Объявлений пока нет'**
  String get noAnnouncements;

  /// No description provided for @important.
  ///
  /// In ru, this message translates to:
  /// **'Важно'**
  String get important;

  /// No description provided for @messagesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сообщения'**
  String get messagesTitle;

  /// No description provided for @message.
  ///
  /// In ru, this message translates to:
  /// **'Сообщение'**
  String get message;

  /// No description provided for @noMessages.
  ///
  /// In ru, this message translates to:
  /// **'Сообщений нет'**
  String get noMessages;

  /// No description provided for @replyOnPortalHint.
  ///
  /// In ru, this message translates to:
  /// **'Ответить можно на портале UNIVER+.'**
  String get replyOnPortalHint;

  /// No description provided for @unreadCount.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} непрочитанное} few{{count} непрочитанных} many{{count} непрочитанных} other{{count} непрочитанного}}'**
  String unreadCount(int count);

  /// No description provided for @noUnread.
  ///
  /// In ru, this message translates to:
  /// **'Нет новых сообщений'**
  String get noUnread;

  /// No description provided for @journalTitle.
  ///
  /// In ru, this message translates to:
  /// **'Электронный журнал'**
  String get journalTitle;

  /// No description provided for @noSubjects.
  ///
  /// In ru, this message translates to:
  /// **'В этом семестре нет предметов'**
  String get noSubjects;

  /// No description provided for @journalTab.
  ///
  /// In ru, this message translates to:
  /// **'Журнал'**
  String get journalTab;

  /// No description provided for @vedomostTab.
  ///
  /// In ru, this message translates to:
  /// **'Ведомость'**
  String get vedomostTab;

  /// No description provided for @journalViewOnly.
  ///
  /// In ru, this message translates to:
  /// **'Только просмотр. Отметки выставляются на портале.'**
  String get journalViewOnly;

  /// No description provided for @vedomostViewOnly.
  ///
  /// In ru, this message translates to:
  /// **'Только просмотр. Ведомость заполняется на портале.'**
  String get vedomostViewOnly;

  /// No description provided for @noJournalLessons.
  ///
  /// In ru, this message translates to:
  /// **'Занятий в журнале пока нет'**
  String get noJournalLessons;

  /// No description provided for @noStudents.
  ///
  /// In ru, this message translates to:
  /// **'В группе нет студентов'**
  String get noStudents;

  /// No description provided for @journalWorkedOff.
  ///
  /// In ru, this message translates to:
  /// **'из них отработанных НБ: {count}'**
  String journalWorkedOff(int count);

  /// No description provided for @markWorkedOff.
  ///
  /// In ru, this message translates to:
  /// **'НБ отработана'**
  String get markWorkedOff;

  /// No description provided for @markWorkedOffWith.
  ///
  /// In ru, this message translates to:
  /// **'НБ отработана, оценка {mark}'**
  String markWorkedOffWith(String mark);

  /// No description provided for @markAbsent.
  ///
  /// In ru, this message translates to:
  /// **'НБ, не отработана'**
  String get markAbsent;

  /// No description provided for @journalAttendance.
  ///
  /// In ru, this message translates to:
  /// **'Присутствовали {present} из {total}'**
  String journalAttendance(int present, int total);

  /// No description provided for @otrabotkiTitle.
  ///
  /// In ru, this message translates to:
  /// **'Отработки НБ'**
  String get otrabotkiTitle;

  /// No description provided for @noOtrabotki.
  ///
  /// In ru, this message translates to:
  /// **'Отработок нет'**
  String get noOtrabotki;

  /// No description provided for @otrabotkaPending.
  ///
  /// In ru, this message translates to:
  /// **'Ожидает'**
  String get otrabotkaPending;

  /// No description provided for @otrabotkaDone.
  ///
  /// In ru, this message translates to:
  /// **'Отработано'**
  String get otrabotkaDone;

  /// No description provided for @missedOn.
  ///
  /// In ru, this message translates to:
  /// **'Пропуск {date}'**
  String missedOn(String date);

  /// No description provided for @doneOn.
  ///
  /// In ru, this message translates to:
  /// **'отработано {date}'**
  String doneOn(String date);

  /// No description provided for @resourcesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Мои эл. ресурсы'**
  String get resourcesTitle;

  /// No description provided for @onPortal.
  ///
  /// In ru, this message translates to:
  /// **'Работа ППС'**
  String get onPortal;

  /// No description provided for @portalAttestation.
  ///
  /// In ru, this message translates to:
  /// **'Аттестация'**
  String get portalAttestation;

  /// No description provided for @portalScience.
  ///
  /// In ru, this message translates to:
  /// **'Научная деятельность'**
  String get portalScience;

  /// No description provided for @portalTests.
  ///
  /// In ru, this message translates to:
  /// **'Создание тестов'**
  String get portalTests;

  /// No description provided for @portalReports.
  ///
  /// In ru, this message translates to:
  /// **'Отчёты'**
  String get portalReports;

  /// No description provided for @roleStudent.
  ///
  /// In ru, this message translates to:
  /// **'Студент'**
  String get roleStudent;

  /// No description provided for @roleTeacher.
  ///
  /// In ru, this message translates to:
  /// **'Преподаватель'**
  String get roleTeacher;

  /// No description provided for @personalData.
  ///
  /// In ru, this message translates to:
  /// **'Личные данные'**
  String get personalData;

  /// No description provided for @recordBook.
  ///
  /// In ru, this message translates to:
  /// **'Номер зачётки'**
  String get recordBook;

  /// No description provided for @faculty.
  ///
  /// In ru, this message translates to:
  /// **'Институт / факультет'**
  String get faculty;

  /// No description provided for @department.
  ///
  /// In ru, this message translates to:
  /// **'Направление'**
  String get department;

  /// No description provided for @chair.
  ///
  /// In ru, this message translates to:
  /// **'Кафедра'**
  String get chair;

  /// No description provided for @group.
  ///
  /// In ru, this message translates to:
  /// **'Группа'**
  String get group;

  /// No description provided for @courseNumber.
  ///
  /// In ru, this message translates to:
  /// **'{course} курс'**
  String courseNumber(int course);

  /// No description provided for @academicYearLabel.
  ///
  /// In ru, this message translates to:
  /// **'Учебный год'**
  String get academicYearLabel;

  /// No description provided for @email.
  ///
  /// In ru, this message translates to:
  /// **'Эл. почта'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In ru, this message translates to:
  /// **'Телефон'**
  String get phone;

  /// No description provided for @settings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settings;

  /// No description provided for @changePassword.
  ///
  /// In ru, this message translates to:
  /// **'Сменить пароль'**
  String get changePassword;

  /// No description provided for @changePasswordHint.
  ///
  /// In ru, this message translates to:
  /// **'Пароль меняется и на портале UNIVER+. Не короче {min} символов.'**
  String changePasswordHint(int min);

  /// No description provided for @oldPassword.
  ///
  /// In ru, this message translates to:
  /// **'Текущий пароль'**
  String get oldPassword;

  /// No description provided for @newPassword.
  ///
  /// In ru, this message translates to:
  /// **'Новый пароль'**
  String get newPassword;

  /// No description provided for @repeatPassword.
  ///
  /// In ru, this message translates to:
  /// **'Повторите новый пароль'**
  String get repeatPassword;

  /// No description provided for @passwordTooShort.
  ///
  /// In ru, this message translates to:
  /// **'Не короче {min} символов'**
  String passwordTooShort(int min);

  /// No description provided for @passwordSameAsOld.
  ///
  /// In ru, this message translates to:
  /// **'Новый пароль совпадает с текущим'**
  String get passwordSameAsOld;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get passwordsDontMatch;

  /// No description provided for @passwordChanged.
  ///
  /// In ru, this message translates to:
  /// **'Пароль изменён'**
  String get passwordChanged;

  /// No description provided for @openPortal.
  ///
  /// In ru, this message translates to:
  /// **'Открыть портал'**
  String get openPortal;

  /// No description provided for @logout.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта?'**
  String get logoutConfirm;

  /// No description provided for @logoutHint.
  ///
  /// In ru, this message translates to:
  /// **'Сохранённые на устройстве данные будут удалены.'**
  String get logoutHint;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @myQuestionnaire.
  ///
  /// In ru, this message translates to:
  /// **'Моя анкета'**
  String get myQuestionnaire;

  /// No description provided for @ratingPps.
  ///
  /// In ru, this message translates to:
  /// **'Рейтинг ППС'**
  String get ratingPps;

  /// No description provided for @ratingKafedra.
  ///
  /// In ru, this message translates to:
  /// **'Рейтинг кафедр'**
  String get ratingKafedra;

  /// No description provided for @noCriteria.
  ///
  /// In ru, this message translates to:
  /// **'Критерии на этот учебный год не заданы'**
  String get noCriteria;

  /// No description provided for @totalBall.
  ///
  /// In ru, this message translates to:
  /// **'Итоговый балл'**
  String get totalBall;

  /// No description provided for @approved.
  ///
  /// In ru, this message translates to:
  /// **'Утверждено'**
  String get approved;

  /// No description provided for @notApproved.
  ///
  /// In ru, this message translates to:
  /// **'Не утверждено'**
  String get notApproved;

  /// No description provided for @occupationCategory.
  ///
  /// In ru, this message translates to:
  /// **'Категория должности'**
  String get occupationCategory;

  /// No description provided for @coef.
  ///
  /// In ru, this message translates to:
  /// **'коэф.'**
  String get coef;

  /// No description provided for @noRating.
  ///
  /// In ru, this message translates to:
  /// **'Рейтинг пока не сформирован'**
  String get noRating;

  /// No description provided for @myTestsTab.
  ///
  /// In ru, this message translates to:
  /// **'Мои тесты'**
  String get myTestsTab;

  /// No description provided for @testSessionsTab.
  ///
  /// In ru, this message translates to:
  /// **'Сеансы'**
  String get testSessionsTab;

  /// No description provided for @noTestSessions.
  ///
  /// In ru, this message translates to:
  /// **'Сеансов тестирования нет'**
  String get noTestSessions;

  /// No description provided for @inArchive.
  ///
  /// In ru, this message translates to:
  /// **'В архиве'**
  String get inArchive;

  /// No description provided for @noThemes.
  ///
  /// In ru, this message translates to:
  /// **'В тесте нет тем'**
  String get noThemes;

  /// No description provided for @noQuestions.
  ///
  /// In ru, this message translates to:
  /// **'В теме нет вопросов'**
  String get noQuestions;

  /// No description provided for @noReports.
  ///
  /// In ru, this message translates to:
  /// **'Доступных отчётов нет'**
  String get noReports;

  /// No description provided for @reportUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Ссылка на отчёт недоступна в демо-режиме'**
  String get reportUnavailable;

  /// No description provided for @additionalBall.
  ///
  /// In ru, this message translates to:
  /// **'Дополнительно: {ball}'**
  String additionalBall(String ball);

  /// No description provided for @questionNumber.
  ///
  /// In ru, this message translates to:
  /// **'Вопрос {n}'**
  String questionNumber(int n);

  /// No description provided for @criteriaEditHint.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите на пункт, чтобы отметить его или изменить.'**
  String get criteriaEditHint;

  /// No description provided for @criteriaLocked.
  ///
  /// In ru, this message translates to:
  /// **'Анкета утверждена — изменения запрещены.'**
  String get criteriaLocked;

  /// No description provided for @criteriaItem.
  ///
  /// In ru, this message translates to:
  /// **'Пункт анкеты'**
  String get criteriaItem;

  /// No description provided for @itemDone.
  ///
  /// In ru, this message translates to:
  /// **'Выполнено'**
  String get itemDone;

  /// No description provided for @chooseVariant.
  ///
  /// In ru, this message translates to:
  /// **'Вариант'**
  String get chooseVariant;

  /// No description provided for @enterNumber.
  ///
  /// In ru, this message translates to:
  /// **'Количество N'**
  String get enterNumber;

  /// No description provided for @proofs.
  ///
  /// In ru, this message translates to:
  /// **'Подтверждение'**
  String get proofs;

  /// No description provided for @addLink.
  ///
  /// In ru, this message translates to:
  /// **'Добавить ссылку'**
  String get addLink;

  /// No description provided for @proofRequiredHint.
  ///
  /// In ru, this message translates to:
  /// **'Для этого пункта обязателен документ или ссылка.'**
  String get proofRequiredHint;

  /// No description provided for @noProofs.
  ///
  /// In ru, this message translates to:
  /// **'Документов и ссылок нет'**
  String get noProofs;

  /// No description provided for @filesOnPortalHint.
  ///
  /// In ru, this message translates to:
  /// **'Документы-файлы загружаются на портале; здесь можно добавить ссылку.'**
  String get filesOnPortalHint;

  /// No description provided for @variantRequired.
  ///
  /// In ru, this message translates to:
  /// **'Выберите вариант из списка'**
  String get variantRequired;

  /// No description provided for @proofRequired.
  ///
  /// In ru, this message translates to:
  /// **'Добавление документа или ссылки обязательно'**
  String get proofRequired;

  /// No description provided for @linkTitle.
  ///
  /// In ru, this message translates to:
  /// **'Название ссылки'**
  String get linkTitle;

  /// No description provided for @linkUrl.
  ///
  /// In ru, this message translates to:
  /// **'URL ссылка'**
  String get linkUrl;

  /// No description provided for @linkTitleRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите название ссылки'**
  String get linkTitleRequired;

  /// No description provided for @linkUrlRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите URL ссылку'**
  String get linkUrlRequired;

  /// No description provided for @linkAdded.
  ///
  /// In ru, this message translates to:
  /// **'Ссылка добавлена'**
  String get linkAdded;

  /// No description provided for @saved.
  ///
  /// In ru, this message translates to:
  /// **'Сохранено'**
  String get saved;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In ru, this message translates to:
  /// **'Изменить'**
  String get edit;

  /// No description provided for @deleteConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Удалить запись?'**
  String get deleteConfirm;

  /// No description provided for @newTest.
  ///
  /// In ru, this message translates to:
  /// **'Новый тест'**
  String get newTest;

  /// No description provided for @editTest.
  ///
  /// In ru, this message translates to:
  /// **'Изменить тест'**
  String get editTest;

  /// No description provided for @testName.
  ///
  /// In ru, this message translates to:
  /// **'Название теста'**
  String get testName;

  /// No description provided for @testNameRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите название теста'**
  String get testNameRequired;

  /// No description provided for @note.
  ///
  /// In ru, this message translates to:
  /// **'Примечание'**
  String get note;

  /// No description provided for @createdOn.
  ///
  /// In ru, this message translates to:
  /// **'Дата создания'**
  String get createdOn;

  /// No description provided for @newTheme.
  ///
  /// In ru, this message translates to:
  /// **'Новая тема'**
  String get newTheme;

  /// No description provided for @editTheme.
  ///
  /// In ru, this message translates to:
  /// **'Изменить тему'**
  String get editTheme;

  /// No description provided for @themeName.
  ///
  /// In ru, this message translates to:
  /// **'Название темы'**
  String get themeName;

  /// No description provided for @themeNameRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите название темы'**
  String get themeNameRequired;

  /// No description provided for @newQuestion.
  ///
  /// In ru, this message translates to:
  /// **'Новый вопрос'**
  String get newQuestion;

  /// No description provided for @editQuestion.
  ///
  /// In ru, this message translates to:
  /// **'Вопрос'**
  String get editQuestion;

  /// No description provided for @questionText.
  ///
  /// In ru, this message translates to:
  /// **'Вопрос'**
  String get questionText;

  /// No description provided for @answersHint.
  ///
  /// In ru, this message translates to:
  /// **'Заполните варианты ответа и отметьте правильный.'**
  String get answersHint;

  /// No description provided for @rightAnswerRequired.
  ///
  /// In ru, this message translates to:
  /// **'Отметьте правильный ответ'**
  String get rightAnswerRequired;

  /// No description provided for @numberRange.
  ///
  /// In ru, this message translates to:
  /// **'Количество должно быть от 1 до {max}'**
  String numberRange(int max);

  /// No description provided for @answerRequired.
  ///
  /// In ru, this message translates to:
  /// **'Введите ответ {n}'**
  String answerRequired(int n);

  /// No description provided for @answerN.
  ///
  /// In ru, this message translates to:
  /// **'Ответ {n}'**
  String answerN(int n);

  /// No description provided for @lessonTitle.
  ///
  /// In ru, this message translates to:
  /// **'Занятие'**
  String get lessonTitle;

  /// No description provided for @lessonEnded.
  ///
  /// In ru, this message translates to:
  /// **'Занятие закончилось'**
  String get lessonEnded;

  /// No description provided for @lessonDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get lessonDate;

  /// No description provided for @lessonTime.
  ///
  /// In ru, this message translates to:
  /// **'Время'**
  String get lessonTime;

  /// No description provided for @lessonRoom.
  ///
  /// In ru, this message translates to:
  /// **'Аудитория'**
  String get lessonRoom;

  /// No description provided for @lessonTeacher.
  ///
  /// In ru, this message translates to:
  /// **'Преподаватель'**
  String get lessonTeacher;

  /// No description provided for @lessonGroup.
  ///
  /// In ru, this message translates to:
  /// **'Группа'**
  String get lessonGroup;

  /// No description provided for @lessonWeek.
  ///
  /// In ru, this message translates to:
  /// **'Неделя'**
  String get lessonWeek;

  /// No description provided for @everyWeek.
  ///
  /// In ru, this message translates to:
  /// **'Каждую неделю'**
  String get everyWeek;

  /// No description provided for @lessonAllOfSubject.
  ///
  /// In ru, this message translates to:
  /// **'Все занятия по предмету'**
  String get lessonAllOfSubject;

  /// No description provided for @lessonThis.
  ///
  /// In ru, this message translates to:
  /// **'Это занятие'**
  String get lessonThis;

  /// No description provided for @lessonMaterials.
  ///
  /// In ru, this message translates to:
  /// **'Материалы курса'**
  String get lessonMaterials;

  /// No description provided for @lessonNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Занятие не найдено в расписании'**
  String get lessonNotFound;

  /// No description provided for @lessonOpenJournal.
  ///
  /// In ru, this message translates to:
  /// **'Журнал группы {group}'**
  String lessonOpenJournal(String group);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ky', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ky':
      return AppLocalizationsKy();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
