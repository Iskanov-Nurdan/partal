import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/config/app_config.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/network/mock_utils.dart';
import '../../../core/storage/local_cache.dart';
import '../../../core/utils/json.dart';

part 'announcements_data.freezed.dart';
part 'announcements_data.g.dart';

/// Объявление (ads → get-ad-list): AdDateTime, AdText, FromFIO, IsImportant.
@freezed
abstract class AdDto with _$AdDto {
  const factory AdDto({
    required String id,
    required DateTime adDateTime,
    required String adText,
    String? fromFio,
    @Default(false) bool isImportant,
  }) = _AdDto;

  factory AdDto.fromJson(Map<String, dynamic> json) => _$AdDtoFromJson(json);
}

/// Страница ленты (adPageNumber, adNumber).
@freezed
abstract class AdsPageDto with _$AdsPageDto {
  const factory AdsPageDto({
    @Default(<AdDto>[]) List<AdDto> items,
    @Default(false) bool hasMore,
  }) = _AdsPageDto;

  factory AdsPageDto.fromJson(Map<String, dynamic> json) =>
      _$AdsPageDtoFromJson(json);
}

@RestApi()
abstract class AdsApi {
  factory AdsApi(Dio dio, {String? baseUrl}) = _AdsApi;

  @GET(ApiEndpoints.ads)
  Future<AdsPageDto> page(
    @Query('page') int page,
    @Query('size') int size,
  );
}

class MockAdsApi implements AdsApi {
  static final _all = () {
    const texts = [
      (
        'Уважаемые студенты! Зимняя экзаменационная сессия начинается 5 января 2027 года. '
            'К сессии допускаются студенты без задолженностей по контракту и с допуском по пропускам. '
            'Проверьте статус допуска в приложении или на портале.',
        'Учебный отдел',
        true,
      ),
      (
        'Оплата за обучение за 2-й семестр принимается до 25 декабря. '
            'Реквизиты для оплаты — в бухгалтерии (главный корпус, каб. 104) и на портале.',
        'Бухгалтерия',
        true,
      ),
      (
        'Открыта регистрация на хакатон «OshTU Code 2026». Команды по 3–4 человека, '
            'финал пройдёт в ИИ-ИТ 12 декабря. Регистрация — у кураторов групп.',
        'Институт информатики и ИТ',
        false,
      ),
      (
        'Библиотека университета продлевает часы работы в период сессии: с 8:00 до 20:00, '
            'включая субботу.',
        'Научная библиотека',
        false,
      ),
      (
        'Студентам 3 курса: до 15 декабря необходимо выбрать тему курсовой работы '
            'и согласовать её с научным руководителем.',
        'Кафедра программной инженерии',
        false,
      ),
      (
        'Приглашаем на день открытых дверей магистратуры 20 декабря в 14:00, актовый зал главного корпуса.',
        'Отдел магистратуры',
        false,
      ),
    ];
    final now = DateTime.now();
    return [
      for (var i = 0; i < 24; i++)
        AdDto(
          id: 'ad$i',
          adDateTime: now.subtract(Duration(hours: 5 + i * 19)),
          adText: texts[i % texts.length].$1,
          fromFio: texts[i % texts.length].$2,
          isImportant: i < 2 && texts[i % texts.length].$3,
        ),
    ];
  }();

  @override
  Future<AdsPageDto> page(int page, int size) async {
    await mockDelay();
    final from = (page - 1) * size;
    final items = _all.skip(from).take(size).toList();
    return AdsPageDto(items: items, hasMore: from + size < _all.length);
  }
}

final adsApiProvider = Provider<AdsApi>(
  (ref) => AppConfig.useMock ? MockAdsApi() : AdsApi(ref.watch(dioProvider)),
);

/// Лента объявлений с подгрузкой страниц.
class AdsFeed {
  const AdsFeed({required this.items, required this.page, required this.hasMore});

  final List<AdDto> items;
  final int page;
  final bool hasMore;

  AdDto? byId(String id) => items.where((a) => a.id == id).firstOrNull;
}

class AdsController extends AsyncNotifier<DataResult<AdsFeed>> {
  static const pageSize = 10;
  bool _loadingMore = false;

  @override
  Future<DataResult<AdsFeed>> build() {
    final api = ref.watch(adsApiProvider);
    // Офлайн доступна только первая страница
    return ref
        .watch(localCacheProvider)
        .networkFirst(
          key: 'ads.page1',
          fetch: () => api.page(1, pageSize),
          toJson: (d) => d.toJson(),
          fromJson: (j) => AdsPageDto.fromJson(asJsonMap(j)),
          map: (d) => AdsFeed(items: d.items, page: 1, hasMore: d.hasMore),
        );
  }

  /// Следующая страница; ошибку пробрасывает экрану.
  Future<void> loadMore() async {
    final current = state.value;
    if (_loadingMore || current == null || !current.data.hasMore) return;
    if (current.fromCache) return;
    _loadingMore = true;
    try {
      final feed = current.data;
      final next = await ref.read(adsApiProvider).page(feed.page + 1, pageSize);
      state = AsyncData(
        DataResult(
          AdsFeed(
            items: [...feed.items, ...next.items],
            page: feed.page + 1,
            hasMore: next.hasMore,
          ),
          updatedAt: current.updatedAt,
        ),
      );
    } catch (e) {
      throw AppFailure.from(e);
    } finally {
      _loadingMore = false;
    }
  }
}

final adsProvider = AsyncNotifierProvider<AdsController, DataResult<AdsFeed>>(
  AdsController.new,
);
