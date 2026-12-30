import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/time/local_date.dart';
import '../domain/dhikr_daily_record.dart';
import '../domain/dhikr_repositories.dart';
import 'dhikr_mappers.dart';

class DriftDhikrDailyRecordRepository implements DhikrDailyRecordRepository {
  const DriftDhikrDailyRecordRepository(this._db);

  final AppDatabase _db;

  @override
  Future<DhikrDailyRecord?> getForDate(int counterId, LocalDate date) =>
      guardDatabase(() async {
        final query = _db.select(_db.dhikrDailyRecords)
          ..where((r) => r.counterId.equals(counterId))
          ..where((r) => r.localDate.equalsValue(date));
        return (await query.getSingleOrNull())?.toEntity();
      });

  @override
  Stream<List<DhikrDailyRecord>> watchRange(
    LocalDate from,
    LocalDate to, {
    int? counterId,
  }) {
    final query = _db.select(_db.dhikrDailyRecords)
      // YYYY-MM-DD text sorts chronologically.
      ..where((r) => r.localDate.isBetweenValues('$from', '$to'))
      ..orderBy([
        (r) => OrderingTerm.asc(r.localDate),
        (r) => OrderingTerm.asc(r.counterId),
      ]);
    if (counterId != null) query.where((r) => r.counterId.equals(counterId));
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }

  @override
  Stream<Map<int, int>> watchTotals(LocalDate from, LocalDate to) {
    final records = _db.dhikrDailyRecords;
    final total = records.count.sum();
    final query = _db.selectOnly(records)
      ..addColumns([records.counterId, total])
      ..where(records.localDate.isBetweenValues('$from', '$to'))
      ..groupBy([records.counterId]);
    return query
        .watch()
        .map(
          (rows) => {
            for (final row in rows)
              row.read(records.counterId)!: row.read(total) ?? 0,
          },
        )
        .guarded();
  }

  @override
  Stream<({LocalDate first, LocalDate last})?> watchCountedRange() {
    // Two reads from the ends of the date index. MIN and MAX in one query would
    // read every record.
    return _db
        .customSelect(
          'SELECT '
          '(SELECT local_date FROM dhikr_daily_records WHERE count > 0 '
          'ORDER BY local_date LIMIT 1) AS first, '
          '(SELECT local_date FROM dhikr_daily_records WHERE count > 0 '
          'ORDER BY local_date DESC LIMIT 1) AS last',
          readsFrom: {_db.dhikrDailyRecords},
        )
        .watchSingle()
        .map((row) {
          final first = row.read<String?>('first');
          final last = row.read<String?>('last');
          if (first == null || last == null) return null;
          return (first: LocalDate.parse(first), last: LocalDate.parse(last));
        })
        .guarded();
  }
}
