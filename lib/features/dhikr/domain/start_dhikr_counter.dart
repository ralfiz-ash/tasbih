import 'dhikr_counter.dart';
import 'dhikr_repositories.dart';

/// Starts a counter without a name, so that counting can begin at once.
class StartDhikrCounter {
  const StartDhikrCounter(this._counters);

  final DhikrCounterRepository _counters;

  /// Reuses a counter that was started but never used, so that opening and
  /// leaving the counting screen does not leave empty counters behind.
  Future<DhikrCounter> call() async {
    final counters = await _counters.watchAll().first;
    return counters.where((c) => c.isUntouched).firstOrNull ??
        await _counters.create(name: '');
  }
}
