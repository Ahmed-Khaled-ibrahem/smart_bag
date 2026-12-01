import 'dart:async';

import 'failure.dart';
import 'failure_mapper.dart';

/// The outcome of an operation that can fail: either [Success] or [Error].
///
/// Use a `switch` to handle both cases:
/// ```dart
/// switch (await service.get(...)) {
///   case Success(:final value): ...
///   case Error(:final failure): ...
/// }
/// ```
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;

  /// The value on success, or `null` on error.
  T? get valueOrNull => switch (this) {
    Success(:final value) => value,
    Error() => null,
  };

  /// Returns the value, or throws the [Failure]. Handy inside Riverpod
  /// providers, where a thrown error becomes `AsyncValue.error`.
  T getOrThrow() => switch (this) {
    Success(:final value) => value,
    Error(:final failure) => throw failure,
  };
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Error<T> extends Result<T> {
  const Error(this.failure);
  final Failure failure;
}

/// Runs [action] and converts any thrown error into an [Error] result.
Future<Result<T>> guard<T>(FutureOr<T> Function() action) async {
  try {
    return Success(await action());
  } catch (error, stackTrace) {
    return Error(mapToFailure(error, stackTrace));
  }
}
