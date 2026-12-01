import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../error/failure_mapper.dart';
import '../../error/result.dart';

final firebaseDatabaseProvider = Provider<FirebaseDatabase>(
  (ref) => FirebaseDatabase.instance,
  name: 'firebaseDatabaseProvider',
);

final realtimeDatabaseServiceProvider = Provider<RealtimeDatabaseService>(
  (ref) => RealtimeDatabaseService(ref.watch(firebaseDatabaseProvider)),
  name: 'realtimeDatabaseServiceProvider',
);

/// Converts the raw value stored at a path into a typed model.
/// `data` is `null` when nothing exists at the path.
typedef DataParser<T> = T Function(Object? data);

/// Thin, typed wrapper over Firebase Realtime Database.
///
/// One-shot operations return a [Result]; streams emit `Failure` errors.
/// Feature repositories should depend on this instead of [FirebaseDatabase]
/// directly, so error mapping and timeouts stay consistent.
class RealtimeDatabaseService {
  RealtimeDatabaseService(
    this._db, {
    this.timeout = AppConstants.databaseTimeout,
  });

  final FirebaseDatabase _db;
  final Duration timeout;

  DatabaseReference ref(String path) => _db.ref(path);

  Future<Result<T>> get<T>(String path, DataParser<T> parse) => guard(() async {
    final snapshot = await _db.ref(path).get().timeout(timeout);
    return parse(snapshot.value);
  });

  Future<Result<void>> set(String path, Object? value) =>
      guard(() => _db.ref(path).set(value).timeout(timeout));

  Future<Result<void>> update(String path, Map<String, Object?> values) =>
      guard(() => _db.ref(path).update(values).timeout(timeout));

  Future<Result<void>> remove(String path) =>
      guard(() => _db.ref(path).remove().timeout(timeout));

  /// Creates a child with an auto-generated key and returns that key.
  Future<Result<String>> push(String path, Object? value) => guard(() async {
    final child = _db.ref(path).push();
    await child.set(value).timeout(timeout);
    return child.key!;
  });

  /// Live updates for [path]. Errors are emitted as `Failure`s, so this can
  /// be exposed directly from a `StreamProvider`.
  Stream<T> watch<T>(String path, DataParser<T> parse) => _db
      .ref(path)
      .onValue
      .map((event) => parse(event.snapshot.value))
      .transform(
        StreamTransformer.fromHandlers(
          handleError: (error, stackTrace, sink) =>
              sink.addError(mapToFailure(error, stackTrace), stackTrace),
        ),
      );
}
