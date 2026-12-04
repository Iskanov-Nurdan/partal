part of 'staff_data.dart';

/// Демо-реализация в формате ответов портала. Изменения хранятся в памяти
/// на время работы приложения — как и у остальных разделов в демо-режиме.
final mockStaffApi = MockStaffApi();

class MockStaffApi implements StaffApi {
  int _seq = 100;
  String _id(String prefix) => '$prefix${_seq++}';

  static CriteriaItemDto _i(
    String id,
    String name, {
    int? type,
    double? coef,
    int? max,
    bool checked = false,
    int? n,
    String? variantId,
    String? variant,
    String? note,
    bool files = false,
    bool mustFile = false,
  }) => CriteriaItemDto(
    id: id,
    itemName: name,
    itemType: type,
    coef: coef,
    maxItemNumber: max,
    checked: checked,
    itemNumber: n,
    itemVariantId: variantId,
    itemVariantName: variant,
    note: note,
    fileUploadable: files,
    mustUploadFile: mustFile,
  );

  late final _criteria = <CriteriaKind, StaffCriteriaDto>{
    CriteriaKind.attestation: StaffCriteriaDto(
      occupationCategoryName: 'Доцент',
      additionalBall: 5,
      categories: [
        CriteriaCategoryDto(categoryName: 'Учебная работа', items: [
          _i('a1', 'Выполнение учебной нагрузки', checked: true, coef: 20),
          _i('a2', 'Разработка учебно-методических комплексов', type: 1, max: 10, n: 3, coef: 5, checked: true),
          _i('a3', 'Электронные ресурсы на портале', type: 1, max: 20, n: 4, coef: 2, checked: true),
        ]),
        CriteriaCategoryDto(categoryName: 'Методическая работа', items: [
          _i('a4', 'Издание учебного пособия', type: 2, variantId: 'v1', variant: 'С грифом МОН КР', checked: true, coef: 10, files: true, mustFile: true),
          _i('a5', 'Открытое занятие', checked: false, coef: 3, files: true),
        ]),
        CriteriaCategoryDto(categoryName: 'Воспитательная работа', items: [
          _i('a6', 'Кураторство группы', checked: true, coef: 4, note: 'ПИ-1-23'),
        ]),
      ],
    ),
    CriteriaKind.science: StaffCriteriaDto(
      approved: true,
      categories: [
        CriteriaCategoryDto(categoryName: 'Публикации', items: [
          _i('s1', 'Статья в журнале, индексируемом РИНЦ', type: 1, max: 20, n: 2, coef: 5, checked: true),
          _i('s2', 'Статья в Scopus / Web of Science', type: 1, max: 10, n: 1, coef: 15, checked: true),
        ]),
        CriteriaCategoryDto(categoryName: 'Конференции и гранты', items: [
          _i('s3', 'Доклад на международной конференции', type: 1, max: 10, n: 1, coef: 4, checked: true),
          _i('s4', 'Участие в грантовом проекте', checked: false, coef: 10),
        ]),
      ],
    ),
  };

  static const _variants = {
    'a4': [
      ItemVariantDto(id: 'v1', itemVariantName: 'С грифом МОН КР', coef: 10),
      ItemVariantDto(id: 'v2', itemVariantName: 'С грифом Учёного совета ОшТУ', coef: 6),
      ItemVariantDto(id: 'v3', itemVariantName: 'Электронное пособие (кол-во)', itemType: 1, maxItemNumber: 5, coef: 3),
    ],
  };

  final _links = <String, List<UrlLinkDto>>{
    'a4': [
      const UrlLinkDto(id: 'l1', urlTitle: 'Пособие в библиотеке ОшТУ', urlLink: 'https://oshtu.kg'),
    ],
  };

  /// Итог — сумма по отмеченным пунктам (так считает портал на сервере).
  StaffCriteriaDto _withTotal(StaffCriteriaDto d) {
    var total = d.additionalBall ?? 0;
    for (final c in d.categories) {
      for (final it in c.items) {
        if (!it.checked) continue;
        final n = it.itemType == 1 || (it.itemNumber ?? 0) > 0 ? (it.itemNumber ?? 1) : 1;
        total += (it.coef ?? 0) * n;
      }
    }
    return d.copyWith(totalBall: total);
  }

  CriteriaKind _kind(String path) =>
      CriteriaKind.values.firstWhere((k) => k.path == path);

  CriteriaItemDto _item(CriteriaKind kind, String itemId) => _criteria[kind]!
      .categories
      .expand((c) => c.items)
      .firstWhere((i) => i.id == itemId);

  @override
  Future<StaffCriteriaDto> attestation(String yearId) async {
    await mockDelay();
    return _withTotal(_criteria[CriteriaKind.attestation]!);
  }

  @override
  Future<StaffCriteriaDto> science(String yearId) async {
    await mockDelay();
    return _withTotal(_criteria[CriteriaKind.science]!);
  }

