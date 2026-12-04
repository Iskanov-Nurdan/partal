import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n.dart';
import '../../../../core/settings/settings_providers.dart';

/// Переключатель языка RU / KG.
class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({super.key, this.compact = false});

  /// Коды языков вместо названий — для экрана входа.
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final l10n = context.l10n;
    return SegmentedButton<String>(
      showSelectedIcon: false,
      style: compact
          ? SegmentedButton.styleFrom(
              minimumSize: const Size(52, 40),
              visualDensity: VisualDensity.compact,
            )
          : null,
      segments: [
        ButtonSegment(value: 'ru', label: Text(compact ? 'RU' : l10n.langRu)),
        ButtonSegment(value: 'ky', label: Text(compact ? 'KG' : l10n.langKy)),
      ],
      selected: {locale.languageCode},
      onSelectionChanged: (s) =>
          ref.read(localeProvider.notifier).set(Locale(s.first)),
    );
  }
}
