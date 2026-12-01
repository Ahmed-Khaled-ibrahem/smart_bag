import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/providers/shared_preferences_provider.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(sharedPreferencesProvider)),
  name: 'settingsRepositoryProvider',
);

/// Persists user preferences locally.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  ThemeMode get themeMode => ThemeMode.values.firstWhere(
    (m) => m.name == _prefs.getString(PrefsKeys.themeMode),
    orElse: () => ThemeMode.system,
  );

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(PrefsKeys.themeMode, mode.name);

  /// `null` means "follow the device language".
  Locale? get locale {
    final code = _prefs.getString(PrefsKeys.localeCode);
    return code == null ? null : Locale(code);
  }

  Future<void> setLocale(Locale? locale) => locale == null
      ? _prefs.remove(PrefsKeys.localeCode)
      : _prefs.setString(PrefsKeys.localeCode, locale.languageCode);
}
