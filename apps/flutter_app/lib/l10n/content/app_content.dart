import 'package:flutter/widgets.dart';

import '../../core/i18n/app_locales.dart';
import 'app_content.g.dart';

/// Looks up long-form / server-provided copy that is authored in Simplified
/// Chinese and translated in `lib/l10n/content/json/<tag>.json`.
///
/// Returns `null` for Simplified Chinese (the source text is used as-is) or
/// when no translation exists; non-English locales fall back to English.
String? contentText(BuildContext context, String key) {
  final tag = tagForLocale(Localizations.localeOf(context));
  if (tag == 'zh') return null;
  return appContent[tag]?[key] ?? appContent['en']?[key];
}

/// Translates a status / label string returned by the server in Chinese.
String localizedServerText(BuildContext context, String value) {
  return contentText(context, 'server.$value') ?? value;
}
