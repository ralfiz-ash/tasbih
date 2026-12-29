/// How the user counts on the counting screen.
///
/// Stored by name: never rename a value without a data migration.
enum CountingStyle { ring, swipe, slide, beads, surface }

/// Failures are reported as StorageException.
abstract interface class CountingStyleRepository {
  Stream<CountingStyle> watch();
  Future<void> save(CountingStyle style);
}
