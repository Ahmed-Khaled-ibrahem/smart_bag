import 'dart:async';

import 'package:firebase_core/firebase_core.dart';

import 'failure.dart';

/// Converts any thrown object into a [Failure].
///
/// Add new mappings here when new SDKs are introduced, so the rest of the
/// app only ever sees [Failure] subtypes.
Failure mapToFailure(Object error, [StackTrace? stackTrace]) {
  return switch (error) {
    Failure() => error,
    TimeoutException() => TimeoutFailure(
      message: error.message,
      cause: error,
      stackTrace: stackTrace,
    ),
    FirebaseException() => _mapFirebase(error, stackTrace),
    _ => UnknownFailure(
      message: error.toString(),
      cause: error,
      stackTrace: stackTrace,
    ),
  };
}

Failure _mapFirebase(FirebaseException e, StackTrace? stackTrace) {
  final message = '[${e.plugin}/${e.code}] ${e.message}';
  // Codes as reported by the Realtime Database and Core plugins.
  return switch (e.code) {
    'permission-denied' || 'unauthorized' => PermissionFailure(
      message: message,
      cause: e,
      stackTrace: stackTrace,
    ),
    'disconnected' ||
    'network-error' ||
    'unavailable' ||
    'network-request-failed' => NetworkFailure(
      message: message,
      cause: e,
      stackTrace: stackTrace,
    ),
    'not-found' => NotFoundFailure(
      message: message,
      cause: e,
      stackTrace: stackTrace,
    ),
    'max-retries' || 'overridden-by-set' || 'write-canceled' || 'internal' =>
      ServerFailure(message: message, cause: e, stackTrace: stackTrace),
    _ => UnknownFailure(message: message, cause: e, stackTrace: stackTrace),
  };
}
