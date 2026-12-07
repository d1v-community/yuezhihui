import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../session/session_controller.dart';
import 'app_locales.dart';

class LocaleState {
  const LocaleState(this.locale);

  final Locale? locale;
}

final localeControllerProvider =
    NotifierProvider<LocaleController, LocaleState>(LocaleController.new);

class LocaleController extends Notifier<LocaleState> {
  @override
  LocaleState build() {
    Future.microtask(_restore);
    return const LocaleState(null);
  }

  Future<void> _restore() async {
    final storage = await ref.read(appStorageProvider.future);
    final language = appLanguageForTag(storage.getLocaleCode());
    state = LocaleState(language?.locale);
  }

  /// [tag] is an [AppLanguage.tag]; `null` follows the system language.
  Future<void> setLocale(String? tag) async {
    final storage = await ref.read(appStorageProvider.future);
    await storage.setLocaleCode(tag);
    state = LocaleState(appLanguageForTag(tag)?.locale);
  }
}