  @override
  Future<CriteriaItemRecordDto> criteriaItem(String kind, String itemId, String yearId) async {
    await mockDelay(400);
    return CriteriaItemRecordDto(
      item: _item(_kind(kind), itemId),
      variants: _variants[itemId] ?? const [],
      links: _links[itemId] ?? const [],
    );
  }

  @override
  Future<void> saveCriteriaItem(String kind, String itemId, String yearId, SaveItemDto body) async {
    await mockDelay(500);
    final k = _kind(kind);
    final d = _criteria[k]!;
    if (d.approved || !d.permissionAllowed) {
      // Как ответ портала с Result != 0
      throw mockError(ApiEndpoints.criteriaItem, 400, message: 'Анкета утверждена, изменения запрещены');
    }
    final variant = (_variants[itemId] ?? const <ItemVariantDto>[])
        .where((v) => v.id == body.itemVariantId)
        .firstOrNull;
    _criteria[k] = d.copyWith(
      categories: [
        for (final c in d.categories)
          c.copyWith(
            items: [
              for (final it in c.items)
                if (it.id == itemId)
                  it.copyWith(
                    checked: body.checked,
                    itemNumber: body.checked && body.itemNumber > 0 ? body.itemNumber : null,
                    itemVariantId: body.checked ? variant?.id : null,
                    itemVariantName: body.checked ? variant?.itemVariantName : null,
                    coef: variant?.coef ?? it.coef,
                  )
                else
                  it,
            ],
          ),
      ],
    );
  }

  @override
  Future<void> addLink(String kind, String itemId, String yearId, SaveLinkDto body) async {
    await mockDelay(400);
    (_links[itemId] ??= []).add(
      UrlLinkDto(id: _id('l'), urlTitle: body.urlTitle, urlLink: body.urlLink),
    );
  }

  @override
  Future<void> deleteLink(String kind, String linkId, String yearId) async {
    await mockDelay(300);
    for (final list in _links.values) {
      list.removeWhere((l) => l.id == linkId);
    }
  }

  // ---------------- Рейтинги ----------------

  @override
  Future<List<RatingRowDto>> attestationRating(String yearId) async {
    await mockDelay();
    return const [
      RatingRowDto(id: 'r1', employeeFio: 'Жээнбекова Айгуль Маратовна', departmentName: 'Кафедра программной инженерии', occupationName: 'Профессор', totalBall: 112),
      RatingRowDto(id: 'r2', employeeFio: 'Мамытова Гулзат Асановна', departmentName: 'Кафедра программной инженерии', occupationName: 'Доцент', totalBall: 91.5),
      RatingRowDto(id: 'r3', employeeFio: 'Токтосунов Эрлан Райымбекович', departmentName: 'Кафедра информационной безопасности', occupationName: 'Доцент', totalBall: 84),
      RatingRowDto(id: 'r4', employeeFio: 'Кадырова Назира Сагынбековна', departmentName: 'Кафедра программной инженерии', occupationName: 'Ст. преподаватель', totalBall: 77),
    ];
  }

  @override
  Future<List<RatingRowDto>> scienceRating(String yearId) => attestationRating(yearId);

  @override
  Future<List<RatingRowDto>> scienceKafedraRating(String yearId) async {
    await mockDelay();
    return const [
      RatingRowDto(id: 'k1', departmentName: 'Кафедра программной инженерии', totalBall: 318),
      RatingRowDto(id: 'k2', departmentName: 'Кафедра информационной безопасности', totalBall: 254),
      RatingRowDto(id: 'k3', departmentName: 'Кафедра прикладной математики', totalBall: 201),
    ];
  }

  // ---------------- Тесты ----------------

  final _tests = <MyTestDto>[
    MyTestDto(id: 't1', testName: 'Программная инженерия: модуль 1', note: 'ПИ, 3 курс', createDateTime: DateTime(2026, 9, 20)),
    MyTestDto(id: 't2', testName: 'Базы данных: SQL', note: 'ИВТ, 2 курс', createDateTime: DateTime(2026, 10, 2)),
    MyTestDto(id: 't3', testName: 'Проектирование ПО (2025)', createDateTime: DateTime(2025, 11, 14), inArchive: true),
  ];

  late final _themes = <String, List<TestThemeDto>>{
    for (final t in _tests)
      t.id: [
        TestThemeDto(id: '${t.id}-th1', themeName: 'Жизненный цикл ПО'),
        TestThemeDto(id: '${t.id}-th2', themeName: 'Требования к ПО'),
      ],
  };

  final _questions = <String, List<TestQuestionDto>>{};

