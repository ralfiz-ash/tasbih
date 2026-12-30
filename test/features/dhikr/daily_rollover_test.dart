import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/presentation/counting/counting_controller.dart';
import 'package:tasbih/features/dhikr/presentation/dhikr_view_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

/// Moving the wall clock is what a time zone change looks like to the app: the
/// calendar day is read from the phone's local time at each count.
void main() {
  final tomorrow = testToday.addDays(1);

  late TestClock clock;
  late ProviderContainer container;
  late int id;

  Future<void> open(WidgetTester tester) async {
    clock = TestClock(DateTime(2026, 12, 28, 23, 58));
    container = createContainer(clock: clock);
    id = await addCounter(container, dailyLimit: 10);
    container
      ..listen(dhikrOverviewProvider(id), (_, _) {})
      ..listen(countingControllerProvider(id), (_, _) {});
    await tester.pump();
  }

  /// Lets the database streams deliver their events.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 1));
    }
  }

  Future<void> count(WidgetTester tester) async {
    await container.read(countingControllerProvider(id).notifier).count();
    await settle(tester);
  }

  int? shownToday() =>
      container.read(dhikrOverviewProvider(id)).value?.todayCount;

  Future<List<(LocalDate, int)>> stored(WidgetTester tester) async => [
    for (final r in await firstOf(
      tester,
      container
          .read(dhikrDailyRecordRepositoryProvider)
          .watchRange(LocalDate.min, LocalDate.max),
    ))
      (r.localDate, r.count),
  ];

  Future<void> resumeAt(WidgetTester tester, DateTime time) async {
    void go(List<AppLifecycleState> states) =>
        states.forEach(tester.binding.handleAppLifecycleStateChanged);
    go([
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);
    await tester.pump();
    clock.now = time;
    go([
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    container.dispose();
    await tester.pump();
  }

  testWidgets('today starts at zero at midnight and yesterday remains', (
    tester,
  ) async {
    await open(tester);
    await count(tester);
    await count(tester);
    expect(shownToday(), 2);

    clock.now = DateTime(2026, 12, 29);
    await tester.pump(const Duration(minutes: 2));
    await settle(tester);
    expect(shownToday(), 0);

    await count(tester);
    expect(shownToday(), 1);
    expect(await stored(tester), [(testToday, 2), (tomorrow, 1)]);
    await close(tester);
  });

  testWidgets('today is up to date after resuming on another day', (
    tester,
  ) async {
    await open(tester);
    await count(tester);
    await resumeAt(tester, DateTime(2026, 12, 29, 7));
    expect(shownToday(), 0);
    await count(tester);
    expect(await stored(tester), [(testToday, 1), (tomorrow, 1)]);
    await close(tester);
  });

  testWidgets('travelling west and back neither duplicates nor loses counts', (
    tester,
  ) async {
    await open(tester);
    await count(tester);
    clock.now = DateTime(2026, 12, 29, 0, 30);
    await tester.pump(const Duration(minutes: 2));
    await count(tester);
    await count(tester);
    expect(shownToday(), 2);

    // The local day goes back to the 28th.
    await resumeAt(tester, DateTime(2026, 12, 28, 20, 30));
    expect(shownToday(), 1);
    await count(tester);
    expect(shownToday(), 2);
    expect(await stored(tester), [(testToday, 2), (tomorrow, 2)]);

    // The 29th begins a second time and continues its record.
    await resumeAt(tester, DateTime(2026, 12, 29, 6));
    expect(shownToday(), 2);
    await count(tester);
    expect(await stored(tester), [(testToday, 2), (tomorrow, 3)]);
    await close(tester);
  });

  testWidgets('an undo after midnight corrects the day before', (tester) async {
    await open(tester);
    await count(tester);
    await resumeAt(tester, DateTime(2026, 12, 29, 7));
    await container.read(countingControllerProvider(id).notifier).undo();
    expect(await stored(tester), [(testToday, 0)]);
    await close(tester);
  });
}
