import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../firebase_options.dart';
import '../constants/app_constants.dart';
import '../error/error_reporter.dart';

/// Async initialization that runs while the splash screen is visible.
///
/// Add further startup work (auth session restore, remote config, ...) to
/// [_initialize]. The splash screen shows an error with a retry button if
/// this fails, and navigates to home when it completes.
final appStartupProvider = FutureProvider<void>(
  (ref) async {
    await Future.wait([
      _initialize(),
      Future<void>.delayed(AppConstants.splashMinDuration),
    ]);
  },
  name: 'appStartupProvider',
  // Retrying is driven by the user from the splash error view.
  retry: (_, _) => null,
);

Future<void> _initialize() async {
  await _initFirebase();
}

Future<void> _initFirebase() async {
  if (Firebase.apps.isNotEmpty) return;

  final FirebaseOptions options;
  try {
    options = DefaultFirebaseOptions.currentPlatform;
  } on UnsupportedError catch (e, s) {
    // Placeholder `firebase_options.dart`: let UI work continue in debug.
    if (kDebugMode) {
      ErrorReporter.report(e, s, reason: 'Firebase skipped (not configured)');
      return;
    }
    rethrow;
  }

  await Firebase.initializeApp(options: options);
  // Cache data locally so the app keeps working while offline.
  // Must be set before the database is first used.
  FirebaseDatabase.instance.setPersistenceEnabled(true);
}
