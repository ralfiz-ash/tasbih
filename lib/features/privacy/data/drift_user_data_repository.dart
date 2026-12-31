import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../domain/user_data_repository.dart';

class DriftUserDataRepository implements UserDataRepository {
  const DriftUserDataRepository(this._db);

  final AppDatabase _db;

  @override
  Future<void> deleteAll() async {
    await guardDatabase(
      () => _db.transaction(() async {
        // Checks references at the end, so the order of tables does not matter.
        await _db.customStatement('PRAGMA defer_foreign_keys = ON');
        // Every table, so that one added later is not forgotten. The presets
        // come with the app. Ids are not used again, because a home screen
        // widget may still point to a deleted dhikr.
        for (final TableInfo<Table, Object?> table in _db.allTables) {
          if (table != _db.dhikrPresets) await _db.delete(table).go();
        }
      }),
    );
    try {
      // SQLite keeps deleted text in the free parts of its file until then.
      await guardDatabase(() => _db.customStatement('VACUUM'));
    } on StorageException catch (error) {
      // The records are gone from the app either way.
      debugPrint('Could not clean the database file: $error');
    }
  }
}
