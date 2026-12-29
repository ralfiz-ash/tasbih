import 'package:drift/drift.dart';

import '../converters.dart';

@DataClassName('DhikrCounterRow')
class DhikrCounters extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Empty while the counter is unnamed.
  TextColumn get name => text().withLength(max: 200)();
  TextColumn get arabicText => text().nullable()();
  TextColumn get transliteration => text().nullable()();
  TextColumn get meaning => text().nullable()();
  IntColumn get totalCount => integer().withDefault(const Constant(0))();
  BoolColumn get dailyLimitEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get dailyLimit => integer().nullable()();
  BoolColumn get targetLimitEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get targetLimit => integer().nullable()();

  /// No longer used: counters are deleted instead. Kept to avoid a migration.
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<String> get customConstraints => [
    'CHECK (total_count >= 0)',
    'CHECK (daily_limit IS NULL OR daily_limit > 0)',
    'CHECK (target_limit IS NULL OR target_limit > 0)',
    'CHECK (daily_limit_enabled = 0 OR daily_limit IS NOT NULL)',
    'CHECK (target_limit_enabled = 0 OR target_limit IS NOT NULL)',
  ];
}

/// Holds one row per counter and local calendar day.
@DataClassName('DhikrDailyRecordRow')
@TableIndex(name: 'idx_dhikr_daily_records_local_date', columns: {#localDate})
class DhikrDailyRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get counterId =>
      integer().references(DhikrCounters, #id, onDelete: KeyAction.restrict)();
  TextColumn get localDate => text().map(const LocalDateConverter())();
  IntColumn get count => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {counterId, localDate},
  ];

  @override
  List<String> get customConstraints => ['CHECK (count >= 0)'];
}

@DataClassName('DhikrSessionRow')
@TableIndex(
  name: 'idx_dhikr_sessions_counter_started',
  columns: {#counterId, #startedAt},
)
class DhikrSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get counterId =>
      integer().references(DhikrCounters, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  IntColumn get count => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<String> get customConstraints => ['CHECK (count >= 0)'];
}

@DataClassName('DhikrPresetRow')
class DhikrPresets extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Unique so that seeding can recognize presets it already added.
  TextColumn get name => text().unique()();
  TextColumn get arabicText => text()();
  TextColumn get transliteration => text()();
  TextColumn get meaning => text()();
  TextColumn get category => text()();
  IntColumn get sortOrder => integer()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
