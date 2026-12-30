import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/domain/auto_count_setup.dart';
import 'package:tasbih/features/dhikr/domain/counting_style.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_counter.dart';
import 'package:tasbih/features/dhikr/presentation/counting/auto_counter.dart';
import 'package:tasbih/features/dhikr/presentation/counting/count_totals.dart';
import 'package:tasbih/features/dhikr/presentation/counting/styles/bead_input.dart';
import 'package:tasbih/features/dhikr/presentation/counting/styles/count_input.dart';
import 'package:tasbih/features/dhikr/presentation/counting/styles/ring_input.dart';
import 'package:tasbih/features/dhikr/presentation/counting/styles/slide_input.dart';
import 'package:tasbih/features/dhikr/presentation/counting/styles/surface_input.dart';
import 'package:tasbih/features/dhikr/presentation/counting/styles/swipe_input.dart';
import 'package:tasbih/features/dhikr/presentation/dhikr_view_providers.dart';
import 'package:tasbih/features/dhikr/presentation/home/counter_card.dart';
import 'package:tasbih/features/dhikr/presentation/progress_ring.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

void main() {
  Future<DhikrCounter> stored(ProviderContainer container, int id) async =>
      (await container.read(dhikrCounterRepositoryProvider).getById(id))!;

  Future<int> todayCount(ProviderContainer container, int id) async =>
      (await container
              .read(dhikrDailyRecordRepositoryProvider)
              .getForDate(id, testToday))
          ?.count ??
      0;

  Finder field(String label) => find.widgetWithText(TextField, label);

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    // Centred, so that the navigation bar does not cover it.
    await Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
    await finishDatabaseWork(tester);
  }

  /// Opens the counting screen of a new counter.
  Future<(ProviderContainer, int)> pumpCounting(
    WidgetTester tester, {
    int? dailyLimit,
    int? targetLimit,
    int total = 0,
    CountingStyle style = CountingStyle.ring,
    String name = 'Istighfar',
    String arabicText = 'أستغفر الله',
    TestClock? clock,
  }) async {
    late int id;
    final container = await pumpApp(
      tester,
      clock: clock,
      prepare: (container) async {
        id = await addCounter(
          container,
          name: name,
          arabicText: arabicText,
          dailyLimit: dailyLimit,
          targetLimit: targetLimit,
          total: total,
        );
        await container.read(countingStyleRepositoryProvider).save(style);
      },
    );
    unawaited(container.read(appRouterProvider).push(AppRoutes.counter(id)));
    await tester.pumpAndSettle();
    return (container, id);
  }

  group('home', () {
    testWidgets('shows a loading indicator, then an error with retry', (
      tester,
    ) async {
      final counters = StreamController<List<DhikrCounter>>.broadcast();
      addTearDown(counters.close);
      await pumpApp(
        tester,
        settle: false,
        overrides: [
          dhikrCountersProvider.overrideWith((ref) => counters.stream),
        ],
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      counters.addError(Exception('broken'));
      await tester.pump();
      await tester.pump();
      expect(find.text('Your data could not be loaded.'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('greets the user and offers presets when empty', (
      tester,
    ) async {
      await pumpApp(tester);
      expect(find.text('Hi Ashiq'), findsOneWidget);
      expect(find.text('Assalamu Alaikum'), findsOneWidget);
      expect(find.text('Start your first dhikr'), findsOneWidget);

      await tapVisible(tester, find.byTooltip('Add SubhanAllah'));
      expect(find.byType(CounterCard), findsOneWidget);
      expect(find.text('سُبْحَانَ اللَّهِ'), findsOneWidget);
    });

    testWidgets('shows counts, progress and the excess', (tester) async {
      await pumpApp(
        tester,
        prepare: (c) =>
            addCounter(c, total: 12, dailyLimit: 10, targetLimit: 100),
      );
      expect(find.text('12'), findsOneWidget);
      expect(find.text('10 / 10 +2 extra'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      expect(find.text('Overall 12 / 100'), findsOneWidget);
    });

    testWidgets('shows a progress ring only for a daily goal', (tester) async {
      await pumpApp(
        tester,
        prepare: (c) async {
          await addCounter(c, name: 'Daily', dailyLimit: 10, total: 4);
          await addCounter(c, name: 'Free', total: 7);
          await addCounter(c, name: 'Target', targetLimit: 100, total: 8);
        },
      );
      for (final (name, rings) in [('Daily', 1), ('Free', 0), ('Target', 0)]) {
        final card = find.ancestor(
          of: find.text(name),
          matching: find.byType(CounterCard),
        );
        expect(
          find.descendant(of: card, matching: find.byType(ProgressRing)),
          findsNWidgets(rings),
          reason: name,
        );
        expect(
          find.descendant(of: card, matching: find.text('Today')),
          findsOneWidget,
        );
      }
    });

    for (final (width, scale) in [
      (320.0, 1.0),
      (320.0, 2.0),
      (320.0, 3.0),
      (400.0, 1.0),
      (800.0, 1.0),
    ]) {
      testWidgets('shows large counts in full at $width, text x$scale', (
        tester,
      ) async {
        tester.view
          ..physicalSize = Size(width, 9000)
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        const counts = {
          999: '999',
          10675: '10,675',
          299098: '299,098',
          1250000: '1,250,000',
          99999999: '99,999,999',
        };
        await pumpApp(
          tester,
          prepare: (c) async {
            for (final count in counts.keys) {
              await addCounter(c, name: 'Free $count', total: count);
              await addCounter(
                c,
                name: 'Goals $count',
                total: count,
                dailyLimit: 1000000,
                targetLimit: 100000000,
              );
            }
          },
        );
        expect(tester.takeException(), isNull);

        for (final MapEntry(key: count, value: number) in counts.entries) {
          for (final name in ['Free $count', 'Goals $count']) {
            final card = find.ancestor(
              of: find.text(name),
              matching: find.byType(CounterCard),
            );
            final overall = find.descendant(
              of: card,
              matching: find.text(
                name.startsWith('Free')
                    ? 'Overall $number'
                    : 'Overall $number / 100,000,000',
              ),
            );
            expect(overall, findsOneWidget, reason: name);

            // Today's count, too, is in the card at a readable size.
            final today = find.descendant(
              of: card,
              matching: find.textContaining(
                count > 1000000 && name.startsWith('Goals')
                    ? '1,000,000 / 1,000,000 +'
                    : number,
              ),
            );
            expect(
              today,
              findsAtLeast(count > 1000000 && name.startsWith('Goals') ? 1 : 2),
              reason: name,
            );

            final menu = tester.getRect(
              find.descendant(of: card, matching: find.byTooltip('Options')),
            );
            for (final text
                in find
                    .descendant(of: card, matching: find.byType(RichText))
                    .evaluate()) {
              final paragraph = text.renderObject! as RenderParagraph;
              final rect = tester.getRect(find.byWidget(text.widget));
              if (paragraph.text.toPlainText().contains(RegExp('[0-9]'))) {
                expect(rect.overlaps(menu), isFalse, reason: name);
                expect(
                  tester.getRect(card).expandToInclude(rect),
                  tester.getRect(card),
                  reason: name,
                );
              }
            }

            // No number is split over two lines.
            final paragraph = tester.renderObject<RenderParagraph>(
              find.descendant(of: overall, matching: find.byType(RichText)),
            );
            for (final match in RegExp(
              '[0-9,]+',
            ).allMatches(paragraph.text.toPlainText())) {
              expect(
                paragraph.getBoxesForSelection(
                  TextSelection(
                    baseOffset: match.start,
                    extentOffset: match.end,
                  ),
                ),
                hasLength(1),
                reason: '$name: ${match[0]}',
              );
            }
          }
        }
      });
    }

    testWidgets('searches names and Arabic text', (tester) async {
      await pumpApp(
        tester,
        prepare: (c) async {
          await addCounter(c, name: 'Istighfar', arabicText: 'أَسْتَغْفِرُ');
          await addCounter(c, name: 'Salawat');
        },
      );
      await tester.enterText(find.byType(TextField), 'استغفر');
      await tester.pumpAndSettle();
      expect(find.byType(CounterCard), findsOneWidget);
      expect(find.text('Istighfar'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'nothing');
      await tester.pumpAndSettle();
      expect(find.text('No dhikr matches your search.'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.byType(CounterCard), findsNWidgets(2));
    });

    testWidgets('deletes only after confirmation', (tester) async {
      late int id;
      final container = await pumpApp(
        tester,
        prepare: (c) async => id = await addCounter(c, total: 3),
      );
      Future<void> askToDelete() async {
        await tester.tap(find.byTooltip('Options'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        expect(find.text('Delete Istighfar?'), findsOneWidget);
      }

      await askToDelete();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(await todayCount(container, id), 3);

      await askToDelete();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();
      expect(find.text('Istighfar was deleted.'), findsOneWidget);
      expect(find.byType(CounterCard), findsNothing);
      expect(await todayCount(container, id), 0);
    });

    testWidgets('starts an unnamed dhikr that can be named later', (
      tester,
    ) async {
      await pumpApp(tester);
      await tapVisible(tester, find.text('New Dhikr'));
      expect(find.byType(RingInput), findsOneWidget);
      expect(find.text('Unnamed dhikr'), findsOneWidget);

      // Leaving without counting lists nothing.
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(CounterCard), findsNothing);

      await tapVisible(tester, find.text('New Dhikr'));
      await tester.tap(find.byType(RingInput));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(CounterCard), findsOneWidget);
      expect(find.text('Unnamed dhikr'), findsOneWidget);

      await tester.tap(find.byType(CounterCard));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Options'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.text('Edit'));
      // A suggestion fills in the texts.
      await tapVisible(tester, find.text('Alhamdulillah'));
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Alhamdulillah'), findsOneWidget);
      expect(find.text('Unnamed dhikr'), findsNothing);
    });
  });

  group('form', () {
    testWidgets('validates the goals', (tester) async {
      final (container, id) = await pumpCounting(tester);
      unawaited(
        container.read(appRouterProvider).push(AppRoutes.editCounter(id)),
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.text('Daily goal'));
      await tapVisible(tester, find.text('Save'));
      expect(
        find.text('Enter a whole number from 1 to 999,999,999.'),
        findsOneWidget,
      );

      await tester.enterText(field('Repetitions'), '١٠٠');
      await tapVisible(tester, find.text('Save'));
      expect(find.text('0 / 100'), findsOneWidget);
      expect((await stored(container, id)).dailyLimit, 100);
    });

    testWidgets('edits a counter and keeps its count', (tester) async {
      final (container, id) = await pumpCounting(tester, total: 5);
      await tester.tap(find.byTooltip('Options'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.text('Edit'));
      expect(find.widgetWithText(TextField, 'Istighfar'), findsOneWidget);

      await tester.enterText(field('Name (optional)'), 'Morning');
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Morning'), findsOneWidget);
      final counter = await stored(container, id);
      expect((counter.name, counter.totalCount), ('Morning', 5));
    });
  });

  group('counting', () {
    testWidgets('counts once per tap and undoes', (tester) async {
      final (container, id) = await pumpCounting(tester);
      final undo = find.widgetWithText(TextButton, 'Undo');
      expect(tester.widget<TextButton>(undo).enabled, isFalse);

      // Without waiting for the database between the taps.
      for (var i = 0; i < 10; i++) {
        await tester.tap(find.byType(RingInput));
      }
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 10);
      expect(await todayCount(container, id), 10);

      await tapVisible(tester, undo);
      expect((await stored(container, id)).totalCount, 9);
      expect(await todayCount(container, id), 9);
      expect(find.text('9'), findsWidgets);
    });

    testWidgets('a long dhikr scrolls while the counts stay visible', (
      tester,
    ) async {
      final (container, id) = await pumpCounting(
        tester,
        name: List.filled(
          25,
          'Allahumma salli ala',
        ).join(' ').substring(0, 200),
        arabicText: List.filled(20, 'اللهم صل على محمد وعلى آل محمد').join(' '),
        dailyLimit: 10,
        total: 3,
      );
      final info = tester.getRect(find.byType(CountTotals));
      final input = tester.getRect(find.byType(CountInput));
      expect(info.bottom, lessThanOrEqualTo(input.top));
      final text = find.descendant(
        of: find.byType(RawScrollbar),
        matching: find.byType(Scrollable),
      );
      final position = tester.state<ScrollableState>(text).position;
      expect(position.maxScrollExtent, greaterThan(100));
      expect(
        tester.widget<RawScrollbar>(find.byType(RawScrollbar)).thumbVisibility,
        isTrue,
      );

      await tester.drag(text, const Offset(0, -150));
      await tester.pumpAndSettle();
      expect(position.pixels, greaterThan(50));
      expect(tester.getRect(find.byType(CountTotals)), info);
      // Scrolling does not count, and counting does not scroll.
      expect((await stored(container, id)).totalCount, 3);
      final scrolled = position.pixels;
      await tester.tap(find.byType(RingInput));
      await tester.pumpAndSettle();
      expect(find.text('4 / 10').hitTestable(), findsOneWidget);
      expect(position.pixels, scrolled);
    });

    testWidgets('a second finger does not count twice', (tester) async {
      final (container, id) = await pumpCounting(tester);
      final center = tester.getCenter(find.byType(RingInput));
      final first = await tester.startGesture(center, pointer: 1);
      final second = await tester.startGesture(
        center + const Offset(20, 0),
        pointer: 2,
      );
      await first.up();
      await second.up();
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 1);
    });

    testWidgets('announces a goal once and keeps counting', (tester) async {
      const message = 'Daily goal completed. Keep going if you wish.';
      final (container, id) = await pumpCounting(
        tester,
        dailyLimit: 3,
        total: 2,
      );
      expect(find.text('2 / 3'), findsOneWidget);
      expect(find.text(message), findsNothing);

      await tester.tap(find.byType(RingInput));
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
      expect(find.text(message), findsNothing);
      await tester.tap(find.byType(RingInput));
      await tester.pumpAndSettle();
      expect(find.text(message), findsNothing);
      expect(find.text('+1 extra'), findsOneWidget);
      expect((await stored(container, id)).totalCount, 4);
    });

    testWidgets('resets only after confirmation and keeps today', (
      tester,
    ) async {
      final (container, id) = await pumpCounting(tester, total: 8);
      final reset = find.widgetWithText(TextButton, 'Reset');

      await tapVisible(tester, reset);
      expect(find.text('Reset Istighfar?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 8);

      await tapVisible(tester, reset);
      await tester.tap(find.widgetWithText(FilledButton, 'Reset'));
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 0);
      expect(await todayCount(container, id), 8);
      expect(
        find.text('Overall count reset. Your history is kept.'),
        findsOneWidget,
      );
    });

    testWidgets('changes the counting style and remembers it', (tester) async {
      final (container, _) = await pumpCounting(tester);
      await tester.tap(find.byTooltip('Options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Slide'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      expect(find.byType(SlideInput), findsOneWidget);
      expect(
        await firstOf(
          tester,
          container.read(countingStyleRepositoryProvider).watch(),
        ),
        CountingStyle.slide,
      );
    });

    testWidgets('sliding to the end counts once', (tester) async {
      final (container, id) = await pumpCounting(
        tester,
        style: CountingStyle.slide,
      );
      final slider = find.byType(SlideInput);
      await tester.ensureVisible(slider);
      await tester.pumpAndSettle();
      final start = tester.getTopLeft(slider) + const Offset(40, 40);

      await tester.dragFrom(start, const Offset(120, 0));
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 0);

      // To the end, back and to the end again without lifting the finger.
      final gesture = await tester.startGesture(start);
      for (final dx in [300.0, -280.0, 280.0]) {
        await gesture.moveBy(Offset(dx, 0));
        await tester.pump();
      }
      await gesture.up();
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 1);
    });

    testWidgets('beads count once by tap and by pull up or down', (
      tester,
    ) async {
      final (container, id) = await pumpCounting(
        tester,
        style: CountingStyle.beads,
      );
      final beads = find.byType(BeadInput);
      await tester.ensureVisible(beads);
      await tester.pumpAndSettle();
      await tester.tap(beads);
      await tester.pumpAndSettle();
      for (final (index, dy) in [150.0, -150.0, -60.0].indexed) {
        await tester.drag(beads, Offset(0, dy));
        await tester.pumpAndSettle();
        expect((await stored(container, id)).totalCount, index + 2);
      }
    });

    testWidgets('offers to name only an unnamed dhikr', (tester) async {
      await pumpCounting(tester);
      expect(find.byTooltip('Add a name and details'), findsNothing);
    });

    testWidgets('names an unnamed dhikr from the icon', (tester) async {
      final (container, id) = await pumpCounting(tester, name: '', total: 1);
      expect(find.textContaining('AH'), findsNothing);
      await tester.tap(find.byTooltip('Add a name and details'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Name (optional)'), 'Evening');
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Evening'), findsOneWidget);
      expect(find.byTooltip('Add a name and details'), findsNothing);
      expect((await stored(container, id)).name, 'Evening');
    });

    testWidgets('counts automatically at the tapped pace', (tester) async {
      final awake = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.ashiq.tasbih/screen'),
        (call) async {
          awake.add(call.arguments);
          return null;
        },
      );
      final clock = TestClock(DateTime(2026, 12, 28, 9));
      final (container, id) = await pumpCounting(tester, clock: clock);
      await tester.tap(find.byTooltip('Auto counting'));
      await tester.pumpAndSettle();
      expect(find.text('Setup Auto Counter'), findsOneWidget);
      expect(find.text('Tap again').hitTestable(), findsNothing);

      final start = find.widgetWithText(FilledButton, 'Start');
      for (var tap = 0; tap < 3; tap++) {
        expect(find.text('$tap / 3'), findsOneWidget);
        expect(tester.widget<FilledButton>(start).enabled, isFalse);
        await tester.tap(find.text('Tap'));
        await tester.pump(const Duration(milliseconds: 200));
        clock.advance(Duration(milliseconds: tap == 0 ? 1000 : 2000));
      }
      // The average of one and two seconds.
      expect(find.text('Every 1.5 sec'), findsOneWidget);
      expect(find.text('Tap again').hitTestable(), findsOneWidget);
      await tester.pumpAndSettle();
      await tester.tap(start);
      await tester.pump();
      expect(find.text('Auto counting every 1.5 sec'), findsOneWidget);
      expect(awake, [true]);

      await tester.pump(const Duration(milliseconds: 1400));
      expect((await stored(container, id)).totalCount, 0);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 2);

      await tester.tap(find.byTooltip('Stop auto counting'));
      await tester.pump(const Duration(seconds: 10));
      expect((await stored(container, id)).totalCount, 2);
      expect(awake, [true, false]);
    });

    testWidgets('counts automatically by timer until the app is hidden', (
      tester,
    ) async {
      final (container, id) = await pumpCounting(tester);
      Future<void> openTimer() async {
        await tester.tap(find.byTooltip('Auto counting'));
        await tester.pumpAndSettle();
      }

      await openTimer();
      await tester.tap(find.text('Timer'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Stop auto counting'), findsNothing);

      await openTimer();
      await tester.tap(find.text('Timer'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ChoiceChip, '5'));
      await tester.pump();
      await tester.tap(find.byTooltip('One second more'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Start'));
      await tester.pumpAndSettle();
      expect(find.text('Auto counting every 6 sec'), findsOneWidget);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 1);

      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pump(const Duration(seconds: 20));
      expect((await stored(container, id)).totalCount, 1);

      // The pace is offered again.
      await openTimer();
      expect(find.text('6'), findsOneWidget);
    });

    testWidgets('leaving the screen ends automatic counting', (tester) async {
      final (container, id) = await pumpCounting(tester);
      container
          .read(autoCounterProvider(id).notifier)
          .start(
            const AutoCountSetup(
              method: AutoCountMethod.timer,
              delay: Duration(seconds: 1),
            ),
          );
      await tester.pump();
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      final count = (await stored(container, id)).totalCount;
      await tester.pump(const Duration(seconds: 5));
      expect((await stored(container, id)).totalCount, count);
    });

    testWidgets('the large area counts anywhere', (tester) async {
      final (container, id) = await pumpCounting(
        tester,
        style: CountingStyle.surface,
      );
      final area = find.byType(SurfaceInput);
      await tester.ensureVisible(area);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(area) + const Offset(30, 30));
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 1);
    });

    for (final style in CountingStyle.values) {
      testWidgets('${style.name} fits a small phone with large text', (
        tester,
      ) async {
        tester.view
          ..physicalSize = const Size(320, 568)
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await pumpCounting(
          tester,
          style: style,
          dailyLimit: 100,
          targetLimit: 1000,
          total: 12,
        );
        final input = tester.getRect(find.byType(CountInput));
        expect(input.height, greaterThan(150));
        expect(input.bottom, lessThan(568));
      });
    }

    testWidgets('can be operated with a screen reader', (tester) async {
      final semantics = tester.ensureSemantics();
      final (container, id) = await pumpCounting(
        tester,
        style: CountingStyle.slide,
      );
      final node = tester.getSemantics(find.bySemanticsLabel('Count'));
      node.owner!.performAction(node.id, SemanticsAction.tap);
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 1);
      expect(node.getSemanticsData().value, 'Overall 1');
      semantics.dispose();
    });

    testWidgets('swiping in any direction or tapping counts once', (
      tester,
    ) async {
      final (container, id) = await pumpCounting(
        tester,
        style: CountingStyle.swipe,
      );
      final area = find.byType(SwipeInput);
      final moves = [
        const Offset(120, 0),
        const Offset(-120, 0),
        const Offset(0, 90),
        const Offset(0, -90),
        const Offset(25, 0),
      ];
      for (final (index, move) in moves.indexed) {
        await tester.drag(area, move);
        await tester.pumpAndSettle();
        expect((await stored(container, id)).totalCount, index + 1);
      }
      await tester.tap(area);
      await tester.pumpAndSettle();
      expect((await stored(container, id)).totalCount, 6);
    });

    testWidgets('deleting returns to the list', (tester) async {
      final (container, id) = await pumpCounting(tester);
      await tester.tap(find.byType(RingInput));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Options'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.text('Delete'));
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(find.text('Start your first dhikr'), findsOneWidget);
      expect(
        await container.read(dhikrCounterRepositoryProvider).getById(id),
        isNull,
      );
    });

    testWidgets('handles an unknown counter', (tester) async {
      final container = await pumpApp(tester);
      for (final path in ['/dhikr/999', '/dhikr/abc']) {
        container.read(appRouterProvider).go(path);
        await tester.pumpAndSettle();
        expect(find.text('This page could not be found.'), findsOneWidget);
      }
    });
  });
}
