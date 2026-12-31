import '../../../core/time/local_date.dart';
import 'dhikr_counter.dart';
import 'dhikr_counter_overview.dart';
import 'dhikr_daily_record.dart';
import 'dhikr_preset.dart';

/// All repositories report failures as StorageException.
abstract interface class DhikrCounterRepository {
  /// Last counted first. A counter without counts is placed by its creation;
  /// editing or resetting a counter does not move it.
  Stream<List<DhikrCounter>> watchAll();

  /// Emits null when the counter does not exist.
  Stream<DhikrCounter?> watchById(int id);

  Future<DhikrCounter?> getById(int id);

  /// Every counter with its count on [date], read once and in one query, so the
  /// two always belong together.
  Future<List<DhikrCounterOverview>> getOverviews(LocalDate date);

  /// An empty [name] creates an unnamed counter.
  Future<DhikrCounter> create({
    required String name,
    String? arabicText,
    String? transliteration,
    String? meaning,
    bool dailyLimitEnabled = false,
    int? dailyLimit,
    bool targetLimitEnabled = false,
    int? targetLimit,
  });

  /// Saves the text and limits of [counter].
  ///
  /// Its total is ignored, so that saving an edit form cannot undo counts made
  /// in the meantime.
  Future<DhikrCounter> update(DhikrCounter counter);

  /// Adds [amount] to the counter and to its record for [date], in one
  /// transaction.
  ///
  /// Counts beyond the daily or target limit are recorded like any other.
  ///
  /// A negative [amount] undoes earlier counts. Nothing changes when either
  /// would drop below zero.
  Future<DhikrCounter> recordCount({
    required int counterId,
    required LocalDate date,
    int amount = 1,
  });

  /// Sets the overall total to zero. This deletes no history: daily records,
  /// today's included, are kept.
  Future<DhikrCounter> resetTotal(int id);

  /// Permanently deletes a counter with its daily records and reminders.
  Future<void> delete(int id);
}

/// Read-only: records change only through [DhikrCounterRepository.recordCount],
/// which keeps them consistent with the counter.
abstract interface class DhikrDailyRecordRepository {
  Future<DhikrDailyRecord?> getForDate(int counterId, LocalDate date);

  /// Records from [from] to [to], both included, oldest first. Covers every
  /// counter unless [counterId] is given.
  Stream<List<DhikrDailyRecord>> watchRange(
    LocalDate from,
    LocalDate to, {
    int? counterId,
  });

  /// The repetitions of each counter from [from] to [to], both included, by
  /// counter id. Added up by the database; counters without a record are left
  /// out.
  Stream<Map<int, int>> watchTotals(LocalDate from, LocalDate to);

  /// The first and last day with a count; null while nothing is counted.
  Stream<({LocalDate first, LocalDate last})?> watchCountedRange();
}

abstract interface class DhikrPresetRepository {
  /// Active presets in display order.
  Stream<List<DhikrPreset>> watchActive();

  Future<DhikrPreset?> getById(int id);

  Future<void> setActive(int id, {required bool active});
}
