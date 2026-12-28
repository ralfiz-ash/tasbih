import '../../../core/time/local_date.dart';
import 'dhikr_counter.dart';
import 'dhikr_daily_record.dart';
import 'dhikr_preset.dart';
import 'dhikr_session.dart';

/// All repositories report failures as StorageException.
abstract interface class DhikrCounterRepository {
  Stream<List<DhikrCounter>> watchAll({bool includeArchived = false});

  /// Emits null when the counter does not exist.
  Stream<DhikrCounter?> watchById(int id);

  Future<DhikrCounter?> getById(int id);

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
  /// Its total and archived state are ignored, so that saving an edit form
  /// cannot undo counts made in the meantime.
  Future<DhikrCounter> update(DhikrCounter counter);

  Future<void> setArchived(int id, {required bool archived});

  /// Adds [amount] to the counter, to its record for [date] and, when given,
  /// to the session, all in one transaction.
  ///
  /// Counts beyond the daily or target limit are recorded like any other.
  ///
  /// A negative [amount] undoes earlier counts. Nothing changes when any of the
  /// three would drop below zero.
  Future<DhikrCounter> recordCount({
    required int counterId,
    required LocalDate date,
    int amount = 1,
    int? sessionId,
  });

  /// Sets the overall total to zero. This deletes no history: daily records,
  /// today's included, and sessions are kept.
  Future<DhikrCounter> resetTotal(int id);

  /// Deletes a counter that was never used, with its reminders.
  ///
  /// Throws RecordInUseException when it has history; archive it instead.
  Future<void> delete(int id);
}

/// Read-only: records change only through [DhikrCounterRepository.recordCount],
/// which keeps them consistent with the counter.
abstract interface class DhikrDailyRecordRepository {
  Future<DhikrDailyRecord?> getForDate(int counterId, LocalDate date);

  /// Records from [from] to [to], both included, oldest first. Covers every
  /// counter, archived ones too, unless [counterId] is given.
  Stream<List<DhikrDailyRecord>> watchRange(
    LocalDate from,
    LocalDate to, {
    int? counterId,
  });
}

/// Session counts change through [DhikrCounterRepository.recordCount].
abstract interface class DhikrSessionRepository {
  Future<DhikrSession> start(int counterId);

  /// Ends the session. Does nothing when it has already ended.
  Future<DhikrSession> end(int id);

  /// The latest session that has not ended, for resuming after a restart.
  Future<DhikrSession?> getOpen(int counterId);

  /// Newest first.
  Stream<List<DhikrSession>> watchForCounter(int counterId);
}

abstract interface class DhikrPresetRepository {
  /// Active presets in display order.
  Stream<List<DhikrPreset>> watchActive();

  Future<DhikrPreset?> getById(int id);

  Future<void> setActive(int id, {required bool active});
}
