# ОшТУ Портал — мобильное приложение UNIVER+

Flutter-приложение для студентов и преподавателей ОшТУ поверх портала
UNIVER+ (portal.oshtu.kg). Портал не заменяется: приложение даёт быстрый
доступ к частым функциям с телефона.

Приложение работает **через собственный прокси-сервер** (Django), как в ТЗ:
прокси вызывает внутреннее API портала (`POST /api/<модуль>.ashx`, FormData),
разбирает HTML расписания и отдаёт приложению чистый JSON. Пока прокси нет,
приложение запускается в **демо-режиме** на данных в формате портала.

## Что готово

| Область | Статус |
|---|---|
| Дизайн-система: Inter, иконки Lucide, фирменный цвет ОшТУ `#005E82`, светлая и тёмная темы | ✅ |
| Вход по логину, паролю и капче портала; истёкшая сессия → повторный вход | ✅ |
| Роли по `userType` (1 — ППС, 2 — студент), нижняя навигация из 5 вкладок | ✅ |
| **Студент.** Главная: ближайшая пара, допуск к сессии с причиной, успеваемость, контракт, объявления | ✅ |
| Расписание: неделя, свайп между днями, текущая пара, подгруппы, сдвоенные пары, числитель/знаменатель | ✅ |
| Успеваемость (зачётка): модули, экзамен, итог, оценка и допуск НБ по семестрам | ✅ |
| Контракт: сумма, оплачено, остаток, прогресс, история платежей | ✅ |
| Эл. обучение (предметы → материалы и файлы), тесты, преподаватели (звонок/почта), моя группа | ✅ |
| Объявления с подгрузкой страниц, сообщения (просмотр) | ✅ |
| Профиль: данные, язык, тема, смена пароля, выход | ✅ |
| **Преподаватель.** Главная, расписание, эл. журнал и ведомость (просмотр), отработки НБ, ресурсы | ✅ |
| Работа ППС: аттестация и научная деятельность (анкета, итоговый балл, рейтинги), мои тесты (темы, вопросы, сеансы), отчёты | ✅ просмотр |
| Русский и кыргызский, офлайн-кэш (Hive), pull-to-refresh, скелеты, понятные ошибки | ✅ |
| Push-уведомления | 🚧 интерфейс `PushService`, нужен Firebase и прокси |

Выставление оценок и посещаемости — этап 3 ТЗ, в приложении его нет.

## Быстрый старт

```bash
flutter pub get
dart run build_runner build
flutter run                 # демо-режим
```

Демо-учётки: `student / student` и `teacher / teacher`. Код капчи — цифры
с картинки.

### Работа с прокси

```bash
flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=https://<адрес-прокси>
```

| Ключ `--dart-define` | По умолчанию | Назначение |
|---|---|---|
| `API_BASE_URL` | `https://api.example.kg` | Адрес прокси-сервера |
| `USE_MOCK` | `true` | Демо-данные без сервера |
| `HTTP_LOGS` | `false` | Логи запросов (только debug) |
| `CONNECT_TIMEOUT_MS` | `15000` | Таймаут соединения |

## Структура

```
lib/
├── core/
│   ├── theme/        # AppPalette (токены цвета), AppTheme, AppSpacing
│   ├── widgets/      # дизайн-система: ui.dart (AppButton, AppIconButton, AppCard,
│   │                 #   SectionHeader, StatusBadge, MenuRow, InfoRow, AppAvatar…),
│   │                 #   page.dart (AppPage, asyncSlivers, ChoiceStrip),
│   │                 #   state_views.dart (EmptyView, ErrorView, OfflineBanner), skeleton.dart
│   ├── network/      # ApiEndpoints (все пути прокси), Dio, AuthInterceptor, mock_utils
│   ├── storage/      # TokenStorage (Keystore/Keychain), LocalCache (Hive, network-first)
│   ├── router/       # go_router, разделы по ролям
│   └── i18n/         # ARB ru / ky
└── features/
    ├── auth/         # капча, вход, профиль пользователя
    ├── home/         # главные экраны ролей, нижняя навигация
    ├── schedule/     # расписание (пары, подгруппы, сдвоенные, числитель/знаменатель)
    ├── grades/       # зачётка (MarkMagList) и допуск к сессии
    ├── contract/     # контракт и платежи
    ├── directory/    # мои преподаватели, моя группа
    ├── elearning/    # предметы, материалы, тесты, ресурсы преподавателя
    ├── announcements/# объявления
    ├── messages/     # сообщения
    ├── journal/      # эл. журнал, ведомость, отработки НБ (преподаватель)
    └── profile/      # профиль, настройки, смена пароля
```

