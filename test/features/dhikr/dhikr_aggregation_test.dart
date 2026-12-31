import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/database/app_database.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

/// Totals are added up by SQLite, using the existing indexes.
void main() {
  late AppDatabase database;
  late ProviderContainer container;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    database = openTestDatabase();
    container = createContainer(database: database);
  });

  Future<void> count(int id, LocalDate date, int amount) => container
      .read(dhikrCounterRepositoryProvider)
      .recordCount(counterId: id, date: date, amount: amount);

  test('adds up the days of a range for each counter', () async {
    final a = await addCounter(container, name: 'A');
    final b = await addCounter(container, name: 'B');
    await addCounter(container, name: 'Unused');
    for (final (days, amount) in [
      (0, 1),
      (-6, 10),
      (-7, 100),
      (-29, 1000),
      (-30, 10000),
      (1, 10000),
    ]) {
      await count(a, testToday.addDays(days), amount);
    }
    await count(b, testToday, 5);

    final daily = container.read(dhikrDailyRecordRepositoryProvider);
    for (final (days, total) in [(1, 1), (7, 11), (30, 1111)]) {
      expect(
        await daily.watchTotals(testToday.addDays(1 - days), testToday).first,
        {a: total, b: 5},
      );
    }
  });

  test('finds the first and last counted day', () async {
    final daily = container.read(dhikrDailyRecordRepositoryProvider);
    expect(await daily.watchCountedRange().first, isNull);

    final id = await addCounter(container);
    // Undone, so nothing was counted on this day.
    await count(id, testToday.addDays(-9), 1);
    await count(id, testToday.addDays(-9), -1);
    await count(id, testToday.addDays(-4), 1);
    await count(id, testToday, 1);
    expect(await daily.watchCountedRange().first, (
      first: testToday.addDays(-4),
      last: testToday,
    ));
  });

  test('reads counters with the count of one day', () async {
    final a = await addCounter(container, name: 'A', total: 3);
    final b = await addCounter(container, name: 'B');
    await count(b, testToday.addDays(-1), 7);
    final overviews = await container
        .read(dhikrCounterRepositoryProvider)
        .getOverviews(testToday);
    expect(
      [
        for (final o in overviews)
          (o.counter.id, o.counter.totalCount, o.todayCount),
      ],
      [(a, 3, 3), (b, 7, 0)],
    );
  });

  test('lists the last counted first, whatever else changes', () async {
    final clock = TestClock(DateTime(2026, 12, 28, 9));
    container = createContainer(database: openTestDatabase(), clock: clock);
    final repository = container.read(dhikrCounterRepositoryProvider);
    Future<String> order() async =>
        [for (final c in await repository.watchAll().first) c.name].join();
    Future<void> later(Future<void> Function() action) {
      clock.advance(const Duration(minutes: 1));
      return action();
    }

    final ids = <int>[];
    for (final name in ['A', 'B', 'C']) {
      await later(() async => ids.add(await addCounter(container, name: name)));
    }
    final [a, b, _] = ids;
    expect(await order(), 'CBA');
    await later(() => count(a, testToday, 1));
    expect(await order(), 'ACB');
    await later(() => count(b, testToday.addDays(1), 1));
    expect(await order(), 'BAC');

    // Neither editing nor resetting is counting.
    await later(() async {
      final counter = await repository.getById(a);
      await repository.update(counter!.copyWith(meaning: () => 'x'));
    });
    await later(() => repository.resetTotal(a));
    expect(await order(), 'BAC');
  });

  test('uses the existing indexes', () async {
    Future<String> plan(String sql) async => [
      for (final row
          in await database.customSelect('EXPLAIN QUERY PLAN $sql').get())
        row.read<String>('detail'),
    ].join('; ');

    const dates = 'idx_dhikr_daily_records_local_date';
    for (final (sql, index) in [
      (
        'SELECT counter_id, SUM(count) FROM dhikr_daily_records '
            "WHERE local_date BETWEEN '2026-12-01' AND '2026-12-30' "
            'GROUP BY counter_id',
        dates,
      ),
      (
        'SELECT local_date FROM dhikr_daily_records WHERE count > 0 '
            'ORDER BY local_date LIMIT 1',
        dates,
      ),
      (
        'SELECT * FROM dhikr_counters c LEFT JOIN dhikr_daily_records r '
            "ON r.counter_id = c.id AND r.local_date = '2026-12-30' "
            'ORDER BY c.id',
        'sqlite_autoindex_dhikr_daily_records_1',
      ),
      (
        'SELECT * FROM dhikr_counters c ORDER BY COALESCE((SELECT updated_at '
            'FROM dhikr_daily_records r WHERE r.counter_id = c.id '
            'ORDER BY local_date DESC LIMIT 1), c.created_at) DESC',
        'sqlite_autoindex_dhikr_daily_records_1',
      ),
    ]) {
      expect(await plan(sql), contains(index), reason: sql);
    }
  });
}
