import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_database.g.dart';

/// The app's local SQLite database.
///
/// It has no tables yet; see DATABASE_SCHEMA.md.
@DriftDatabase()
class AppDatabase extends _$AppDatabase {
  /// Pass [executor] in tests to use an in-memory database.
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'tasbih'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      // SQLite leaves foreign keys off unless each connection enables them.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

/// Only repositories in a feature's data layer may read this provider.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}
