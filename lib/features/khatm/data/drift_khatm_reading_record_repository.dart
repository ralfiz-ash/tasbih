import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/khatm_journey.dart';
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
    KhatmPosition? after,
  }) => guardDatabase(
    () => _db.transaction(() async {
      final journey = await _journey(journeyId);
      if (after != null && journey.position != after) {
        throw const DuplicateRecordException('The journey has moved on');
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
  Future<void> removeLatest(int journeyId) => guardDatabase(
    () => _db.transaction(() async {
      final journey = await _journey(journeyId);
      final latest = await _latest(journeyId);
      if (latest == null || journey.status == KhatmStatus.completed) {
        throw RecordNotFoundException(
          'Khatm journey $journeyId has no reading to undo',
        );
      }
      final statement = _db.delete(_db.khatmReadingRecords)
        ..where((r) => r.id.equals(latest.id));
      await statement.go();
      await _moveJourneyToLatestReading(journeyId, databaseTimestamp(_clock));
    }),
  );

  @override
  Stream<List<KhatmReadingRecord>> watchForJourney(int journeyId) =>
      _watch((r) => r.journeyId.equals(journeyId));

  @override
  Stream<List<KhatmReadingRecord>> watchAll() =>
      _watch((r) => const Constant(true));

  Stream<List<KhatmReadingRecord>> _watch(
    Expression<bool> Function($KhatmReadingRecordsTable) filter,
  ) {
    final query = _db.select(_db.khatmReadingRecords)
      ..where(filter)
      ..orderBy([
        (r) => OrderingTerm.asc(r.readingDate),
        (r) => OrderingTerm.asc(r.id),
      ]);
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }

  Future<KhatmJourney> _journey(int id) async {
    final query = _db.select(_db.khatmJourneys)..where((j) => j.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) {
      throw RecordNotFoundException('Khatm journey $id does not exist');
    }
    return row.toEntity();
  }

  Future<KhatmReadingRecord?> _latest(int journeyId) async {
    final query = _db.select(_db.khatmReadingRecords)
      ..where((r) => r.journeyId.equals(journeyId))
      ..orderBy([
        (r) => OrderingTerm.desc(r.readingDate),
        (r) => OrderingTerm.desc(r.id),
      ])
      ..limit(1);
    return (await query.getSingleOrNull())?.toEntity();
  }

  Future<void> _moveJourneyToLatestReading(int journeyId, DateTime now) async {
    final position =
        (await _latest(journeyId))?.position ?? KhatmPosition.start;
    final statement = _db.update(_db.khatmJourneys)
      ..where((j) => j.id.equals(journeyId));
    await statement.write(
      KhatmJourneysCompanion(
        currentSurah: Value(position.currentSurah),
        completedAyah: Value(position.completedAyah),
        completedJuz: Value(position.completedJuz),
        completedPages: Value(position.completedPages),
        updatedAt: Value(now),
      ),
    );
  }
}
