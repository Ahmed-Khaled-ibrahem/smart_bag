/// A domain-level error that the UI knows how to present.
///
/// Raw exceptions (Firebase, timeouts, etc.) are converted into a [Failure]
/// by `mapToFailure` so that screens never deal with SDK-specific types.
/// The user-facing text lives in the ARB files, see `FailureMessage`.
sealed class Failure implements Exception {
  const Failure({this.message, this.cause, this.stackTrace});

  /// Developer-facing detail, used for logging only.
  final String? message;
  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() => '$runtimeType(${message ?? cause})';
}

final class NetworkFailure extends Failure {
  const NetworkFailure({super.message, super.cause, super.stackTrace});
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure({super.message, super.cause, super.stackTrace});
}

final class PermissionFailure extends Failure {
  const PermissionFailure({super.message, super.cause, super.stackTrace});
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure({super.message, super.cause, super.stackTrace});
}

final class ServerFailure extends Failure {
  const ServerFailure({super.message, super.cause, super.stackTrace});
}

final class UnknownFailure extends Failure {
  const UnknownFailure({super.message, super.cause, super.stackTrace});
}
