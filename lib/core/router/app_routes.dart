/// Route names and paths. Navigate by name: `context.goNamed(AppRoutes.home)`.
abstract final class AppRoutes {
  static const splash = 'splash';
  static const splashPath = '/';

  static const home = 'home';
  static const homePath = '/home';

  // Nested under home, so the full location is /home/settings.
  static const settings = 'settings';
  static const settingsPath = 'settings';
}
