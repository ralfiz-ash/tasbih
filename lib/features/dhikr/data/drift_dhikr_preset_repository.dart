import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../domain/dhikr_preset.dart';
import '../domain/dhikr_repositories.dart';
import 'dhikr_mappers.dart';

class DriftDhikrPresetRepository implements DhikrPresetRepository {
  const DriftDhikrPresetRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<DhikrPreset>> watchActive() {
    final query = _db.select(_db.dhikrPresets)
      ..where((p) => p.isActive.equals(true))
      ..orderBy([(p) => OrderingTerm.asc(p.sortOrder)]);
    return query
        .watch()
        .map((rows) => [for (final row in rows) row.toEntity()])
        .guarded();
  }

  @override
  Future<DhikrPreset?> getById(int id) => guardDatabase(() async {
    final query = _db.select(_db.dhikrPresets)..where((p) => p.id.equals(id));
    return (await query.getSingleOrNull())?.toEntity();
  });

  @override
  Future<void> setActive(int id, {required bool active}) =>
      guardDatabase(() async {
        final statement = _db.update(_db.dhikrPresets)
          ..where((p) => p.id.equals(id));
        final changed = await statement.write(
          DhikrPresetsCompanion(isActive: Value(active)),
        );
        if (changed == 0) {
          throw RecordNotFoundException('Preset $id does not exist');
        }
      });
}
