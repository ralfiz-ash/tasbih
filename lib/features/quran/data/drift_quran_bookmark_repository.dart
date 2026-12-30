import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/time/clock.dart';
import '../domain/ayah_ref.dart';
import '../domain/quran_repositories.dart';

class DriftQuranBookmarkRepository implements QuranBookmarkRepository {
  const DriftQuranBookmarkRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Stream<List<AyahRef>> watchAll() {
    final query = _db.select(_db.quranBookmarks)
      ..orderBy([(b) => OrderingTerm.desc(b.id)]);
    return query
        .watch()
        .map((rows) => [for (final row in rows) AyahRef(row.surah, row.ayah)])
        .guarded();
  }

  @override
  Future<void> setBookmarked(AyahRef ref, {required bool bookmarked}) =>
      guardDatabase(() async {
        if (bookmarked) {
          await _db
              .into(_db.quranBookmarks)
              .insert(
                QuranBookmarksCompanion.insert(
                  surah: ref.surah,
                  ayah: ref.ayah,
                  createdAt: databaseTimestamp(_clock),
                ),
                onConflict: DoNothing(
                  target: [_db.quranBookmarks.surah, _db.quranBookmarks.ayah],
                ),
              );
        } else {
          final statement = _db.delete(_db.quranBookmarks)
            ..where((b) => b.surah.equals(ref.surah) & b.ayah.equals(ref.ayah));
          await statement.go();
        }
      });
}
