/// A failure reported by a repository.
///
/// Repositories never let database-specific errors escape.
sealed class StorageException implements Exception {
  const StorageException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

/// The record to change does not exist.
final class RecordNotFoundException extends StorageException {
  const RecordNotFoundException(super.message);
}

/// The input breaks a rule, such as a blank name or a negative count.
final class InvalidRecordException extends StorageException {
  const InvalidRecordException(super.message, [super.cause]);
}

/// The record cannot be deleted because history depends on it.
final class RecordInUseException extends StorageException {
  const RecordInUseException(super.message, [super.cause]);
}

/// A record with the same unique values already exists.
final class DuplicateRecordException extends StorageException {
  const DuplicateRecordException(super.message, [super.cause]);
}

/// Any other database failure, such as a full disk or a damaged file.
final class StorageFailureException extends StorageException {
  const StorageFailureException(super.message, [super.cause]);
}
