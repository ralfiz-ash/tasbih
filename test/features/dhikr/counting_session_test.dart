import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/domain/counting_session.dart';
import 'package:tasbih/features/dhikr/domain/goal_progress.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

void main() {
  late ProviderContainer container;
  late TestClock clock;

  setUp(() {
    clock = TestClock(DateTime(2026, 12, 28, 23, 59));
    container = createContainer(clock: clock);
  });

  CountingSession open(int id) => CountingSession(
    counterId: id,
    counters: container.read(dhikrCounterRepositoryProvider),
    dailyRecords: container.read(dhikrDailyRecordRepositoryProvider),
    sessions: container.read(dhikrSessionRepositoryProvider),
    clock: clock.call,
  );

  Future<int> total(int id) async =>
      (await container.read(dhikrCounterRepositoryProvider).getById(id))!
          .totalCount;

  Future<int> onDay(int id, LocalDate date) async =>
      (await container
              .read(dhikrDailyRecordRepositoryProvider)
              .getForDate(id, date))
          ?.count ??
      0;

  Future<List<int>> sessionCounts(int id) async => [
    for (final s
        in await container
            .read(dhikrSessionRepositoryProvider)
            .watchForCounter(id)
            .first)
      s.count,
  ];

  test('every fast tap counts exactly once', () async {
    final id = await addCounter(container);
    final session = open(id);
    await Future.wait([for (var i = 0; i < 50; i++) session.count()]);

    expect(await total(id), 50);
    expect(await onDay(id, testToday), 50);
    expect(await sessionCounts(id), [50]);
  });

  test('reports each goal once and counts beyond both', () async {
    final id = await addCounter(container, dailyLimit: 2, targetLimit: 3);
    final session = open(id);
    expect(
      [for (var i = 0; i < 5; i++) await session.count()],
      [
        <DhikrGoal>{},
        {DhikrGoal.daily},
        {DhikrGoal.overall},
        <DhikrGoal>{},
        <DhikrGoal>{},
      ],
    );
    expect(await total(id), 5);
    expect(await onDay(id, testToday), 5);
  });

  test('reports both goals when one count reaches them', () async {
    final id = await addCounter(container, dailyLimit: 1, targetLimit: 1);
    expect(await open(id).count(), DhikrGoal.values.toSet());
  });

  test('ignores disabled goals', () async {
    final id = await addCounter(container, dailyLimit: 1, targetLimit: 1);
    final repository = container.read(dhikrCounterRepositoryProvider);
    final counter = (await repository.getById(id))!;
    await repository.update(
      counter.copyWith(dailyLimitEnabled: false, targetLimitEnabled: false),
    );
    expect(await open(id).count(), isEmpty);
  });

  test('undo corrects all totals and stops at the first count', () async {
    final id = await addCounter(container, total: 4);
    final session = open(id);
    expect(session.canUndo, isFalse);
    expect(await session.undo(), isFalse);

    await session.count();
    await session.count();
    expect(await session.undo(), isTrue);
    expect(await total(id), 5);
    expect(await onDay(id, testToday), 5);
    expect(await sessionCounts(id), [1]);

    expect(await session.undo(), isTrue);
    expect(await session.undo(), isFalse);
    expect(await total(id), 4);
    expect(session.canUndo, isFalse);
  });

  test('undo after midnight corrects the day of the count', () async {
    final id = await addCounter(container);
    final session = open(id);
    await session.count();
    clock.advance(const Duration(minutes: 2));
    await session.count();
    final tomorrow = testToday.addDays(1);
    expect(await onDay(id, tomorrow), 1);

    await session.undo();
    await session.undo();
    expect(await onDay(id, testToday), 0);
    expect(await onDay(id, tomorrow), 0);
    expect(await total(id), 0);
  });

  test('reset clears the total, keeps history and cannot be undone', () async {
    final id = await addCounter(container);
    final session = open(id);
    await session.count();
    await session.count();
    await session.reset();

    expect(await total(id), 0);
    expect(await onDay(id, testToday), 2);
    expect(await sessionCounts(id), [2]);
    expect(await session.undo(), isFalse);

    await session.count();
    expect(await total(id), 1);
    expect(await onDay(id, testToday), 3);
  });

  test('continues an unfinished session of the same day only', () async {
    final id = await addCounter(container);
    await open(id).count();
    final resumed = open(id);
    await resumed.count();
    expect(await sessionCounts(id), [2]);

    await resumed.close();
    expect(
      await container.read(dhikrSessionRepositoryProvider).getOpen(id),
      isNull,
    );
    await open(id).count();
    clock.advance(const Duration(days: 1));
    await open(id).count();
    expect(await sessionCounts(id), unorderedEquals([2, 1, 1]));
  });

  test('opening a counter without counting stores no session', () async {
    final id = await addCounter(container);
    await open(id).close();
    expect(await sessionCounts(id), isEmpty);
  });

  test('a failed count is reported and does not block the queue', () async {
    final session = open(999);
    await expectLater(session.count(), throwsA(isA<StorageException>()));
    expect(session.canUndo, isFalse);
    expect(await session.undo(), isFalse);
  });
}
