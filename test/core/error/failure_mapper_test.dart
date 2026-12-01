import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_bag/core/error/failure.dart';
import 'package:smart_bag/core/error/failure_mapper.dart';
import 'package:smart_bag/core/error/result.dart';

void main() {
  test('maps Firebase permission-denied to PermissionFailure', () {
    final failure = mapToFailure(
      FirebaseException(plugin: 'firebase_database', code: 'permission-denied'),
    );
    expect(failure, isA<PermissionFailure>());
  });

  test('maps TimeoutException to TimeoutFailure', () {
    expect(mapToFailure(TimeoutException('slow')), isA<TimeoutFailure>());
  });

  test('passes Failures through unchanged', () {
    const failure = NotFoundFailure();
    expect(mapToFailure(failure), same(failure));
  });

  test('guard wraps values and errors', () async {
    expect((await guard(() => 42)).valueOrNull, 42);
    final result = await guard<int>(() => throw StateError('boom'));
    expect(result, isA<Error<int>>());
    expect((result as Error<int>).failure, isA<UnknownFailure>());
  });
}
