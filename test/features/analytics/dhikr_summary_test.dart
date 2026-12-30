import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/features/analytics/domain/dhikr_summary.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_counter.dart';

void main() {
  final time = DateTime.utc(2026);

  DhikrCounter counter(int id, {int? limit}) => DhikrCounter(
    id: id,
    name: '$id',
    totalCount: 0,
    dailyLimitEnabled: limit != null,
    dailyLimit: limit,
    targetLimitEnabled: false,
    createdAt: time,
    updatedAt: time,
  );

  RangeSummary summarize(
    SummaryRange range,
    List<DhikrCounter> counters,
    Map<int, int> counts,
  ) => summarizeRange(
    range,
    counters: counters,
    counts: counts,
    defaultDailyGoal: 500,
  );

  test('without goals all counts are compared with the default goal', () {
    for (final (range, goal) in [
      (SummaryRange.today, 500),
      (SummaryRange.week, 3500),
      (SummaryRange.month, 15000),
    ]) {
      final summary = summarize(range, [counter(1)], {1: 11});
      expect(summary.total, 11);
      expect((summary.progress.count, summary.progress.goal), (11, goal));
      expect(summary.usesDefaultGoal, isTrue);
      expect(summary.leavesOutCounts, isFalse);
    }
  });

  test('goals are multiplied by the days of the range', () {
    final counters = [counter(1, limit: 10), counter(2, limit: 20)];
    for (final (range, counts, count, goal) in [
      (SummaryRange.today, {1: 6}, 6, 30),
      // More on one day makes up for less on another.
      (SummaryRange.week, {1: 20}, 20, 210),
      (SummaryRange.month, {1: 20, 2: 20}, 40, 900),
    ]) {
      final progress = summarize(range, counters, counts).progress;
      expect((progress.count, progress.goal), (count, goal));
    }
  });

  test('extra repetitions do not fill the goal of another dhikr', () {
    final summary = summarize(
      SummaryRange.today,
      [counter(1, limit: 10), counter(2, limit: 10), counter(4)],
      {1: 25, 2: 4, 4: 9},
    );
    expect((summary.progress.count, summary.progress.goal), (14, 20));
    expect(summary.total, 38);
    expect(summary.leavesOutCounts, isTrue);
    expect(summary.usesDefaultGoal, isFalse);
  });
}
