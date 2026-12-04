import 'package:flutter/material.dart';

import '../../../../core/i18n/l10n.dart';
import '../widgets/university_logo.dart';

/// Показывается, пока восстанавливается сессия.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const UniversityLogo(size: 88),
          const SizedBox(height: 20),
          Text(
            context.l10n.appTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 32),
          const SizedBox.square(
            dimension: 28,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
        ],
      ),
    ),
  );
}
