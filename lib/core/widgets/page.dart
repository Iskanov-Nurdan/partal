import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../storage/local_cache.dart';
import 'skeleton.dart';
import 'state_views.dart';
import 'ui.dart';

/// Каркас экрана: крупный заголовок, который при прокрутке сжимается
/// в строку, pull-to-refresh и отступ под системную навигацию.
///
/// Содержимое — слайверы ([slivers]); для типового «загрузка / ошибка /
/// пусто / данные» есть [asyncSlivers].
class AppPage extends StatefulWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.slivers,
    this.onRefresh,
    this.actions = const [],
    this.pinned,
    this.pinnedHeight = 56,
  });

  final String title;
  final List<Widget> slivers;
  final Future<void> Function()? onRefresh;
  final List<Widget> actions;

  /// Закреплённая под заголовком полоса (выбор семестра, дни недели…).
  final Widget? pinned;
  final double pinnedHeight;

  @override
  State<AppPage> createState() => _AppPageState();
}

class _AppPageState extends State<AppPage> {
  /// Крупный заголовок ушёл под верхнюю панель — показываем его в ней.
  bool _collapsed = false;

  bool _onScroll(ScrollNotification n) {
    if (n.depth == 0 && n.metrics.axis == Axis.vertical) {
      final collapsed = n.metrics.pixels > 36;
      if (collapsed != _collapsed) setState(() => _collapsed = collapsed);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final theme = Theme.of(context);
    final canPop = Navigator.of(context).canPop();
    final bottom = MediaQuery.paddingOf(context).bottom;
    final compactBar = !canPop && widget.actions.isEmpty;

    Widget scroll = CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      slivers: [
        SliverAppBar(
          pinned: true,
          toolbarHeight: compactBar ? 44 : 60,
          backgroundColor: p.background,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leadingWidth: canPop ? 64 : 0,
          titleSpacing: canPop ? 4 : AppSpacing.page,
          shape: Border(
            bottom: BorderSide(
              color: _collapsed && widget.pinned == null
                  ? p.border
                  : Colors.transparent,
            ),
          ),
          leading: canPop
              ? Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Center(
                    child: AppIconButton(
                      icon: LucideIcons.arrowLeft,
                      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                )
              : null,
          title: AnimatedOpacity(
            opacity: _collapsed ? 1 : 0,
            duration: const Duration(milliseconds: 160),
            child: Text(
              widget.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium,
            ),
          ),
          actions: [
            ...widget.actions,
            if (widget.actions.isNotEmpty) const SizedBox(width: 16),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.page,
              0,
              AppSpacing.page,
              12,
            ),
            child: Semantics(
              header: true,
              child: Text(widget.title, style: theme.textTheme.headlineLarge),
            ),
          ),
        ),
        if (widget.pinned != null)
          SliverPersistentHeader(
            pinned: true,
            delegate: _PinnedDelegate(
              height: widget.pinnedHeight,
              child: widget.pinned!,
            ),
          ),
        ...widget.slivers,
        SliverToBoxAdapter(child: SizedBox(height: 32 + bottom)),
      ],
    );

    if (widget.onRefresh != null) {
      scroll = RefreshIndicator(
        onRefresh: widget.onRefresh!,
        color: p.accent,
        backgroundColor: p.card,
        edgeOffset: 60,
        child: scroll,
      );
    }
    return Scaffold(
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: scroll,
      ),
    );
  }
}

class _PinnedDelegate extends SliverPersistentHeaderDelegate {
  _PinnedDelegate({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    final p = AppPalette.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: p.background,
        border: Border(
          bottom: BorderSide(
            color: overlaps ? p.border : Colors.transparent,
          ),
        ),
      ),
      child: child,
    );
  }

  @override
  bool shouldRebuild(_PinnedDelegate old) =>
      old.child != child || old.height != height;
}

/// Слайверы для данных из сети: скелет при первой загрузке, ошибка с повтором,
/// пустое состояние, плашка офлайн-кэша и сами элементы (с отступом [gap]).
///
/// Во время обновления показываются прежние данные.
List<Widget> asyncSlivers<T>(
  BuildContext context,
  AsyncValue<DataResult<T>> value, {
  required List<Widget> Function(T data) builder,
  bool Function(T data)? isEmpty,
  Widget? empty,
  VoidCallback? onRetry,
  Widget? skeleton,
  double gap = 12,
  EdgeInsets padding = const EdgeInsets.fromLTRB(
    AppSpacing.page,
    4,
    AppSpacing.page,
    0,
  ),
}) {
  if (value.hasValue) {
    final result = value.requireValue;
    if (isEmpty != null && isEmpty(result.data)) {
      return [
        if (result.fromCache) _banner(result, padding),
        SliverFillRemaining(
          hasScrollBody: false,
          child: empty ?? const EmptyView(),
        ),
      ];
    }
    return [
      if (result.fromCache) _banner(result, padding),
      SliverPadding(
        padding: padding,
        sliver: SliverList.list(
          children: gapped(builder(result.data), gap: gap),
        ),
      ),
    ];
  }
  if (value.hasError) {
    return [
      SliverFillRemaining(
        hasScrollBody: false,
        child: ErrorView(error: value.error!, onRetry: onRetry),
      ),
    ];
  }
  return [
    SliverToBoxAdapter(child: skeleton ?? const ListSkeleton()),
  ];
}

Widget _banner(DataResult<Object?> result, EdgeInsets padding) =>
    SliverPadding(
      padding: EdgeInsets.fromLTRB(padding.left, 4, padding.right, 12),
      sliver: SliverToBoxAdapter(
        child: OfflineBanner(updatedAt: result.updatedAt),
      ),
    );

/// Горизонтальная полоса «чипов» для выбора (семестр, предмет и т.п.).
class ChoiceStrip<T> extends StatelessWidget {
  const ChoiceStrip({
    super.key,
    required this.items,
    required this.selected,
    required this.label,
    required this.onSelected,
  });

  final List<T> items;
  final T? selected;
  final String Function(T item) label;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.page,
        vertical: 8,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (context, i) {
        final item = items[i];
        final active = item == selected;
        return ChoiceChip(
          label: Text(label(item)),
          selected: active,
          onSelected: (_) => onSelected(item),
          labelStyle: TextStyle(
            color: active ? p.background : p.text,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          side: BorderSide(color: active ? p.text : p.border),
        );
      },
    );
  }
}

