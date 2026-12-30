import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/features/khatm/domain/khatm_journey.dart';
import 'package:tasbih/features/khatm/domain/khatm_reading_entry.dart';
import 'package:tasbih/features/khatm/domain/khatm_reading_record.dart';
import 'package:tasbih/features/khatm/khatm_providers.dart';
import 'package:tasbih/features/khatm/presentation/khatm_dashboard_screen.dart';
import 'package:tasbih/features/khatm/presentation/record_reading_screen.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/presentation/reader/quran_reader_screen.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_quran.dart';

void main() {
  /// A journey from [startsIn] days from today, with a reading up to each of
  /// [readings] on consecutive days.
  Future<void> addJourney(
    ProviderContainer container, {
    String title = 'Ramadan',
    int startsIn = 0,
    List<AyahRef> readings = const [],
  }) async {
    final journey = await container
        .read(khatmJourneyRepositoryProvider)
        .create(
          title: title,
          startDate: testToday.addDays(startsIn),
          targetDate: testToday.addDays(startsIn + 29),
        );
    // Directly, because the use case waits for a stream; see [firstOf].
    for (final (index, upTo) in readings.indexed) {
      await container
          .read(khatmReadingRecordRepositoryProvider)
          .add(
            journeyId: journey.id,
            position: positionAfter(testQuran, upTo),
            readingDate: journey.startDate.addDays(index),
          );
    }
    if (readings.lastOrNull == const AyahRef(114, 6)) {
      await container
          .read(khatmJourneyRepositoryProvider)
          .update(journey.copyWith(status: KhatmStatus.completed));
    }
  }

  Future<ProviderContainer> open(
    WidgetTester tester,
    String route, {
    Future<void> Function(ProviderContainer container)? prepare,
  }) async {
    final container = await pumpApp(tester, prepare: prepare);
    container.read(appRouterProvider)
      ..go(AppRoutes.quran)
      ..push<void>(route).ignore();
    await tester.pumpAndSettle();
    return container;
  }

  Future<List<KhatmJourney>> journeys(
    WidgetTester tester,
    ProviderContainer c,
  ) => firstOf(tester, c.read(khatmJourneyRepositoryProvider).watchAll());

  Future<List<KhatmReadingRecord>> readings(
    WidgetTester tester,
    ProviderContainer c,
  ) => firstOf(tester, c.read(khatmReadingRecordRepositoryProvider).watchAll());

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> chooseOption(WidgetTester tester, String label) async {
    await tester.tap(find.byTooltip('Options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  group('creating', () {
    testWidgets('shows the daily portion and starts the journey', (
      tester,
    ) async {
      final container = await open(tester, AppRoutes.newKhatm);
      expect(find.text('About 21 pages a day'), findsOneWidget);
      expect(find.text('For 30 days, to finish 604 pages'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Ramadan');
      await tester.tap(find.text('Start a journey').last);
      await tester.pumpAndSettle();
      await finishDatabaseWork(tester);
      final journey = (await journeys(tester, container)).single;
      expect(journey.title, 'Ramadan');
      expect(journey.startDate, testToday);
      expect(journey.targetDate, testToday.addDays(29));
      // Back on the Quran home, which shows it.
      expect(find.text('Ramadan'), findsOneWidget);
      expect(find.text('On track'), findsOneWidget);
    });

    testWidgets('refuses a target date before the start date', (tester) async {
      await open(tester, AppRoutes.newKhatm);
      // Moves the start from December past the target in January.
      await tester.tap(find.text('Start date'));
      await tester.pumpAndSettle();
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byIcon(Icons.chevron_right));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text('15'));
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(
        find.text('The target date must not be before the start date.'),
        findsOneWidget,
      );
      final button = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Start a journey').last,
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('explains that another journey is active', (tester) async {
      final container = await open(
        tester,
        AppRoutes.newKhatm,
        prepare: addJourney,
      );
      await tester.tap(find.text('Start a journey').last);
      await tester.pumpAndSettle();
      await finishDatabaseWork(tester);
      expect(
        find.textContaining('Only one journey can be active'),
        findsOneWidget,
      );
      expect(await journeys(tester, container), hasLength(1));
    });
  });

  group('dashboard', () {
    testWidgets('shows dates, progress and the plan', (tester) async {
      await open(
        tester,
        AppRoutes.khatm(1),
        prepare: (c) => addJourney(
          c,
          startsIn: -1,
          readings: const [AyahRef(2, 141), AyahRef(2, 202)],
        ),
      );
      expect(find.byType(KhatmDashboardScreen), findsOneWidget);
      // Page 31 of 604.
      expect(find.text('5%'), findsOneWidget);
      expect(find.text('31 pages · 209 ayahs'), findsOneWidget);
      expect(find.text('573 pages · 6,027 ayahs'), findsOneWidget);
      expect(find.text('29 days'), findsOneWidget);
      expect(find.text('On track'), findsOneWidget);
      expect(find.text('10 of 21 pages read today'), findsOneWidget);
      expect(find.text('Sun, Dec 27, 2026'), findsWidgets);
      await tester.scrollUntilVisible(
        find.text('Al-Baqara 142 – 202'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
    });

    testWidgets('continues in the reader after the last reading', (
      tester,
    ) async {
      await open(
        tester,
        AppRoutes.khatm(1),
        prepare: (c) => addJourney(c, readings: const [AyahRef(2, 141)]),
      );
      await tapVisible(tester, find.text('Continue reading'));
      expect(find.byType(QuranReaderScreen), findsOneWidget);
      expect(find.text('Al-Baqara 142'), findsOneWidget);
    });

    testWidgets('pauses and resumes without losing progress', (tester) async {
      final container = await open(
        tester,
        AppRoutes.khatm(1),
        prepare: (c) => addJourney(c, readings: const [AyahRef(2, 141)]),
      );
      await chooseOption(tester, 'Pause journey');
      expect(find.text('Paused'), findsOneWidget);
      expect(find.text('Record reading'), findsNothing);

      await tapVisible(tester, find.text('Resume journey'));
      await finishDatabaseWork(tester);
      final journey = (await journeys(tester, container)).single;
      expect(journey.status, KhatmStatus.active);
      expect(journey.position.completedAyah, 141);
      expect(await readings(tester, container), hasLength(1));
    });

    testWidgets('completes only after a confirmation', (tester) async {
      final container = await open(
        tester,
        AppRoutes.khatm(1),
        prepare: (c) => addJourney(c, readings: const [AyahRef(2, 141)]),
      );
      await chooseOption(tester, 'Complete journey');
      expect(find.textContaining('remaining 583 pages'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(
        (await journeys(tester, container)).single.status,
        KhatmStatus.active,
      );

      await chooseOption(tester, 'Complete journey');
      await tester.tap(find.widgetWithText(FilledButton, 'Complete journey'));
      await tester.pumpAndSettle();
      await finishDatabaseWork(tester);
      expect(
        (await journeys(tester, container)).single.status,
        KhatmStatus.completed,
      );
      expect(find.text('100%'), findsOneWidget);
      expect(find.byTooltip('Options'), findsNothing);
      expect(await readings(tester, container), hasLength(2));
    });

    testWidgets('undoes the last reading after a confirmation', (tester) async {
      final container = await open(
        tester,
        AppRoutes.khatm(1),
        prepare: (c) => addJourney(c, readings: const [AyahRef(2, 141)]),
      );
      await chooseOption(tester, 'Undo last reading');
      expect(
        find.textContaining('from Al-Faatiha 1 to Al-Baqara 141'),
        findsOneWidget,
      );
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(await readings(tester, container), isEmpty);
      expect(find.text('0%'), findsOneWidget);
    });

    testWidgets('waits for a later start date', (tester) async {
      await open(
        tester,
        AppRoutes.khatm(1),
        prepare: (c) => addJourney(c, startsIn: 2),
      );
      expect(find.text('Starts Wed, Dec 30, 2026'), findsNWidgets(2));
      expect(find.text('Record reading'), findsNothing);
    });

    testWidgets('handles an unknown journey', (tester) async {
      await open(tester, AppRoutes.khatm(99));
      expect(find.text('This page could not be found.'), findsOneWidget);
    });
  });

  group('recording', () {
    testWidgets('records from the reader after a confirmation', (tester) async {
      final container = await open(
        tester,
        AppRoutes.reader(const AyahRef(2, 5)),
        prepare: addJourney,
      );
      await tester.tap(find.byTooltip('Record reading up to here'));
      await tester.pumpAndSettle();
      expect(find.byType(RecordReadingScreen), findsOneWidget);
      expect(find.text('From Al-Faatiha 1'), findsOneWidget);
      expect(find.text('To Al-Baqara 5'), findsOneWidget);
      expect(find.text('2 pages · 12 ayahs'), findsOneWidget);
      expect(await readings(tester, container), isEmpty);

      await tester.tap(find.text('I have read this'));
      await tester.pumpAndSettle();
      await finishDatabaseWork(tester);
      expect(await readings(tester, container), hasLength(1));
      expect(find.text('Reading recorded.'), findsOneWidget);
      expect(find.byType(QuranReaderScreen), findsOneWidget);
      // This ayah is recorded now.
      expect(find.byTooltip('Record reading up to here'), findsNothing);
    });

    testWidgets('refuses what was read before', (tester) async {
      await open(
        tester,
        AppRoutes.recordReading(1, const AyahRef(1, 5)),
        prepare: (c) => addJourney(c, readings: const [AyahRef(2, 141)]),
      );
      expect(
        find.text('You have already recorded up to Al-Baqara 141.'),
        findsOneWidget,
      );
      final button = tester.widget<FilledButton>(
        find.ancestor(
          of: find.text('I have read this'),
          matching: find.byWidgetPredicate((w) => w is FilledButton),
        ),
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('suggests the end of the daily portion', (tester) async {
      await open(tester, AppRoutes.recordReading(1), prepare: addJourney);
      expect(find.text('To Al-Baqara 141'), findsOneWidget);
    });
  });

  testWidgets('history lists readings by day with their journey', (
    tester,
  ) async {
    await open(
      tester,
      AppRoutes.readingHistory,
      prepare: (c) => addJourney(
        c,
        startsIn: -1,
        readings: const [AyahRef(2, 5), AyahRef(2, 16)],
      ),
    );
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Yesterday'), findsOneWidget);
    expect(find.text('Al-Faatiha 1 – Al-Baqara 5'), findsOneWidget);
    expect(find.text('Al-Baqara 6 – 16'), findsOneWidget);
    expect(find.textContaining('Ramadan'), findsNWidgets(2));
  });

  testWidgets('history explains that it is empty', (tester) async {
    await open(tester, AppRoutes.readingHistory);
    expect(find.text('No reading recorded yet.'), findsOneWidget);
  });

  testWidgets('completed journeys stay in the list beside a new one', (
    tester,
  ) async {
    await open(
      tester,
      AppRoutes.khatmJourneys,
      prepare: (c) async {
        await addJourney(c, title: 'First', readings: const [AyahRef(114, 6)]);
        await addJourney(c, title: 'Second');
      },
    );
    expect(find.text('Current'), findsOneWidget);
    expect(find.text('Second'), findsOneWidget);
    expect(find.text('First'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    await tester.tap(find.text('First'));
    await tester.pumpAndSettle();
    expect(find.byType(KhatmDashboardScreen), findsOneWidget);
    expect(find.text('Last reading'), findsOneWidget);
  });

  for (final (name, size, language, scale) in [
    ('a small phone with large text', const Size(320, 640), 'en', 2.0),
    ('landscape', const Size(860, 400), 'en', 1.0),
    ('a phone in Arabic', const Size(400, 860), 'ar', 1.3),
  ]) {
    testWidgets('every page fits $name', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final container = await open(
        tester,
        AppRoutes.khatmJourneys,
        prepare: (c) async {
          await c.read(appSettingsRepositoryProvider).setLanguage(language);
          await addJourney(
            c,
            startsIn: -1,
            readings: const [AyahRef(2, 141), AyahRef(3, 10)],
          );
        },
      );
      for (final route in [
        AppRoutes.khatm(1),
        AppRoutes.editKhatm(1),
        AppRoutes.recordReading(1),
        AppRoutes.readingHistory,
      ]) {
        container.read(appRouterProvider).push<void>(route).ignore();
        await tester.pumpAndSettle();
        // Overflows are reported as exceptions.
        expect(tester.takeException(), isNull, reason: route);
      }
    });
  }
}
