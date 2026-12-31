abstract interface class UserDataRepository {
  /// Deletes everything the user entered, counted, read or set, for good. The
  /// app is then as after its installation.
  ///
  /// Reports failures as StorageException, and then nothing was deleted.
  Future<void> deleteAll();
}
