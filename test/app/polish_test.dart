import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/core/settings/app_settings.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/core/widgets/whole_words_text.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/presentation/counting/counting_screen.dart';
import 'package:tasbih/features/dhikr/presentation/form/dhikr_form_screen.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/domain/quran_text_size.dart';
import 'package:tasbih/features/quran/presentation/reader/quran_page.dart';
import 'package:tasbih/features/quran/quran_providers.dart';

import '../helpers/pump_app.dart';
import '../helpers/test_database.dart';

void main() {
  for (final appearance in [AppAppearance.light, AppAppearance.dark]) {
    testWidgets(
      'pages meet the accessibility guidelines (${appearance.name})',
      (tester) async {
        final semantics = tester.ensureSemantics();
        late int id;
        final container = await pumpApp(
          tester,
          prepare: (container) async {
            await container
                .read(appSettingsRepositoryProvider)
                .setAppearance(appearance);
            id = await addCounter(container, dailyLimit: 100, total: 63);
            await addCounter(container, name: 'Salawat', total: 1234567);
            await container
                .read(readingPositionRepositoryProvider)
                .save(const AyahRef(2, 255));
          },
        );
        final router = container.read(appRouterProvider);
        for (final page in [
          AppRoutes.dhikr,
          AppRoutes.quran,
          AppRoutes.analytics,
          AppRoutes.counter(id),
          AppRoutes.editCounter(id),
          AppRoutes.reader(const AyahRef(2, 255)),
          AppRoutes.history,
          AppRoutes.newKhatm,
          AppRoutes.privacyPolicy,
        ]) {
          router.go(page);
          await tester.pumpAndSettle();
          for (final guideline in [
            androidTapTargetGuideline,
            labeledTapTargetGuideline,
            textContrastGuideline,
          ]) {
            final result = await guideline.evaluate(tester);
            expect(result.passed, isTrue, reason: '$page: ${result.reason}');
          }
        }
        semantics.dispose();
      },
    );
  }

  group('whole words', () {
    Future<Text> pumpText(WidgetTester tester, String text) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: 200,
              child: WholeWordsText(text, style: const TextStyle(fontSize: 40)),
            ),
          ),
        ),
      );
      return tester.widget<Text>(find.text(text));
    }

    testWidgets('shrink only when a word is too wide', (tester) async {
      expect(
        (await pumpText(tester, 'one two three four')).textScaler!.scale(40),
        40,
      );
      expect(
        (await pumpText(tester, 'Astaghfirullah')).textScaler!.scale(40),
        lessThan(200 / 14),
      );
      expect(tester.getSize(find.byType(Text)).height, lessThan(30));
    });
  });

  group('editing', () {
    Future<int> openForm(WidgetTester tester) async {
      late int id;
      final container = await pumpApp(
        tester,
        prepare: (c) async => id = await addCounter(c),
      );
      final router = container.read(appRouterProvider)..go(AppRoutes.dhikr);
      await tester.pumpAndSettle();
      unawaited(router.push(AppRoutes.counter(id)));
      unawaited(router.push(AppRoutes.editCounter(id)));
      await tester.pumpAndSettle();
      return id;
    }

    testWidgets('leaves at once when nothing changed', (tester) async {
      await openForm(tester);
      await tester.enterText(find.byType(TextField).first, 'Changed');
      await tester.enterText(find.byType(TextField).first, 'Istighfar');
      await tester.pump();
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(DhikrFormScreen), findsNothing);
      expect(find.byType(CountingScreen), findsOneWidget);
    });

    testWidgets('asks before unsaved changes are lost', (tester) async {
      await openForm(tester);
      await tester.enterText(find.byType(TextField).first, 'Changed');
      await tester.pump();

      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Discard your changes?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Changed'), findsOneWidget);

      // The system's back button asks as well.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.byType(DhikrFormScreen), findsNothing);
      expect(find.text('Istighfar'), findsOneWidget);
    });

    testWidgets('saves without asking', (tester) async {
      await openForm(tester);
      await tester.enterText(find.byType(TextField).first, 'Changed');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await finishDatabaseWork(tester);
      expect(find.byType(DhikrFormScreen), findsNothing);
      expect(find.text('Changed'), findsOneWidget);
    });
  });

  testWidgets('a dhikr moves to the top of the list after counting', (
    tester,
  ) async {
    final clock = TestClock(DateTime(2026, 12, 28, 9));
    late int first;
    final container = await pumpApp(
      tester,
      clock: clock,
      prepare: (c) async {
        first = await addCounter(c, name: 'First');
        clock.advance(const Duration(minutes: 1));
        await addCounter(c, name: 'Second');
        clock.advance(const Duration(minutes: 1));
      },
    );
    double top(String name) => tester.getTopLeft(find.text(name)).dy;
    expect(top('Second'), lessThan(top('First')));

    await container
        .read(dhikrCounterRepositoryProvider)
        .recordCount(counterId: first, date: testToday);
    await tester.pumpAndSettle();
    expect(top('First'), lessThan(top('Second')));
  });

  testWidgets('the Quran text size is changed and remembered', (tester) async {
    final container = await pumpApp(tester);
    container.read(appRouterProvider).go(AppRoutes.reader(const AyahRef(1, 1)));
    await tester.pumpAndSettle();
    double size() => tester.widget<QuranPage>(find.byType(QuranPage)).fontSize;
    expect(size(), QuranTextSize.medium.fontSize);

    await tester.tap(find.byTooltip('Text size'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Larger text'));
    await tester.pumpAndSettle();
    expect(size(), QuranTextSize.large.fontSize);
    expect(
      await firstOf(
        tester,
        container.read(quranTextSizeRepositoryProvider).watch(),
      ),
      QuranTextSize.large,
    );

    expect(find.text('115%'), findsOneWidget);
    while (size() < QuranTextSize.maximum.fontSize) {
      await tester.tap(find.byTooltip('Larger text'));
      await tester.pumpAndSettle();
    }
    expect(find.text('231%'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the Quran text size is changed in the settings', (tester) async {
    final container = await pumpApp(tester);
    container.read(appRouterProvider).go(AppRoutes.settings);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Text size'));
    await tester.pumpAndSettle();
    final sample = find.byWidgetPredicate(
      (w) => w is Text && w.style?.fontFamily == 'AmiriQuran',
    );
    double size() => tester.widget<Text>(sample).style!.fontSize!;
    expect(size(), QuranTextSize.medium.fontSize);
    await tester.tap(find.byTooltip('Larger text'));
    await tester.pumpAndSettle();
    expect(size(), QuranTextSize.large.fontSize);
    // In the sheet and in the list behind it.
    expect(find.text('115%'), findsNWidgets(2));
  });

  testWidgets('Quran words stay whole at the largest size', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final container = await pumpApp(
      tester,
      prepare: (c) =>
          c.read(quranTextSizeRepositoryProvider).save(QuranTextSize.maximum),
    );
    container.read(appRouterProvider).go(AppRoutes.reader(const AyahRef(1, 1)));
    await tester.pumpAndSettle();
    final texts = tester.renderObjectList<RenderParagraph>(
      find.descendant(
        of: find.byType(QuranPage),
        matching: find.byType(RichText),
      ),
    );
    for (final text in texts) {
      expect(
        text.getMinIntrinsicWidth(double.infinity),
        lessThanOrEqualTo(text.size.width + 0.5),
      );
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('a removed bookmark can be brought back', (tester) async {
    final container = await pumpApp(
      tester,
      prepare: (c) => c
          .read(quranBookmarkRepositoryProvider)
          .setBookmarked(const AyahRef(18, 10), bookmarked: true),
    );
    container.read(appRouterProvider).go(AppRoutes.quran);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove bookmark'));
    await tester.pumpAndSettle();
    expect(find.text('Al-Kahf 10'), findsNothing);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Al-Kahf 10'), findsOneWidget);
  });
}
