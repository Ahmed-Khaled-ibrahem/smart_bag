import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Single place where uncaught and reported errors end up.
///
/// To send errors to a backend later (e.g. Firebase Crashlytics), forward
/// them from [report] — every other part of the app already routes here.
abstract final class ErrorReporter {
  /// Installs global handlers for framework and platform/async errors.
  /// Call once, after `WidgetsFlutterBinding.ensureInitialized()`.
  static void init() {
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      report(details.exception, details.stack, reason: 'FlutterError');
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      report(error, stack, reason: 'Uncaught async error');
      return true;
    };
  }

  static void report(Object error, StackTrace? stackTrace, {String? reason}) {
    developer.log(
      reason ?? 'Error',
      name: 'smart_bag',
      error: error,
      stackTrace: stackTrace,
      level: 1000, // SEVERE
    );
  }

  static void log(String message) {
    if (kDebugMode) developer.log(message, name: 'smart_bag');
  }
}