  List<TestQuestionDto> _qs(String themeId) => _questions.putIfAbsent(themeId, () => [
    const TestQuestionDto(id: 'q1', question: 'Какая модель жизненного цикла предполагает последовательное выполнение этапов?', answer1: 'Каскадная', answer2: 'Спиральная', answer3: 'Итерационная', answer4: 'Agile', rightAnswerNumber: 1),
    if (themeId.endsWith('th1'))
      const TestQuestionDto(id: 'q2', question: 'На каком этапе формируется техническое задание?', answer1: 'Тестирование', answer2: 'Анализ требований', answer3: 'Внедрение', rightAnswerNumber: 2),
  ]);

  @override
  Future<List<MyTestDto>> myTests() async {
    await mockDelay();
    return List.of(_tests);
  }

  @override
  Future<List<TestThemeDto>> themes(String testId) async {
    await mockDelay(400);
    return [
      for (final t in _themes[testId] ?? const <TestThemeDto>[])
        t.copyWith(questionsCount: _qs(t.id).length),
    ];
  }

  @override
  Future<List<TestQuestionDto>> questions(String themeId) async {
    await mockDelay(400);
    return List.of(_qs(themeId));
  }

  static DateTime? _parseDdMmYyyy(String s) {
    final p = s.split('.');
    if (p.length != 3) return null;
    return DateTime.tryParse('${p[2]}-${p[1]}-${p[0]}');
  }

  @override
  Future<void> saveTest(String id, SaveTestDto body) async {
    await mockDelay(400);
    final dto = MyTestDto(
      id: id == '0' ? _id('t') : id,
      testName: body.testName,
      note: body.note.isEmpty ? null : body.note,
      createDateTime: _parseDdMmYyyy(body.createDateTime),
      inArchive: body.inArchive,
    );
    final i = _tests.indexWhere((t) => t.id == id);
    if (i >= 0) {
      _tests[i] = dto;
    } else {
      _tests.insert(0, dto);
      _themes[dto.id] = [];
    }
  }

  @override
  Future<void> deleteTest(String id) async {
    await mockDelay(300);
    _tests.removeWhere((t) => t.id == id);
  }

  @override
  Future<void> saveTheme(String testId, String id, SaveThemeDto body) async {
    await mockDelay(400);
    final list = _themes[testId] ??= [];
    final i = list.indexWhere((t) => t.id == id);
    final dto = TestThemeDto(
      id: id == '0' ? _id('th') : id,
      themeName: body.themeName,
      inArchive: body.inArchive,
    );
    if (i >= 0) {
      list[i] = dto;
    } else {
      list.add(dto);
    }
  }

  @override
  Future<void> deleteTheme(String testId, String id) async {
    await mockDelay(300);
    _themes[testId]?.removeWhere((t) => t.id == id);
  }

  @override
  Future<void> saveQuestion(String themeId, String id, SaveQuestionDto body) async {
    await mockDelay(400);
    String? a(int i) => i < body.answers.length && body.answers[i].trim().isNotEmpty ? body.answers[i] : null;
    final dto = TestQuestionDto(
      id: id == '0' ? _id('q') : id,
      question: body.question,
      answer1: a(0),
      answer2: a(1),
      answer3: a(2),
      answer4: a(3),
      answer5: a(4),
      answer6: a(5),
      rightAnswerNumber: body.rightAnswerNumber,
    );
    final list = _qs(themeId);
    final i = list.indexWhere((q) => q.id == id);
    if (i >= 0) {
      list[i] = dto;
    } else {
      list.add(dto);
    }
  }

  @override
  Future<void> deleteQuestion(String themeId, String id) async {
    await mockDelay(300);
    _qs(themeId).removeWhere((q) => q.id == id);
  }

  // ---------------- Сеансы и отчёты ----------------

  @override
  Future<List<TestSessionRowDto>> testSessions(String yearId) async {
    await mockDelay();
    final now = DateTime.now();
    return [
      TestSessionRowDto(id: 'ss1', testName: 'Программная инженерия: модуль 1', subjectName: 'Программная инженерия', groupName: 'ПИ-1-23', semesterByRateName: '5 семестр', startDateTime: now.add(const Duration(days: 2)), endDateTime: now.add(const Duration(days: 2, hours: 2))),
      TestSessionRowDto(id: 'ss2', testName: 'Базы данных: SQL', subjectName: 'Базы данных', groupName: 'ИВТ-1-24', semesterByRateName: '3 семестр', startDateTime: DateTime(2026, 10, 21, 10), endDateTime: DateTime(2026, 10, 21, 12)),
    ];
  }

  @override
  Future<List<ReportCategoryDto>> reports() async {
    await mockDelay();
    return const [
      ReportCategoryDto(reportCategoryName: 'Учебный процесс', reports: [
        ReportDto(id: 'rp1', reportName: 'Ведомость успеваемости группы', isFavorite: true),
        ReportDto(id: 'rp2', reportName: 'Посещаемость по группе'),
      ]),
      ReportCategoryDto(reportCategoryName: 'Кафедра', reports: [
        ReportDto(id: 'rp3', reportName: 'Нагрузка преподавателей кафедры'),
      ]),
    ];
  }
}
