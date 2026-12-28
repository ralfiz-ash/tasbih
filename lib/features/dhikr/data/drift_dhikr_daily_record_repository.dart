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
}
