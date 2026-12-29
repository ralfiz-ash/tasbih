import 'dart:math';

import '../../../core/time/local_date.dart';
import '../../dhikr/domain/dhikr_counter.dart';
import '../../dhikr/domain/dhikr_daily_record.dart';
import '../../dhikr/domain/goal_progress.dart';

/// Recent dhikr activity across all counters.
class DhikrSummary {
  const DhikrSummary({
    required this.today,
    required this.lastWeek,
    required this.lastMonth,
    this.goalProgress,
  });

  /// Days covered by [lastMonth], today included.
  static const monthDays = 30;
  static const weekDays = 7;

  /// [records] must cover the last [monthDays] days up to [date].
  factory DhikrSummary.of({
    required LocalDate date,
    required List<DhikrCounter> counters,
    required List<DhikrDailyRecord> records,
  }) {
    int countSince(LocalDate first) => records
        .where((r) => !(r.localDate < first) && !(r.localDate > date))
        .fold(0, (sum, r) => sum + r.count);

    final today = {
      for (final r in records)
        if (r.localDate == date) r.counterId: r.count,
    };
    var done = 0;
    var goal = 0;
    for (final counter in counters) {
      final limit = counter.dailyLimit;
      if (!counter.dailyLimitEnabled || limit == null) {
        continue;
      }
      // Extra repetitions of one dhikr do not make up for another.
      done += min(today[counter.id] ?? 0, limit);
      goal += limit;
    }

    return DhikrSummary(
      today: countSince(date),
      lastWeek: countSince(date.addDays(1 - weekDays)),
      lastMonth: countSince(date.addDays(1 - monthDays)),
      goalProgress: goal == 0 ? null : GoalProgress(count: done, goal: goal),
    );
  }

  final int today;
  final int lastWeek;
  final int lastMonth;

  /// Today's progress over all daily limits; null when there are none.
  final GoalProgress? goalProgress;
}
