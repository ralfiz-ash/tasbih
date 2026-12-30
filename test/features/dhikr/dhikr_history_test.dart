import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_history.dart';
import 'package:tasbih/features/dhikr/presentation/history/history_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

void main() {
  late ProviderContainer container;
  late TestClock clock;
  final yesterday = testToday.addDays(-1);

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    clock = TestClock(DateTime(2026, 12, 20, 9));
    container = createContainer(clock: clock);
  });

  Future<void> count(int id, LocalDate date, int amount) => container
      .read(dhikrCounterRepositoryProvider)
      .recordCount(counterId: id, date: date, amount: amount);

  Future<DhikrDaySummary> summary(LocalDate date) {
    container.listen(daySummaryProvider(date), (_, _) {});
    return container.read(daySummaryProvider(date).future);
  }

  Future<({LocalDate first, LocalDate last})?> range() {
    container.listen(historyRangeProvider, (_, _) {});
    return container.read(historyRangeProvider.future);
  }

  test('is empty without counts', () async {
    final id = await addCounter(container);
    // Everything was undone.
    await count(id, testToday, 1);
    await count(id, testToday, -1);
    final day = await summary(testToday);
    expect((day.total, day.goals), (0, 0));
    expect(day.entries, isEmpty);
    expect(await range(), isNull);
  });

  test('summarizes only the selected day', () async {
    final a = await addCounter(container, name: 'A', dailyLimit: 10);
    final b = await addCounter(container, name: 'B', dailyLimit: 100);
    final c = await addCounter(container, name: 'C');
    // Created after the day before yesterday.
    clock.now = DateTime(2026, 12, 27, 8);
    await addCounter(container, name: 'D', dailyLimit: 5);
    await count(a, yesterday, 12);
    await count(b, yesterday, 40);
    await count(c, yesterday, 3);
    await count(c, testToday, 1000);
    // A reset does not change history.
    await container.read(dhikrCounterRepositoryProvider).resetTotal(a);

    final day = await summary(yesterday);
    expect(day.total, 55);
    expect(day.entries.map((e) => (e.counter.name, e.count)), [
      ('B', 40),
      ('A', 12),
      ('C', 3),
    ]);
    expect((day.goalsReached, day.goals), (1, 3));
    expect((await summary(testToday.addDays(-2))).goals, 2);
  });

  test('compares a dhikr with its own three days before', () async {
    final a = await addCounter(container, name: 'A');
    final b = await addCounter(container, name: 'B');
    // Too long ago to be compared.
    await count(a, testToday.addDays(-4), 1000);
    await count(a, testToday.addDays(-3), 30);
    await count(a, testToday.addDays(-1), 60);
    await count(a, testToday, 45);
    await count(b, testToday, 20);

    final [first, second] = (await summary(testToday)).entries;
    expect(first.previousCounts, [30, 0, 60]);
    // The average is 30.
    expect(first.changePercent, 50);
    expect(second.previousCounts, [0, 0, 0]);
    expect(second.changePercent, isNull);

    await count(a, testToday, -30);
    await pumpEventQueue();
    expect((await summary(testToday)).entries.last.changePercent, -50);
  });

  test('offers the days from the first count until today', () async {
    clock.now = DateTime(2026, 12, 28, 9);
    final a = await addCounter(container);
    await count(a, testToday.addDays(-7), 1);
    expect(await range(), (first: testToday.addDays(-7), last: testToday));
  });
}
