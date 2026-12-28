import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/time/clock.dart';
import '../domain/dhikr_repositories.dart';
import '../domain/dhikr_session.dart';
import 'dhikr_mappers.dart';

class DriftDhikrSessionRepository implements DhikrSessionRepository {
  const DriftDhikrSessionRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Future<DhikrSession> start(int counterId) => guardDatabase(
    () => _db.transaction(() async {
      final counter = _db.select(_db.dhikrCounters)
        ..where((c) => c.id.equals(counterId));
      if (await counter.getSingleOrNull() == null) {
        throw RecordNotFoundException('Counter $counterId does not exist');
      }
      final now = databaseTimestamp(_clock);
      final row = await _db
          .into(_db.dhikrSessions)
          .insertReturning(
            DhikrSessionsCompanion.insert(
              counterId: counterId,
              startedAt: now,
              createdAt: now,
            ),
          );
      return row.toEntity();
    }),
  );

  @override
  Future<DhikrSession> end(int id) => guardDatabase(
    () => _db.transaction(() async {
      final open = _db.update(_db.dhikrSessions)
        ..where((s) => s.id.equals(id))
        ..where((s) => s.endedAt.isNull());
      await open.write(
        DhikrSessionsCompanion(endedAt: Value(databaseTimestamp(_clock))),
      );

      final query = _db.select(_db.dhikrSessions)
        ..where((s) => s.id.equals(id));
      final row = await query.getSingleOrNull();
      if (row == null) {
        throw RecordNotFoundException('Session $id does not exist');
      }
      return row.toEntity();
    }),
  );

  @override
  Future<DhikrSession?> getOpen(int counterId) => guardDatabase(() async {
    final query = _db.select(_db.dhikrSessions)
      ..where((s) => s.counterId.equals(counterId))
      ..where((s) => s.endedAt.isNull())
      ..orderBy([(s) => OrderingTerm.desc(s.id)])
      ..limit(1);
    return (await query.getSingleOrNull())?.toEntity();
  });

  @override
  Stream<List<DhikrSession>> watchForCounter(int counterId) {
    final query = _db.select(_db.dhikrSessions)
      ..where((s) => s.counterId.equals(counterId))
      ..orderBy([
        (s) => OrderingTerm.desc(s.startedAt),
        (s) => OrderingTerm.desc(s.id),
      ]);
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }
}
