import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/l10n.dart';

/// Открывает ссылку во внешнем приложении (звонилка, почта, браузер).
/// Если открыть нечем — сообщение внизу экрана.
Future<void> openExternal(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  final text = context.l10n.cannotOpenLink;
  var ok = false;
  try {
    ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    ok = false;
  }
  if (!ok) messenger.showSnackBar(SnackBar(content: Text(text)));
}

Uri telUri(String phone) =>
    Uri(scheme: 'tel', path: phone.replaceAll(RegExp(r'[^\d+]'), ''));

Uri mailUri(String email) => Uri(scheme: 'mailto', path: email);
