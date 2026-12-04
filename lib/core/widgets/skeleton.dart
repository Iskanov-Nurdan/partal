import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'ui.dart';

/// Shimmer в цветах текущей темы.
class ShimmerScope extends StatelessWidget {
  const ShimmerScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Shimmer.fromColors(
      baseColor: p.muted,
      highlightColor: p.backgroundSecondary,
      period: const Duration(milliseconds: 1300),
      child: child,
    );
  }
}

/// Прямоугольник-заглушка для скелета.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius = 8,
  });

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.white, // перекрывается Shimmer
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

/// Скелет списка карточек (LoadingSkeleton дизайн-системы).
class ListSkeleton extends StatelessWidget {
  const ListSkeleton({
    super.key,
    this.count = 4,
    this.itemHeight = 92,
    this.header,
  });

  final int count;
  final double itemHeight;

  /// Высота сводного блока над списком.
  final double? header;

  @override
  Widget build(BuildContext context) => ShimmerScope(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.page, 4, AppSpacing.page, 0),
      child: Column(
        children: [
          if (header != null) ...[
            SkeletonBox(height: header!, radius: AppSpacing.radiusCard),
            const SizedBox(height: 16),
          ],
          for (var i = 0; i < count; i++) ...[
            SkeletonBox(height: itemHeight, radius: AppSpacing.radiusCard),
            const SizedBox(height: 12),
          ],
        ],
      ),
    ),
  );
}
