import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_counter.dart';
import 'package:tasbih/features/dhikr/domain/goal_progress.dart';
import 'package:tasbih/features/dhikr/domain/save_dhikr_counter.dart';

import '../../helpers/pump_app.dart';

void main() {
  late ProviderContainer container;
  late SaveDhikrCounter save;

  setUp(() {
    container = createContainer();
    container.listen(saveDhikrCounterProvider, (_, _) {});
    save = container.read(saveDhikrCounterProvider);
  });

  Future<List<DhikrCounter>> all() =>
      container.read(dhikrCounterRepositoryProvider).watchAll().first;

  test('creates a counter with trimmed and optional values', () async {
    final issues = await save(
      const DhikrCounterDraft(
        name: ' Salawat ',
        arabicText: '  ',
        meaning: 'Blessings',
        dailyLimitEnabled: true,
        dailyLimit: 100,
      ),
    );
    expect(issues, isEmpty);
    final counter = (await all()).single;
    expect(counter.name, 'Salawat');
    expect(counter.arabicText, isNull);
    expect(counter.meaning, 'Blessings');
    expect(counter.dailyLimit, 100);
    expect(counter.targetLimitEnabled, isFalse);
  });

  test('allows no name and rejects overlong ones', () async {
    expect(await save(DhikrCounterDraft(name: 'a' * 201)), {
      DhikrCounterIssue.nameTooLong,
    });
    expect(await all(), isEmpty);

    // Several counters may have no name.
    for (var i = 0; i < 2; i++) {
      expect(await save(const DhikrCounterDraft(name: '  ')), isEmpty);
    }
    expect((await all()).map((c) => c.name), ['', '']);
  });

  test('rejects missing, zero, negative and overlarge limits', () async {
    for (final limit in [null, 0, -5, SaveDhikrCounter.maxLimit + 1]) {
      expect(
        await save(
          DhikrCounterDraft(
            name: 'Salawat',
            dailyLimitEnabled: true,
            dailyLimit: limit,
            targetLimitEnabled: true,
            targetLimit: limit,
          ),
        ),
        {
          DhikrCounterIssue.dailyLimitInvalid,
          DhikrCounterIssue.targetLimitInvalid,
        },
        reason: '$limit',
      );
    }
    expect(await all(), isEmpty);
  });

  test('ignores an invalid value of a disabled limit', () async {
    expect(
      await save(const DhikrCounterDraft(name: 'Salawat', dailyLimit: 0)),
      isEmpty,
    );
    expect((await all()).single.dailyLimit, isNull);
  });

  test('rejects the name of another counter', () async {
    await addCounter(container, name: 'Subḥān Allāh');
    expect(await save(const DhikrCounterDraft(name: 'subhan allah')), {
      DhikrCounterIssue.nameTaken,
    });
  });

  test('editing keeps the count, history and own name', () async {
    final id = await addCounter(container, total: 7, targetLimit: 5);
    final before = (await all()).single;
    final issues = await save(
      DhikrCounterDraft(
        name: before.name,
        targetLimitEnabled: true,
        targetLimit: 20,
      ),
      existing: before,
    );
    expect(issues, isEmpty);
    final after = (await all()).single;
    expect(after.id, id);
    expect(after.totalCount, 7);
    expect(after.targetLimit, 20);
    final record = await container
        .read(dhikrDailyRecordRepositoryProvider)
        .getForDate(id, testToday);
    expect(record!.count, 7);
  });

  test('starting twice reuses an unused counter, but not a used one', () async {
    container.listen(startDhikrCounterProvider, (_, _) {});
    final start = container.read(startDhikrCounterProvider);
    final first = await start();
    expect(first.isUnnamed, isTrue);
    expect((await start()).id, first.id);

    await container
        .read(dhikrCounterRepositoryProvider)
        .recordCount(counterId: first.id, date: testToday);
    expect((await start()).id, isNot(first.id));
  });

  test('progress stays complete and reports the excess', () {
    const below = GoalProgress(count: 99, goal: 100);
    expect((below.percent, below.remaining, below.exceeded), (99, 1, 0));
    expect(const GoalProgress(count: 199, goal: 200).percent, 99);
    const beyond = GoalProgress(count: 101, goal: 100);
    expect(beyond.isComplete, isTrue);
    expect((beyond.percent, beyond.fraction, beyond.exceeded), (100, 1.0, 1));
    // Raising the goal makes it open again.
    expect(const GoalProgress(count: 101, goal: 200).isComplete, isFalse);
  });
}
