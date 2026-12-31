import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/database/reminder_cleanup.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/reminders/reminder_type.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/dhikr_counter.dart';
import '../domain/dhikr_counter_overview.dart';
import '../domain/dhikr_repositories.dart';
import 'dhikr_mappers.dart';

class DriftDhikrCounterRepository implements DhikrCounterRepository {
  const DriftDhikrCounterRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Stream<List<DhikrCounter>> watchAll() {
    final records = _db.dhikrDailyRecords;
    // One index lookup for each counter. The stream follows only the counters,
    // which is enough, because every count changes its counter too.
    final lastCounted = subqueryExpression<DateTime>(
      _db.selectOnly(records)
        ..addColumns([records.updatedAt])
        ..where(records.counterId.equalsExp(_db.dhikrCounters.id))
        ..orderBy([OrderingTerm.desc(records.localDate)])
        ..limit(1),
    );
    final query = _db.select(_db.dhikrCounters)
      ..orderBy([
        (c) => OrderingTerm.desc(coalesce([lastCounted, c.createdAt])),
        (c) => OrderingTerm.desc(c.id),
      ]);
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }

  @override
  Stream<DhikrCounter?> watchById(int id) =>
      _byId(id).watchSingleOrNull().map((row) => row?.toEntity()).guarded();

  @override
  Future<DhikrCounter?> getById(int id) => guardDatabase(
    () async => (await _byId(id).getSingleOrNull())?.toEntity(),
  );

  @override
  Future<List<DhikrCounterOverview>> getOverviews(LocalDate date) =>
      guardDatabase(() async {
        final records = _db.dhikrDailyRecords;
        final query = _db.select(_db.dhikrCounters).join([
          leftOuterJoin(
            records,
            records.counterId.equalsExp(_db.dhikrCounters.id) &
                records.localDate.equalsValue(date),
          ),
        ])..orderBy([OrderingTerm.asc(_db.dhikrCounters.id)]);
        return [
          for (final row in await query.get())
            DhikrCounterOverview(
              counter: row.readTable(_db.dhikrCounters).toEntity(),
              todayCount: row.readTableOrNull(records)?.count ?? 0,
            ),
        ];
      });

  @override
  Future<DhikrCounter> create({
    required String name,
    String? arabicText,
    String? transliteration,
    String? meaning,
    bool dailyLimitEnabled = false,
    int? dailyLimit,
    bool targetLimitEnabled = false,
    int? targetLimit,
  }) => guardDatabase(() async {
    final now = databaseTimestamp(_clock);
    final row = await _db
        .into(_db.dhikrCounters)
        .insertReturning(
          DhikrCountersCompanion.insert(
            name: name.trim(),
            arabicText: Value(arabicText),
            transliteration: Value(transliteration),
            meaning: Value(meaning),
            dailyLimitEnabled: Value(dailyLimitEnabled),
            dailyLimit: Value(dailyLimit),
            targetLimitEnabled: Value(targetLimitEnabled),
            targetLimit: Value(targetLimit),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return row.toEntity();
  });

  @override
  Future<DhikrCounter> update(DhikrCounter counter) => guardDatabase(
    () => _write(
      counter.id,
      DhikrCountersCompanion(
        name: Value(counter.name.trim()),
        arabicText: Value(counter.arabicText),
        transliteration: Value(counter.transliteration),
        meaning: Value(counter.meaning),
        dailyLimitEnabled: Value(counter.dailyLimitEnabled),
        dailyLimit: Value(counter.dailyLimit),
        targetLimitEnabled: Value(counter.targetLimitEnabled),
        targetLimit: Value(counter.targetLimit),
      ),
    ),
  );

  @override
  Future<DhikrCounter> resetTotal(int id) => guardDatabase(
    () => _write(id, const DhikrCountersCompanion(totalCount: Value(0))),
  );

  @override
  Future<DhikrCounter> recordCount({
    required int counterId,
    required LocalDate date,
    int amount = 1,
  }) => guardDatabase(() {
    if (amount == 0) {
      throw const InvalidRecordException('The amount must not be zero');
    }
    return _db.transaction(() async {
      final counter = await _byId(counterId).getSingleOrNull();
      if (counter == null) throw _notFound(counterId);

      // The CHECK constraints reject any count that would become negative.
      final updated = await _write(
        counterId,
        DhikrCountersCompanion(totalCount: Value(counter.totalCount + amount)),
      );
      await _addToDailyRecord(counterId, date, amount);
      return updated;
    });
  });

  @override
  Future<void> delete(int id) => guardDatabase(
    () => _db.transaction(() async {
      // Foreign keys require the history to go first.
      await (_db.delete(
        _db.dhikrDailyRecords,
      )..where((r) => r.counterId.equals(id))).go();
      final statement = _db.delete(_db.dhikrCounters)
        ..where((c) => c.id.equals(id));
      if (await statement.go() == 0) throw _notFound(id);
      await deleteRemindersFor(_db, type: ReminderType.dhikr, entityId: id);
    }),
  );

  Future<void> _addToDailyRecord(
    int counterId,
    LocalDate date,
    int amount,
  ) async {
    final now = databaseTimestamp(_clock);
    final query = _db.select(_db.dhikrDailyRecords)
      ..where((r) => r.counterId.equals(counterId))
      ..where((r) => r.localDate.equalsValue(date));
    final record = await query.getSingleOrNull();

    if (record == null) {
      await _db
          .into(_db.dhikrDailyRecords)
          .insert(
            DhikrDailyRecordsCompanion.insert(
              counterId: counterId,
              localDate: date,
              count: amount,
              createdAt: now,
              updatedAt: now,
            ),
          );
      return;
    }
    final statement = _db.update(_db.dhikrDailyRecords)
      ..where((r) => r.id.equals(record.id));
    await statement.write(
      DhikrDailyRecordsCompanion(
        count: Value(record.count + amount),
        updatedAt: Value(now),
      ),
    );
  }

  SimpleSelectStatement<$DhikrCountersTable, DhikrCounterRow> _byId(int id) =>
      _db.select(_db.dhikrCounters)..where((c) => c.id.equals(id));

  Future<DhikrCounter> _write(int id, DhikrCountersCompanion changes) async {
    final statement = _db.update(_db.dhikrCounters)
      ..where((c) => c.id.equals(id));
    final rows = await statement.writeReturning(
      changes.copyWith(updatedAt: Value(databaseTimestamp(_clock))),
    );
    if (rows.isEmpty) throw _notFound(id);
    return rows.single.toEntity();
  }

  static RecordNotFoundException _notFound(int id) =>
      RecordNotFoundException('Counter $id does not exist');
}
