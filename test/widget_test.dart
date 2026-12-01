import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_bag/app.dart';
import 'package:smart_bag/core/error/failure.dart';
import 'package:smart_bag/core/providers/shared_preferences_provider.dart';
import 'package:smart_bag/core/startup/app_startup.dart';

/// Pumps the full app with Firebase startup replaced by [startup].
Future<void> pumpApp(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
  Future<void> Function()? startup,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sharedPrefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPrefs),
        appStartupProvider.overrideWith((ref) => (startup ?? () async {})()),
      ],
      child: const SmartBagApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('splash navigates to home after startup', (tester) async {
    await pumpApp(tester);
    expect(find.text('Your smart bag will appear here.'), findsOneWidget);
  });

  testWidgets('startup failure shows error with retry', (tester) async {
    await pumpApp(tester, startup: () async => throw const NetworkFailure());
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('saved Arabic locale renders RTL Arabic text', (tester) async {
    await pumpApp(tester, prefs: {'settings.locale_code': 'ar'});
    expect(find.text('ستظهر حقيبتك الذكية هنا.'), findsOneWidget);
    final context = tester.element(find.byType(Scaffold).first);
    expect(Directionality.of(context), TextDirection.rtl);
  });

  testWidgets('changing theme in settings applies dark mode', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(Scaffold).last);
    expect(Theme.of(context).brightness, Brightness.dark);
  });
}
