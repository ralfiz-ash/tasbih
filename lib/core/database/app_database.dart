import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../time/local_date.dart';
import 'converters.dart';
import 'seed/dhikr_preset_seed.dart';
import 'tables/dhikr_tables.dart';
import 'tables/khatm_tables.dart';
import 'tables/settings_tables.dart';

part 'app_database.g.dart';

/// The app's local SQLite database. See DATABASE_SCHEMA.md.
@DriftDatabase(
  tables: [
    DhikrCounters,
    DhikrDailyRecords,
    DhikrSessions,
    DhikrPresets,
    KhatmJourneys,
    KhatmReadingRecords,
    ReminderSettings,
    AppPreferences,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Opens the app's database file on a background isolate.
  ///
  /// Pass [executor] in tests to use another database.
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'tasbih'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    // Also runs when an older app opens a newer database. Failing keeps the
    // user's data untouched; never replace this with dropping tables.
    onUpgrade: (m, from, to) async =>
        throw StateError('No migration from schema version $from to $to'),
    beforeOpen: (details) async {
      // SQLite leaves foreign keys off unless each connection enables them.
      await customStatement('PRAGMA foreign_keys = ON');
      await seedDhikrPresets();
    },
  );

  /// Adds missing presets and leaves existing ones unchanged.
  ///
  /// Runs on every start, so presets added in an app update reach existing
  /// users.
  Future<void> seedDhikrPresets() => batch(
    (b) => b.insertAll(
      dhikrPresets,
      dhikrPresetSeed,
      mode: InsertMode.insertOrIgnore,
    ),
  );
}

/// The app's only database instance. Only repositories may read this provider.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}