Каждая фича: `data/*_data.dart` — DTO (freezed), retrofit-API, демо-реализация
того же интерфейса и провайдеры с офлайн-кэшем; `presentation/` — экраны.
Демо-режим подменяет только API, поэтому кэш, маппинг и ошибки работают
так же, как с реальным сервером.

## API прокси-сервера

Все пути — в `lib/core/network/api_endpoints.dart`. `userId` и `sessionId`
портала прокси подставляет сам из сессии; приложение передаёт только JWT.

| Путь | Метод портала | Ответ (ключи JSON) |
|---|---|---|
| `GET /api/v1/auth/captcha` | captcha.ashx | `{captchaId, image}` (PNG base64) |
| `POST /api/v1/auth/login` | authorize → user-auth | `{login, password, captchaId, captchaCode}` → `{accessToken, refreshToken}` |
| `POST /api/v1/auth/refresh`, `/logout` | user-check-session, user-logout | — |
| `GET /api/v1/me` | профиль из user-auth | `{userId, login, fullName, userType, groupId, groupName, departmentId, departmentName, facultyName, rate, academicYearId, academicYearName, employeeId, position, recordBookNumber, email, phone, hasPhoto}` |
| `GET /api/v1/me/photo` | common-userPhoto.ashx | изображение |
| `POST /api/v1/me/password` | update-student-password | `{oldPassword, newPassword}` |
| `GET /api/v1/schedule` | schedule → get-schedule-list | `{semesterStart, lessons[{id, weekday, pairNumber, start, end, discipline, type, room, teacher?, group?, subgroup?, parity?}]}` |
| `GET /api/v1/ads?page=&size=` | ads → get-ad-list | `{items[{id, adDateTime, adText, fromFio, isImportant}], hasMore}` |
| `GET /api/v1/messages` | messages.ashx | `[{id, fromFio, fromInfo?, subject?, text, sentAt, isRead}]` |
| `GET /api/v1/student/semesters` | get-semester-by-rates | `[{id, name, isCurrent}]` |
| `GET /api/v1/student/elbook?semesterId=` | elbook → get-el-book | `{markMagList[{subjectName, examTypeName, mark1, mark2, rExam, ball, estimationName, nbDopusk}]}` |
| `GET /api/v1/student/dopusk` | get-student-dopusk-status | `{dopusk, academDopusk, contractDopusk, msg?, subjects[]}` |
| `GET /api/v1/student/contract` | buh → get-student-contract + get-student-payment-list | `{contractSum, paySum, ostatok, contractNumber?, academicYear?, payments[{date, sum, docNumber?, purpose?}]}` |
| `GET /api/v1/student/teachers` | get-employee-list-by-group | `[{employeeFio, subjectName, examTypeName, email?, phone?}]` |
| `GET /api/v1/student/group` | get-student-list-by-group | `[{studentId, studentFio, email?, phone?, photoUrl?}]` |
| `GET /api/v1/student/subjects`, `/subjects/{id}/materials` | workplan → get-student-subject-list, *-downloadFile.ashx | `[{id, subjectName, teacherFio?, materialsCount?}]`, `[{id, title, fileType?, fileSize?, url?, addedAt?}]` |
| `GET /api/v1/student/tests` | tests → get-test-session-list | `[{id, title, subjectName?, startAt?, endAt?, durationMinutes?, questionsCount?, status, score?, maxScore?}]` |
| `GET /api/v1/teacher/semesters` | get-employee-semester-by-rate-list | `[{id, name, isCurrent}]` |
| `GET /api/v1/teacher/journal/subjects?semesterId=` | — | `[{subjectId, subjectName, groups[{groupId, groupName, studentsCount}]}]` |
| `GET /api/v1/teacher/journal?semesterId=&subjectId=&groupId=` | get-el-journal-by-group, …-work-plan-by-date, …-student-list-and-mark | `{lessons[{id, date, topic?, lessonType?}], students[{id, fio, marks{lessonId: "5"/"нб"}}]}` |
| `GET /api/v1/teacher/vedomost?…` | get-vedomost-form-data | `{examTypeName?, rows[{studentId, studentFio, mark1, mark2, rExam, ball, estimationName, nbDopusk}]}` |
| `GET /api/v1/teacher/otrabotki` | get-el-journal-otrabotka-nb-list | `[{id, studentFio, groupName, subjectName, missedDate, lessonType?, status, mark?, doneDate?}]` |
| `GET /api/v1/teacher/resources` | eresources.ashx, workplan.ashx | `[{subjectName, items[материал]}]` |
| `GET /api/v1/teacher/attestation?academicYearId=` | attestation.ashx → get-attestation-employee-criteria + get-attestation-employee-total-ball | `{occupationCategoryName?, totalBall?, additionalBall?, approved, categories[{categoryName, items[{id, itemName, itemType?, coef?, maxItemNumber?, checked, itemNumber?, itemVariantName?, note?, fileUploadable}]}]}` |
| `GET /api/v1/teacher/attestation/rating?academicYearId=` | get-attestation-employee-pps-results | `[{id, employeeFio, departmentName, occupationName, totalBall}]` |
| `GET /api/v1/teacher/science?academicYearId=` | scientific-activity.ashx → get-scientific-activity-employee-criteria + …-total-ball | как у аттестации |
| `GET /api/v1/teacher/science/rating`, `/science/kafedra-rating` | get-scientific-activity-employee-pps-results, get-scientific-activity-kafedra-results | `[{id, employeeFio?, departmentName, occupationName?, totalBall}]` |
| `GET /api/v1/teacher/tests` | tests.ashx → get-my-test-list | `[{id, testName, note?, createDateTime?, inArchive}]` |
| `GET /api/v1/teacher/tests/{id}/themes`, `/themes/{id}/questions` | get-theme-list, get-question-list | `[{id, themeName, questionsCount?}]`, `[{id, question, answer1…answer6, rightAnswerNumber}]` |
| `GET /api/v1/teacher/test-sessions?academicYearId=` | get-my-test-session-list | `[{id, testName, subjectName?, groupName?, semesterByRateName?, startDateTime?, endDateTime?}]` |
| `GET /api/v1/teacher/reports` | reports.ashx → get-user-reports | `[{reportCategoryName, reports[{id, reportName, fullReportLink?, isFavorite}]}]` |

Ошибки: прокси отвечает `{code?, message?}`. `message` — текст `Msg` портала,
показывается как есть. Коды `invalid_captcha`, `invalid_credentials`,
`invalid_old_password` дают локализованный текст; 502–504 — «портал недоступен»;
401 — «сессия истекла».

## Тесты

```bash
flutter test                                   # логика: расписание, допуск, капча, контракт…
flutter test integration_test -d <эмулятор>    # вход с капчей → главная → оценки → профиль
```

## Что осталось

1. **Прокси-сервер** (Django + PostgreSQL + Redis, Celery для push) — по контракту выше.
2. **Этап 0 ТЗ**: разрешение ОИТО, тестовые аккаунты, вопрос капчи.
3. **Формат messages.ashx** — уточнить на этапе 1 (сейчас только просмотр).
4. **Push-уведомления** — Firebase и реализация `PushService`.
5. **Логотип-эмблема ОшТУ** — сейчас знак в фирменном цвете (`UniversityLogo`).
6. **Sentry / Crashlytics**, политика конфиденциальности, публикация в сторах.
