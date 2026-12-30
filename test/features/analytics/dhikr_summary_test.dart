import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/features/analytics/domain/dhikr_summary.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_counter.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_daily_record.dart';

import '../../helpers/pump_app.dart';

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

  DhikrDailyRecord record(int counterId, int daysAgo, int count) =>
      DhikrDailyRecord(
        id: counterId * 100 + daysAgo,
        counterId: counterId,
        localDate: testToday.addDays(-daysAgo),
        count: count,
        createdAt: time,
        updatedAt: time,
      );

  RangeSummary summarize(
    SummaryRange range,
    List<DhikrCounter> counters,
    List<DhikrDailyRecord> records,
  ) => summarizeRange(
    range,
    today: testToday,
    counters: counters,
    records: records,
    defaultDailyGoal: 500,
  );

  test('without goals all counts are compared with the default goal', () {
    final records = [
      for (final (days, count) in [(0, 1), (6, 10), (7, 100), (29, 1000)])
        record(1, days, count),
      record(1, 30, 10000),
      record(1, -1, 10000),
    ];
    for (final (range, count, goal) in [
      (SummaryRange.today, 1, 500),
      (SummaryRange.week, 11, 3500),
      (SummaryRange.month, 1111, 15000),
    ]) {
      final summary = summarize(range, [counter(1)], records);
      expect(summary.total, count);
      expect((summary.progress.count, summary.progress.goal), (count, goal));
      expect(summary.usesDefaultGoal, isTrue);
      expect(summary.leavesOutCounts, isFalse);
    }
  });

  test('goals are multiplied by the days of the range', () {
    final counters = [counter(1, limit: 10), counter(2, limit: 20)];
    final records = [record(1, 0, 6), record(1, 3, 14), record(2, 10, 20)];
    for (final (range, count, goal) in [
      (SummaryRange.today, 6, 30),
      // More on one day makes up for less on another.
      (SummaryRange.week, 20, 210),
      (SummaryRange.month, 40, 900),
    ]) {
      final progress = summarize(range, counters, records).progress;
      expect((progress.count, progress.goal), (count, goal));
    }
  });

  test('extra repetitions do not fill the goal of another dhikr', () {
    final summary = summarize(
      SummaryRange.today,
      [counter(1, limit: 10), counter(2, limit: 10), counter(4)],
      [record(1, 0, 25), record(2, 0, 4), record(4, 0, 9)],
    );
    expect((summary.progress.count, summary.progress.goal), (14, 20));
    expect(summary.total, 38);
    expect(summary.leavesOutCounts, isTrue);
    expect(summary.usesDefaultGoal, isFalse);
  });
}
