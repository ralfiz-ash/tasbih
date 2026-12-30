import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/preferences/app_preferences_repository.dart';
import '../../dhikr/domain/dhikr_repositories.dart';
import '../domain/home_widget_repositories.dart';
import '../domain/widget_count.dart';

class DriftWidgetCountRepository implements WidgetCountRepository {
  const DriftWidgetCountRepository(this._db, this._counters, this._preferences);

  /// The ids recorded by the latest call, separated by commas.
  ///
  /// These are enough to recognize a repetition: whatever the platform hands
  /// over again was part of the latest call, or was never recorded.
  static const _key = 'home_widget.applied_counts';

  final AppDatabase _db;
  final DhikrCounterRepository _counters;
  final AppPreferencesRepository _preferences;

  @override
  Future<void> apply(List<WidgetCount> counts) async {
    if (counts.isEmpty) return;
    await guardDatabase(
      () => _db.transaction(() async {
        final applied = {...?(await _preferences.get(_key))?.value.split(',')};
        for (final count in counts) {
          if (applied.contains(count.id)) continue;
          try {
            await _counters.recordCount(
              counterId: count.counterId,
              date: count.date,
              amount: count.count,
            );
          } on RecordNotFoundException {
            // The dhikr was deleted together with its history.
          }
        }
        await _preferences.setAll({_key: counts.map((c) => c.id).join(',')});
      }),
    );
  }
}
