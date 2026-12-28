import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/database/reminder_cleanup.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/reminders/reminder_type.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_repositories.dart';
import 'khatm_mappers.dart';

class DriftKhatmJourneyRepository implements KhatmJourneyRepository {
  const DriftKhatmJourneyRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Stream<List<KhatmJourney>> watchAll({KhatmStatus? status}) {
    final query = _db.select(_db.khatmJourneys)
      ..orderBy([(j) => OrderingTerm.desc(j.id)]);
    if (status != null) query.where((j) => j.status.equals(status.name));
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }

  @override
  Future<KhatmJourney?> getById(int id) => guardDatabase(() async {
    final query = _db.select(_db.khatmJourneys)..where((j) => j.id.equals(id));
    return (await query.getSingleOrNull())?.toEntity();
  });

  @override
  Future<KhatmJourney> create({
    required String title,
    required LocalDate startDate,
    required LocalDate targetDate,
  }) => guardDatabase(() async {
    final now = databaseTimestamp(_clock);
    final row = await _db
        .into(_db.khatmJourneys)
        .insertReturning(
          KhatmJourneysCompanion.insert(
            title: _validTitle(title),
            startDate: startDate,
            targetDate: targetDate,
            status: KhatmStatus.active.name,
            createdAt: now,
            updatedAt: now,
          ),
        );
    return row.toEntity();
  });

  @override
  Future<KhatmJourney> update(KhatmJourney journey) => guardDatabase(() async {
    final statement = _db.update(_db.khatmJourneys)
      ..where((j) => j.id.equals(journey.id));
    final rows = await statement.writeReturning(
      KhatmJourneysCompanion(
        title: Value(_validTitle(journey.title)),
        startDate: Value(journey.startDate),
        targetDate: Value(journey.targetDate),
        status: Value(journey.status.name),
        updatedAt: Value(databaseTimestamp(_clock)),
      ),
    );
    if (rows.isEmpty) throw _notFound(journey.id);
    return rows.single.toEntity();
  });

  @override
  Future<void> delete(int id) => guardDatabase(
    () => _db.transaction(() async {
      final statement = _db.delete(_db.khatmJourneys)
        ..where((j) => j.id.equals(id));
      // Foreign keys reject this when reading records exist.
      if (await statement.go() == 0) throw _notFound(id);
      await deleteRemindersFor(_db, type: ReminderType.khatm, entityId: id);
    }),
  );

  static String _validTitle(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw const InvalidRecordException('The title must not be blank');
    }
    return trimmed;
  }

  static RecordNotFoundException _notFound(int id) =>
      RecordNotFoundException('Khatm journey $id does not exist');
}
