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

  test('sums periods that include today', () {
    final summary = DhikrSummary.of(
      date: testToday,
      counters: [counter(1)],
      records: [
        for (final (days, count) in [(0, 1), (6, 10), (7, 100), (29, 1000)])
          record(1, days, count),
        record(1, 30, 10000),
      ],
    );
    expect(summary.today, 1);
    expect(summary.lastWeek, 11);
    expect(summary.lastMonth, 1111);
    expect(summary.goalProgress, isNull);
  });

  test('extra repetitions do not fill the goal of another dhikr', () {
    final progress = DhikrSummary.of(
      date: testToday,
      counters: [counter(1, limit: 10), counter(2, limit: 10), counter(4)],
      records: [record(1, 0, 25), record(2, 0, 4), record(4, 0, 9)],
    ).goalProgress!;
    expect((progress.count, progress.goal), (14, 20));
  });
}
