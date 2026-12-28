import 'package:drift/drift.dart';
import 'package:drift/isolate.dart';
import 'package:drift/native.dart';

import '../error/storage_exception.dart';
import '../time/clock.dart';

/// Runs [action] and reports database failures as [StorageException]s.
Future<T> guardDatabase<T>(Future<T> Function() action) async {
  try {
    return await action();
  } on Exception catch (error, stackTrace) {
    Error.throwWithStackTrace(toStorageException(error), stackTrace);
  }
}

extension GuardedStream<T> on Stream<T> {
  /// Reports database failures in this stream as [StorageException]s.
  Stream<T> guarded() => handleError(
    (Object error, StackTrace stackTrace) => Error.throwWithStackTrace(
      error is Exception ? toStorageException(error) : error,
      stackTrace,
    ),
  );
}

StorageException toStorageException(Exception error) {
  if (error is StorageException) return error;

  // Thrown by Drift itself when a value breaks a column rule.
  if (error is InvalidDataException) {
    return InvalidRecordException('The record breaks a rule', error);
  }

  // Errors from the background isolate arrive wrapped.
  final cause = error is DriftRemoteException ? error.remoteCause : error;
  if (cause is SqliteException) {
    // https://www.sqlite.org/rescode.html
    switch (cause.extendedResultCode) {
      case 787 || 1811: // Foreign key
        return RecordInUseException('A related record prevents this', cause);
      case 1555 || 2067: // Primary key, unique
        return DuplicateRecordException('The record already exists', cause);
      case 275 || 1299: // Check, not null
        return InvalidRecordException('The record breaks a rule', cause);
    }
  }
  return StorageFailureException('The database operation failed', cause);
}

/// The current moment in UTC, at the precision stored in the database.
DateTime databaseTimestamp(Clock clock) => DateTime.fromMillisecondsSinceEpoch(
  clock().millisecondsSinceEpoch,
  isUtc: true,
);
