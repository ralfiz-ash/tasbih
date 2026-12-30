import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/database_guard.dart';
import '../time/clock.dart';
import 'app_preference.dart';
import 'app_preferences_repository.dart';

class DriftAppPreferencesRepository implements AppPreferencesRepository {
  const DriftAppPreferencesRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Future<AppPreference?> get(String key) => guardDatabase(() async {
    final query = _db.select(_db.appPreferences)
      ..where((p) => p.key.equals(key));
    final row = await query.getSingleOrNull();
    return row == null ? null : _toEntity(row);
  });

  @override
  Stream<List<AppPreference>> watch(Set<String> keys) {
    final query = _db.select(_db.appPreferences)
      ..where((p) => p.key.isIn(keys));
    return query.watch().map((rows) => rows.map(_toEntity).toList()).guarded();
  }

  @override
  Future<void> setAll(Map<String, String> values) => guardDatabase(() {
    final now = databaseTimestamp(_clock);
    // A batch runs in a transaction.
    return _db.batch(
      (b) => b.insertAll(
        _db.appPreferences,
        [
          for (final MapEntry(:key, :value) in values.entries)
            AppPreferencesCompanion.insert(
              key: key,
              value: value,
              updatedAt: now,
            ),
        ],
        // Writes nothing when the value is already stored.
        onConflict:
            DoUpdate<$AppPreferencesTable, AppPreferenceRow>.withExcluded(
              (old, excluded) => AppPreferencesCompanion.custom(
                value: excluded.value,
                updatedAt: excluded.updatedAt,
              ),
              where: (old, excluded) =>
                  old.value.equalsExp(excluded.value).not(),
            ),
      ),
    );
  });

  @override
  Future<void> remove(String key) => guardDatabase(() async {
    final statement = _db.delete(_db.appPreferences)
      ..where((p) => p.key.equals(key));
    await statement.go();
  });

  AppPreference _toEntity(AppPreferenceRow row) =>
      AppPreference(key: row.key, value: row.value, updatedAt: row.updatedAt);
}
