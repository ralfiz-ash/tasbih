import '../../../core/time/local_date.dart';
import 'dhikr_counter.dart';
import 'dhikr_daily_record.dart';
import 'goal_progress.dart';

/// How often [counter] was counted on one day and on the days before it.
class DhikrDayEntry {
  const DhikrDayEntry({
    required this.counter,
    required this.count,
    required this.previousCounts,
  });

  /// How many earlier days a day is compared with.
  static const comparedDays = 3;

  final DhikrCounter counter;
  final int count;

  /// The counts of the [comparedDays] days before, oldest first. A day without
  /// counts is 0.
  final List<int> previousCounts;

  bool get hasPreviousCounts => previousCounts.any((count) => count > 0);

  /// How many percent [count] is above or below the average of the earlier
  /// days; null when nothing was counted on them.
  int? get changePercent {
    if (!hasPreviousCounts) return null;
    final sum = previousCounts.fold(0, (sum, count) => sum + count);
    return (count * comparedDays - sum) * 100 ~/ sum;
  }

  /// Progress towards the counter's current daily goal; null without one.
  /// Earlier goals are not stored.
  GoalProgress? get dailyProgress => counter.dailyProgressFor(count);
}

/// Everything that was counted on one day.
class DhikrDaySummary {
  const DhikrDaySummary({
    required this.date,
    required this.entries,
    required this.goalsReached,
    required this.goals,
  });

  /// [records] may contain other days, and must contain the
  /// [DhikrDayEntry.comparedDays] days before [date].
  factory DhikrDaySummary.of({
    required LocalDate date,
    required List<DhikrCounter> counters,
    required List<DhikrDailyRecord> records,
  }) {
    final counts = {
      for (final record in records)
        (record.counterId, record.localDate): record.count,
    };
    int countOn(DhikrCounter counter, LocalDate day) =>
        counts[(counter.id, day)] ?? 0;

    // A dhikr that did not exist yet could not miss its goal.
    final goals = [
      for (final counter in counters)
        if (countOn(counter, date) > 0 ||
            !(date < LocalDate.fromDateTime(counter.createdAt)))
          ?counter.dailyProgressFor(countOn(counter, date)),
    ];
    return DhikrDaySummary(
      date: date,
      entries: [
        for (final counter in counters)
          // Zero when every count was undone.
          if (countOn(counter, date) > 0)
            DhikrDayEntry(
              counter: counter,
              count: countOn(counter, date),
              previousCounts: [
                for (var i = DhikrDayEntry.comparedDays; i > 0; i--)
                  countOn(counter, date.addDays(-i)),
              ],
            ),
      ]..sort((a, b) => b.count - a.count),
      goalsReached: goals.where((goal) => goal.isComplete).length,
      goals: goals.length,
    );
  }

  final LocalDate date;

  /// Most repetitions first.
  final List<DhikrDayEntry> entries;

  /// How many of the daily [goals] were reached.
  final int goalsReached;
  final int goals;

  int get total => entries.fold(0, (sum, entry) => sum + entry.count);
}
