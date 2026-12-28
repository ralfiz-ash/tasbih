import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/khatm_position.dart';
import '../domain/khatm_reading_record.dart';
import '../domain/khatm_repositories.dart';
import 'khatm_mappers.dart';

class DriftKhatmReadingRecordRepository
    implements KhatmReadingRecordRepository {
  const DriftKhatmReadingRecordRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Future<KhatmReadingRecord> add({
    required int journeyId,
    required KhatmPosition position,
    required LocalDate readingDate,
  }) => guardDatabase(
    () => _db.transaction(() async {
      final journey = _db.select(_db.khatmJourneys)
        ..where((j) => j.id.equals(journeyId));
      if (await journey.getSingleOrNull() == null) {
        throw RecordNotFoundException(
          'Khatm journey $journeyId does not exist',
        );
      }

      final now = databaseTimestamp(_clock);
      final record = await _db
          .into(_db.khatmReadingRecords)
          .insertReturning(
            KhatmReadingRecordsCompanion.insert(
              journeyId: journeyId,
              currentSurah: position.currentSurah,
              completedAyah: position.completedAyah,
              completedJuz: position.completedJuz,
              completedPages: position.completedPages,
              readingDate: readingDate,
              createdAt: now,
            ),
          );
      await _moveJourneyToLatestReading(journeyId, now);
      return record.toEntity();
    }),
  );

  @override
  Stream<List<KhatmReadingRecord>> watchForJourney(int journeyId) {
    final query = _db.select(_db.khatmReadingRecords)
      ..where((r) => r.journeyId.equals(journeyId))
      ..orderBy([
        (r) => OrderingTerm.asc(r.readingDate),
        (r) => OrderingTerm.asc(r.id),
      ]);
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }

  Future<void> _moveJourneyToLatestReading(int journeyId, DateTime now) async {
    final query = _db.select(_db.khatmReadingRecords)
      ..where((r) => r.journeyId.equals(journeyId))
      ..orderBy([
        (r) => OrderingTerm.desc(r.readingDate),
        (r) => OrderingTerm.desc(r.id),
      ])
      ..limit(1);
    final latest = await query.getSingle();

    final statement = _db.update(_db.khatmJourneys)
      ..where((j) => j.id.equals(journeyId));
    await statement.write(
      KhatmJourneysCompanion(
        currentSurah: Value(latest.currentSurah),
        completedAyah: Value(latest.completedAyah),
        completedJuz: Value(latest.completedJuz),
        completedPages: Value(latest.completedPages),
        updatedAt: Value(now),
      ),
    );
  }
}
