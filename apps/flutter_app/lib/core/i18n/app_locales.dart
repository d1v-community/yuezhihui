import 'dart:ui';

/// A language the app ships translations for.
///
/// [tag] is the storage / lookup key (`zh_Hant`, `fil`, ...), matching the
/// ARB file suffix (`app_<tag>.arb`) and the content JSON file name.
class AppLanguage {
  const AppLanguage(this.tag, this.nativeName);

  final String tag;
  final String nativeName;

  Locale get locale => localeFromTag(tag);
}

/// The 30 shipped languages, in the order shown in the language picker.
const appLanguages = <AppLanguage>[
  AppLanguage('en', 'English'),
  AppLanguage('zh', '简体中文'),
  AppLanguage('zh_Hant', '繁體中文'),
  AppLanguage('es', 'Español'),
  AppLanguage('pt', 'Português'),
  AppLanguage('fr', 'Français'),
  AppLanguage('de', 'Deutsch'),
  AppLanguage('ja', '日本語'),
  AppLanguage('ko', '한국어'),
  AppLanguage('ru', 'Русский'),
  AppLanguage('ar', 'العربية'),
  AppLanguage('hi', 'हिन्दी'),
  AppLanguage('bn', 'বাংলা'),
  AppLanguage('ur', 'اردو'),
  AppLanguage('id', 'Bahasa Indonesia'),
  AppLanguage('ms', 'Bahasa Melayu'),
  AppLanguage('vi', 'Tiếng Việt'),
  AppLanguage('th', 'ไทย'),
  AppLanguage('fil', 'Filipino'),
  AppLanguage('tr', 'Türkçe'),
  AppLanguage('fa', 'فارسی'),
  AppLanguage('it', 'Italiano'),
  AppLanguage('pl', 'Polski'),
  AppLanguage('nl', 'Nederlands'),
  AppLanguage('uk', 'Українська'),
  AppLanguage('sv', 'Svenska'),
  AppLanguage('he', 'עברית'),
  AppLanguage('ro', 'Română'),
  AppLanguage('el', 'Ελληνικά'),
  AppLanguage('sw', 'Kiswahili'),
];

Locale localeFromTag(String tag) {
  final parts = tag.split(RegExp('[_-]'));
  if (parts.length > 1 && parts[1] == 'Hant') {
    return Locale.fromSubtags(languageCode: parts[0], scriptCode: 'Hant');
  }
  return Locale(parts[0]);
}

/// Maps any device / stored locale to the tag of a shipped language.
String tagForLocale(Locale locale) {
  final language = switch (locale.languageCode) {
    'iw' => 'he',
    'in' => 'id',
    'tl' => 'fil',
    final code => code,
  };
  if (language == 'zh') {
    final script = locale.scriptCode;
    final country = locale.countryCode;
    if (script == 'Hant' ||
        (script == null &&
            (country == 'TW' || country == 'HK' || country == 'MO'))) {
      return 'zh_Hant';
    }
    return 'zh';
  }
  return language;
}

AppLanguage? appLanguageForTag(String? tag) {
  if (tag == null) return null;
  for (final language in appLanguages) {
    if (language.tag == tag) return language;
  }
  return null;
}

/// Resolves the device's preferred locales to the first supported one
/// (English when none is supported).
Locale resolveAppLocale(List<Locale>? preferred) {
  for (final locale in preferred ?? const <Locale>[]) {
    final language = appLanguageForTag(tagForLocale(locale));
    if (language != null) return language.locale;
  }
  return const Locale('en');
}
