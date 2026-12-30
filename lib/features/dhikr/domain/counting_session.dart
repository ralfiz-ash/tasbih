import '../../../core/time/local_date.dart';
import 'dhikr_repositories.dart';
import 'goal_progress.dart';

/// Counting with one counter while its screen is open.
///
/// Operations run one after another in the order they were requested, so fast
/// taps are neither lost nor mixed up with an undo or reset.
class CountingSession {
  CountingSession({
    required this.counterId,
    required this._counters,
    required this._dailyRecords,
    required this._clock,
  });

  final int counterId;
  final DhikrCounterRepository _counters;
  final DhikrDailyRecordRepository _dailyRecords;
  final DateTime Function() _clock;

  Future<void> _lastOperation = Future.value();

  /// The day of each count that can be undone, latest last. An undo after
  /// midnight must correct the day on which the count was made.
  final _counted = <LocalDate>[];

  bool get canUndo => _counted.isNotEmpty;

  /// Counts once and returns the goals reached by exactly this count.
  ///
  /// Counting continues beyond a goal without reporting it again. A goal that
  /// is raised can be reached again.
  Future<Set<DhikrGoal>> count() {
    final date = LocalDate.fromDateTime(_clock());
    return _enqueue(() async {
      final counter = await _counters.recordCount(
        counterId: counterId,
        date: date,
      );
      _counted.add(date);

      final record = await _dailyRecords.getForDate(counterId, date);
      return {
        if (counter.dailyLimitEnabled && record?.count == counter.dailyLimit)
          DhikrGoal.daily,
        if (counter.targetLimitEnabled &&
            counter.totalCount == counter.targetLimit)
          DhikrGoal.overall,
      };
    });
  }

  /// Removes the latest count. Returns false when there is nothing to undo.
  Future<bool> undo() => _enqueue(() async {
    if (_counted.isEmpty) return false;
    await _counters.recordCount(
      counterId: counterId,
      date: _counted.last,
      amount: -1,
    );
    _counted.removeLast();
    return true;
  });

  /// Sets the overall count to zero and keeps all history. Counts made before
  /// a reset can no longer be undone.
  Future<void> reset() => _enqueue(() async {
    await _counters.resetTotal(counterId);
    _counted.clear();
  });

  Future<T> _enqueue<T>(Future<T> Function() operation) {
    final result = _lastOperation.then((_) => operation());
    // A failed operation is reported to its caller and must not block the next.
    _lastOperation = result.then((_) {}, onError: (_) {});
    return result;
  }
}
