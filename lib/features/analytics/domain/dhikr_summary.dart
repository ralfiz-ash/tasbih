import 'dart:math';

import '../../../core/time/local_date.dart';
import '../../dhikr/domain/dhikr_counter.dart';
import '../../dhikr/domain/dhikr_daily_record.dart';
import '../../dhikr/domain/goal_progress.dart';

/// The days up to and including today that a figure covers.
enum SummaryRange {
  today(1),
  week(7),
  month(30);

  const SummaryRange(this.days);

  final int days;
}

/// Activity across all counters during one range.
class RangeSummary {
  const RangeSummary({
    required this.total,
    required this.progress,
    required this.usesDefaultGoal,
    required this.leavesOutCounts,
  });

  /// All repetitions, with or without a goal.
  final int total;

  /// The daily goals of all counters, times the days of the range.
  final GoalProgress progress;

  /// Whether no counter has a daily goal, so that [progress] compares all
  /// repetitions with the default goal.
  final bool usesDefaultGoal;

  /// Whether [total] contains repetitions of counters without a goal, which
  /// [progress] does not.
  final bool leavesOutCounts;
}

/// Summarizes [range]. [records] must cover it, and may contain other days.
RangeSummary summarizeRange(
  SummaryRange range, {
  required LocalDate today,
  required List<DhikrCounter> counters,
  required List<DhikrDailyRecord> records,
  required int defaultDailyGoal,
}) {
  final first = today.addDays(1 - range.days);
  final counts = <int, int>{};
  for (final record in records) {
    if (record.localDate < first || record.localDate > today) continue;
    counts[record.counterId] = (counts[record.counterId] ?? 0) + record.count;
  }
  final total = counts.values.fold(0, (sum, count) => sum + count);

  var done = 0;
  var goal = 0;
  var withGoal = 0;
  for (final counter in counters) {
    final limit = counter.dailyLimit;
    if (!counter.dailyLimitEnabled || limit == null) continue;
    final count = counts[counter.id] ?? 0;
    // Extra repetitions of one dhikr do not make up for another.
    done += min(count, limit * range.days);
    goal += limit * range.days;
    withGoal += count;
  }
  final usesDefaultGoal = goal == 0;
  return RangeSummary(
    total: total,
    progress: usesDefaultGoal
        ? GoalProgress(count: total, goal: defaultDailyGoal * range.days)
        : GoalProgress(count: done, goal: goal),
    usesDefaultGoal: usesDefaultGoal,
    leavesOutCounts: !usesDefaultGoal && withGoal < total,
  );
}
