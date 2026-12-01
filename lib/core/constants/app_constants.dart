abstract final class AppConstants {
  /// Minimum time the splash screen stays visible, so it doesn't flash.
  static const splashMinDuration = Duration(milliseconds: 1500);

  /// Default timeout for one-shot Realtime Database operations.
  static const databaseTimeout = Duration(seconds: 15);
}

/// Keys used in SharedPreferences.
abstract final class PrefsKeys {
  static const themeMode = 'settings.theme_mode';
  static const localeCode = 'settings.locale_code';
}
