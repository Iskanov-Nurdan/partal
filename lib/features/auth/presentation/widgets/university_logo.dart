import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_palette.dart';

/// Знак приложения в фирменном цвете ОшТУ.
/// TODO: заменить на официальный логотип-эмблему, когда вуз его передаст.
class UniversityLogo extends StatelessWidget {
  const UniversityLogo({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: AppPalette.brand,
      borderRadius: BorderRadius.circular(size * 0.28),
    ),
    child: Icon(
      LucideIcons.graduationCap,
      size: size * 0.52,
      color: Colors.white,
    ),
  );
}
