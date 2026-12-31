import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../time/local_date.dart';
import 'app_database.steps.dart';
import 'converters.dart';
import 'seed/dhikr_preset_seed.dart';
import 'tables/dhikr_tables.dart';
import 'tables/khatm_tables.dart';
import 'tables/quran_tables.dart';
import 'tables/settings_tables.dart';

part 'app_database.g.dart';

/// The app's local SQLite database. See DATABASE_SCHEMA.md.
@DriftDatabase(
  tables: [
    DhikrCounters,
    DhikrDailyRecords,
    DhikrPresets,
    KhatmJourneys,
    KhatmReadingRecords,
    QuranBookmarks,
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
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // An older app opened a newer database. Failing keeps the user's data
      // untouched.
      if (from > to) {
        throw StateError('No migration from schema version $from to $to');
      }
      await _upgrade(m, from, to);
    },
    beforeOpen: (details) async {
      // SQLite leaves foreign keys off unless each connection enables them.
      await customStatement('PRAGMA foreign_keys = ON');
      await seedDhikrPresets();
    },
  );

  static final _upgrade = stepByStep(
    // Counting sessions are no longer stored. All counts are also in the daily
    // records, which stay.
    from1To2: (m, schema) => m.deleteTable('dhikr_sessions'),
    from2To3: (m, schema) => m.createTable(schema.quranBookmarks),
  );

  /// Brings the presets in line with [dhikrPresetSeed]: adds missing ones,
  /// updates their texts and removes retired ones. Whether one is hidden stays.
  ///
  /// Runs on every start, so changes in an app update reach existing users. The
  /// users' own dhikr are copies and never change.
  Future<void> seedDhikrPresets() => batch((b) {
    b.deleteWhere(dhikrPresets, (p) => p.name.isIn(retiredDhikrPresets));
    for (final preset in dhikrPresetSeed) {
      b.insert(
        dhikrPresets,
        preset,
        onConflict: DoUpdate((_) => preset, target: [dhikrPresets.name]),
      );
    }
  });
}

/// The app's only database instance. Only repositories may read this provider.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}
