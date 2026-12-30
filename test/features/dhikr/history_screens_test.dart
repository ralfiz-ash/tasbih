import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/core/widgets/load_error.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/presentation/history/dhikr_history_tile.dart';
import 'package:tasbih/features/dhikr/presentation/history/history_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

void main() {
  final yesterday = testToday.addDays(-1);

  Future<void> prepare(ProviderContainer container) async {
    final repository = container.read(dhikrCounterRepositoryProvider);
    final a = await addCounter(container, dailyLimit: 10, total: 12);
    final b = await addCounter(container, name: 'Salawat');
    for (final (id, date, amount) in [
      (a, yesterday, 4),
      (b, yesterday, 50),
      (b, testToday.addDays(-3), 9),
    ]) {
      await repository.recordCount(counterId: id, date: date, amount: amount);
    }
    await repository.recordCount(counterId: a, date: testToday);
  }

  Finder tile(String name) => find.ancestor(
    of: find.text(name),
    matching: find.byType(DhikrHistoryTile),
  );

  Finder inTile(String name, String text) =>
      find.descendant(of: tile(name), matching: find.textContaining(text));

  Future<void> open(WidgetTester tester, ProviderContainer container) async {
    unawaited(container.read(appRouterProvider).push(AppRoutes.history));
    await tester.pumpAndSettle();
  }

  bool enabled(WidgetTester tester, String tooltip) =>
      tester
          .widget<IconButton>(
            find
                .ancestor(
                  of: find.byTooltip(tooltip),
                  matching: find.byType(IconButton),
                  matchRoot: true,
                )
                .first,
          )
          .onPressed !=
      null;

  testWidgets('opens from Analytics only, and can be empty', (tester) async {
    await pumpApp(tester);
    expect(find.text('History'), findsNothing);
    await tester.tap(find.text('Analytics'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('History'));
    await tester.pumpAndSettle();
    expect(find.text('No history yet'), findsOneWidget);
  });

  testWidgets('shows an error with retry', (tester) async {
    var fail = true;
    final container = await pumpApp(
      tester,
      prepare: prepare,
      overrides: [
        allRecordsProvider.overrideWith(
          (ref) => fail
              ? Stream.error(const StorageFailureException('Test'))
              : ref
                    .watch(dhikrDailyRecordRepositoryProvider)
                    .watchRange(LocalDate.min, LocalDate.max),
        ),
      ],
    );
    await open(tester, container);
    expect(find.byType(LoadError), findsOneWidget);

    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.byType(DhikrHistoryTile), findsOneWidget);
  });

  testWidgets('shows the day and its dhikr, which do not open anything', (
    tester,
  ) async {
    final container = await pumpApp(tester, prepare: prepare);
    await open(tester, container);
    expect(find.text('Mon, Dec 28, 2026'), findsOneWidget);
    // The daily goal is 10. 13 is 875% more than 4 / 3.
    expect(inTile('Istighfar', '13'), findsOneWidget);
    expect(inTile('Istighfar', '+875%'), findsOneWidget);
    expect(inTile('Istighfar', 'vs 3-day average'), findsOneWidget);
    expect(
      find.descendant(
        of: tile('Istighfar'),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );

    await tester.tap(tile('Istighfar'));
    await tester.pumpAndSettle();
    expect(tile('Istighfar'), findsOneWidget);
  });

  testWidgets('moves between days within the recorded range', (tester) async {
    final container = await pumpApp(tester, prepare: prepare);
    await open(tester, container);
    expect(enabled(tester, 'Next day'), isFalse);

    await tester.tap(find.byTooltip('Previous day'));
    await tester.pumpAndSettle();
    expect(find.text('Yesterday'), findsOneWidget);
    expect(find.text('54'), findsOneWidget);
    expect(find.text('0 / 1'), findsOneWidget);
    expect(inTile('Salawat', '50'), findsOneWidget);
    expect(
      inTile('Istighfar', 'No counts in the 3 days before'),
      findsOneWidget,
    );
    expect(
      find.text('Compared with your current daily goals.'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Previous day'));
    await tester.pumpAndSettle();
    expect(find.text('No dhikr on this day'), findsOneWidget);
    await tester.tap(find.byTooltip('Previous day'));
    await tester.pumpAndSettle();
    expect(find.text('Fri, Dec 25, 2026'), findsOneWidget);
    expect(enabled(tester, 'Previous day'), isFalse);

    // The date picker opens on the selected day.
    await tester.tap(find.text('Fri, Dec 25, 2026'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('27'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Yesterday'), findsOneWidget);
    expect(find.text('54'), findsOneWidget);
  });

  testWidgets('today moves on at midnight', (tester) async {
    final clock = TestClock(DateTime(2026, 12, 28, 23, 59));
    final container = await pumpApp(tester, clock: clock, prepare: prepare);
    await open(tester, container);
    expect(find.text('Mon, Dec 28, 2026'), findsOneWidget);

    clock.now = DateTime(2026, 12, 29);
    await tester.pump(const Duration(minutes: 1));
    await tester.pumpAndSettle();
    expect(find.text('Tue, Dec 29, 2026'), findsOneWidget);
    expect(find.text('Nothing counted yet today'), findsOneWidget);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final container = await pumpApp(tester, prepare: prepare);
    // An overflow fails the test.
    await open(tester, container);
    await tester.tap(find.byTooltip('Previous day'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -900));
    await tester.pumpAndSettle();

    container.read(appRouterProvider).go(AppRoutes.analytics);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -900));
    await tester.pumpAndSettle();
  });
}
