import '../../../core/time/local_date.dart';
import 'dhikr_repositories.dart';
import 'goal_progress.dart';

/// Counting with one counter, from opening its screen until leaving it.
///
/// Operations run one after another in the order they were requested, so fast
/// taps are neither lost nor mixed up with an undo or reset.
class CountingSession {
  CountingSession({
    required this.counterId,
    required this._counters,
    required this._dailyRecords,
    required this._sessions,
    required this._clock,
  });

  final int counterId;
  final DhikrCounterRepository _counters;
  final DhikrDailyRecordRepository _dailyRecords;
  final DhikrSessionRepository _sessions;
  final DateTime Function() _clock;

  Future<void> _lastOperation = Future.value();
  int? _sessionId;

  /// The day of each count that can be undone, latest last. Undoing after
  /// midnight must correct the day on which the count was made.
  final _countedDates = <LocalDate>[];

  bool get canUndo => _countedDates.isNotEmpty;

  /// Counts once and returns the goals reached by exactly this count.
  ///
  /// Counting continues beyond a goal without reporting it again. A goal that
  /// is raised can be reached again.
  Future<Set<DhikrGoal>> count() {
    final date = LocalDate.fromDateTime(_clock());
    return _enqueue(() async {
      final sessionId = _sessionId ??= await _openSession(date);
      final counter = await _counters.recordCount(
        counterId: counterId,
        date: date,
        sessionId: sessionId,
      );
      _countedDates.add(date);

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
    if (_countedDates.isEmpty) return false;
    await _counters.recordCount(
      counterId: counterId,
      date: _countedDates.last,
      amount: -1,
      sessionId: _sessionId,
    );
    _countedDates.removeLast();
    return true;
  });

  /// Sets the overall count to zero and keeps all history. Counts made before
  /// a reset can no longer be undone.
  Future<void> reset() => _enqueue(() async {
    await _counters.resetTotal(counterId);
    _countedDates.clear();
  });

  /// Ends the session after the operations already requested.
  Future<void> close() => _enqueue(() async {
    final sessionId = _sessionId;
    if (sessionId != null) await _sessions.end(sessionId);
    _sessionId = null;
    _countedDates.clear();
  });

  /// Continues a session that the app could not end today, for example because
  /// the system closed it, and otherwise starts a new one.
  Future<int> _openSession(LocalDate date) async {
    final open = await _sessions.getOpen(counterId);
    if (open != null) {
      if (LocalDate.fromDateTime(open.startedAt) == date) return open.id;
      await _sessions.end(open.id);
    }
    return (await _sessions.start(counterId)).id;
  }

  Future<T> _enqueue<T>(Future<T> Function() operation) {
    final result = _lastOperation.then((_) => operation());
    // A failed operation is reported to its caller and must not block the next.
    _lastOperation = result.then((_) {}, onError: (_) {});
    return result;
  }
}
