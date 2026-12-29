import '../../../core/text/text_normalizer.dart';
import 'dhikr_counter.dart';
import 'goal_progress.dart';

/// A counter together with today's count.
class DhikrCounterOverview {
  const DhikrCounterOverview({required this.counter, required this.todayCount});

  final DhikrCounter counter;
  final int todayCount;

  /// Null while the daily limit is disabled.
  GoalProgress? get dailyProgress {
    final limit = counter.dailyLimit;
    if (!counter.dailyLimitEnabled || limit == null) return null;
    return GoalProgress(count: todayCount, goal: limit);
  }

  /// Null while the overall target is disabled.
  GoalProgress? get overallProgress {
    final target = counter.targetLimit;
    if (!counter.targetLimitEnabled || target == null) return null;
    return GoalProgress(count: counter.totalCount, goal: target);
  }

  /// Whether the name or any text of the counter contains [query].
  bool matches(String query) {
    final key = normalizeForSearch(query);
    return [
      counter.name,
      counter.arabicText,
      counter.transliteration,
      counter.meaning,
    ].nonNulls.any((text) => normalizeForSearch(text).contains(key));
  }

  @override
  bool operator ==(Object other) =>
      other is DhikrCounterOverview &&
      other.counter == counter &&
      other.todayCount == todayCount;

  @override
  int get hashCode => Object.hash(counter, todayCount);
}
