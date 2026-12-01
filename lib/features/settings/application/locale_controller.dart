import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/settings_repository.dart';

final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
  name: 'localeControllerProvider',
);

/// The app locale chosen by the user, or `null` to follow the device.
/// Supported locales come from `AppLocalizations.supportedLocales`.
class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() => ref.watch(settingsRepositoryProvider).locale;

  Future<void> setLocale(Locale? locale) async {
    state = locale;
    await ref.read(settingsRepositoryProvider).setLocale(locale);
  }
}
