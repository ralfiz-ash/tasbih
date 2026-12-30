import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/app/shell/floating_nav_bar.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/core/settings/app_settings.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/features/khatm/khatm_providers.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/presentation/reader/quran_page.dart';
import 'package:tasbih/features/quran/presentation/reader/quran_reader_screen.dart';
import 'package:tasbih/features/quran/quran_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_quran.dart';

void main() {
  Future<ProviderContainer> openQuran(
    WidgetTester tester, {
    Future<void> Function(ProviderContainer container)? prepare,
  }) async {
    final container = await pumpApp(tester, prepare: prepare);
    await tester.tap(
      find.descendant(
        of: find.byType(FloatingNavBar),
        matching: find.byIcon(Icons.menu_book_outlined),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Future<ProviderContainer> openReader(
    WidgetTester tester,
    AyahRef place, {
    Future<void> Function(ProviderContainer container)? prepare,
  }) async {
    final container = await openQuran(tester, prepare: prepare);
    container
        .read(appRouterProvider)
        .push<void>(AppRoutes.reader(place))
        .ignore();
    await tester.pumpAndSettle();
    return container;
  }

  Future<AyahRef?> lastRead(WidgetTester tester, ProviderContainer container) =>
      firstOf(
        tester,
        container.read(readingPositionRepositoryProvider).watch(),
      );

  Future<List<AyahRef>> bookmarks(
    WidgetTester tester,
    ProviderContainer container,
  ) => firstOf(
    tester,
    container.read(quranBookmarkRepositoryProvider).watchAll(),
  );

  /// All text drawn on the open page.
  String pageText(WidgetTester tester) => tester
      .widgetList<RichText>(
        find.descendant(
          of: find.byType(QuranPage),
          matching: find.byType(RichText),
        ),
      )
      .map((text) => text.text.toPlainText())
      .join('\n');

  /// Taps an ayah of the open page through its recognizer.
  Future<void> tapAyah(WidgetTester tester, String ayah) async {
    await tester.tapOnText(find.textRange.ofSubstring(ayah));
    await tester.pumpAndSettle();
  }

  group('home', () {
    testWidgets('offers to start before the first reading', (tester) async {
      await openQuran(tester);
      expect(find.text('Start reading'), findsOneWidget);
      expect(find.text('Start a journey'), findsOneWidget);
      expect(find.text('The Opening'), findsOneWidget);

      await tester.tap(find.text('Start reading'));
      await tester.pumpAndSettle();
      expect(find.byType(QuranReaderScreen), findsOneWidget);
      expect(find.text('Al-Faatiha 1'), findsOneWidget);
    });

    testWidgets('continues at the last place', (tester) async {
      await openQuran(
        tester,
        prepare: (c) => c
            .read(readingPositionRepositoryProvider)
            .save(const AyahRef(2, 255)),
      );
      expect(find.text('Al-Baqara 255'), findsOneWidget);
      expect(find.text('Page 42 / 604 · Juz 3'), findsOneWidget);

      await tester.tap(find.text('Continue reading'));
      await tester.pumpAndSettle();
      expect(find.text('Page 42 · Juz 3'), findsOneWidget);
      expect(find.text('Al-Baqara 255'), findsOneWidget);
    });

    testWidgets('lists, searches and opens surahs', (tester) async {
      await openQuran(tester);
      await tester.enterText(find.byType(TextField), 'yasin');
      await tester.pumpAndSettle();
      expect(find.text('36'), findsOneWidget);
      expect(find.text('The Cow'), findsNothing);

      await tester.enterText(find.byType(TextField), 'xyz');
      await tester.pumpAndSettle();
      expect(find.text('No surah matches your search.'), findsOneWidget);
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Al-Baqara'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Al-Baqara'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Baqara 1'), findsOneWidget);
    });

    testWidgets('scrolls to the last surah', (tester) async {
      await openQuran(tester);
      await tester.scrollUntilVisible(
        find.text('An-Naas'),
        1500,
        scrollable: find.byType(Scrollable).first,
        maxScrolls: 100,
      );
      expect(find.text('Mankind'), findsOneWidget);
    });

    testWidgets('opens a juz', (tester) async {
      await openQuran(tester);
      await tester.tap(find.text('Juz'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Juz 2'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Juz 2'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Baqara 142'), findsOneWidget);
    });

    testWidgets('opens and removes a bookmark', (tester) async {
      final container = await openQuran(
        tester,
        prepare: (c) => c
            .read(quranBookmarkRepositoryProvider)
            .setBookmarked(const AyahRef(18, 10), bookmarked: true),
      );
      await tester.tap(find.text('Bookmarks'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Al-Kahf 10'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Kahf 10'), findsOneWidget);
      expect(find.byType(QuranReaderScreen), findsOneWidget);

      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Remove bookmark'));
      await tester.pumpAndSettle();
      expect(find.textContaining('No bookmarks yet'), findsOneWidget);
      expect(await bookmarks(tester, container), isEmpty);
    });

    testWidgets('names the source and its licence', (tester) async {
      await openQuran(tester);
      await tester.tap(find.byTooltip('About the Quran text'));
      await tester.pumpAndSettle();
      expect(find.text('Tanzil Quran Text (Uthmani), 1.1'), findsOneWidget);
      expect(find.text('Creative Commons Attribution 3.0'), findsOneWidget);
      expect(find.text('Open tanzil.net'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('CHANGING IT IS NOT ALLOWED'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
    });

    testWidgets('offers a retry when the content cannot be loaded', (
      tester,
    ) async {
      var fail = true;
      await pumpApp(
        tester,
        overrides: [
          quranContentProvider.overrideWith(
            (ref) => fail ? throw const FormatException() : testQuran,
          ),
        ],
      );
      await tester.tap(find.text('Quran'));
      await tester.pumpAndSettle();
      fail = false;
      await tester.tap(find.text('Try again').first);
      await tester.pumpAndSettle();
      expect(find.text('Start reading'), findsOneWidget);
    });
  });

  group('reader', () {
    testWidgets('shows the text unchanged with openings and numbers', (
      tester,
    ) async {
      await openReader(tester, const AyahRef(112, 1));
      final text = pageText(tester);
      final first = testQuran.firstOfPage(604);
      for (var i = first; i < testQuran.ayahCount; i++) {
        expect(text, contains(testQuran.textAt(i)));
      }
      for (final number in [112, 113, 114]) {
        expect(text, contains(testQuran.surah(number).arabicName));
        expect(text, contains(testQuran.surah(number).bismillah!));
      }
      expect(text, contains('\u06DD٦'));
    });

    testWidgets('turns pages from right to left and saves the place', (
      tester,
    ) async {
      final container = await openReader(tester, const AyahRef(1, 1));
      await tester.fling(find.byType(PageView), const Offset(300, 0), 1200);
      await tester.pumpAndSettle();
      expect(find.text('Page 2 · Juz 1'), findsOneWidget);
      expect(find.text('Al-Baqara 1'), findsOneWidget);
      expect(await lastRead(tester, container), const AyahRef(2, 1));
    });

    testWidgets('moves between ayahs across pages', (tester) async {
      final container = await openReader(tester, const AyahRef(1, 6));
      await tester.tap(find.byTooltip('Next ayah'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Faatiha 7'), findsOneWidget);
      await tester.tap(find.byTooltip('Next ayah'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Baqara 1'), findsOneWidget);
      expect(find.text('Page 2 · Juz 1'), findsOneWidget);
      await tester.tap(find.byTooltip('Previous ayah'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Faatiha 7'), findsOneWidget);
      expect(find.text('Page 1 · Juz 1'), findsOneWidget);
      expect(await lastRead(tester, container), const AyahRef(1, 7));
    });

    testWidgets('stops at both ends', (tester) async {
      await openReader(tester, const AyahRef(114, 6));
      IconButton button(IconData icon) =>
          tester.widget(find.widgetWithIcon(IconButton, icon));
      expect(button(Icons.keyboard_arrow_down).onPressed, isNull);
      expect(button(Icons.keyboard_arrow_up).onPressed, isNotNull);
    });

    testWidgets('goes to a chosen surah and ayah', (tester) async {
      await openReader(tester, const AyahRef(1, 1));
      await tester.tap(find.byTooltip('Go to ayah'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButtonFormField<int>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('2. Al-Baqara').last);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '287');
      await tester.pumpAndSettle();
      expect(find.text('Enter an ayah from 1 to 286.'), findsOneWidget);

      await tester.enterText(find.byType(TextField).last, '255');
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Open'));
      await tester.pumpAndSettle();
      expect(find.text('Al-Baqara 255'), findsOneWidget);
      expect(find.text('Page 42 · Juz 3'), findsOneWidget);
    });

    testWidgets('bookmarks a tapped ayah and removes it again', (tester) async {
      final container = await openReader(tester, const AyahRef(1, 1));
      await tapAyah(tester, testQuran.textAt(4));
      expect(find.text('Al-Faatiha 5'), findsOneWidget);

      await tester.tap(find.byTooltip('Bookmark this ayah'));
      await tester.pumpAndSettle();
      expect(await bookmarks(tester, container), [const AyahRef(1, 5)]);
      await tester.tap(find.byTooltip('Remove bookmark'));
      await tester.pumpAndSettle();
      expect(await bookmarks(tester, container), isEmpty);
    });

    testWidgets('scrolls to an ayah further down the page', (tester) async {
      tester.view
        ..physicalSize = const Size(700, 360)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      // The last ayah of page 3, far below the first lines in landscape.
      final last = testQuran.refAt(testQuran.endOfPage(3) - 1);
      await openReader(tester, last);
      final page = tester.getRect(find.byType(PageView));
      final scroll = tester.state<ScrollableState>(
        find.descendant(
          of: find.byType(QuranPage),
          matching: find.byType(Scrollable),
        ),
      );
      expect(page.height, greaterThan(100));
      expect(scroll.position.pixels, greaterThan(0));

      // Going back to the first ayah scrolls up again.
      final first = testQuran.firstOfPage(3);
      while (find
          .textContaining('Al-Baqara ${testQuran.refAt(first).ayah}')
          .evaluate()
          .isEmpty) {
        await tester.tap(find.byTooltip('Previous ayah'));
        await tester.pumpAndSettle();
      }
      expect(scroll.position.pixels, lessThan(40));
    });

    testWidgets('keeps the screen on only while reading', (tester) async {
      final calls = <Object?>[];
      const channel = MethodChannel('com.ashiq.tasbih/screen');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
        call,
      ) async {
        calls.add(call.arguments);
        return null;
      });
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          channel,
          null,
        ),
      );
      await openReader(tester, const AyahRef(1, 1));
      expect(calls, [true]);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(calls, [true, false]);
    });

    testWidgets('never records khatm progress by itself', (tester) async {
      final container = await openReader(
        tester,
        const AyahRef(1, 1),
        prepare: (c) => c
            .read(khatmJourneyRepositoryProvider)
            .create(
              title: 'Khatm',
              startDate: testToday,
              targetDate: testToday.addDays(29),
            ),
      );
      for (var i = 0; i < 5; i++) {
        await tester.fling(find.byType(PageView), const Offset(300, 0), 1200);
        await tester.pumpAndSettle();
      }
      expect(find.text('Page 6 · Juz 1'), findsOneWidget);
      expect(
        await firstOf(
          tester,
          container.read(khatmReadingRecordRepositoryProvider).watchAll(),
        ),
        isEmpty,
      );
    });

    testWidgets('opens at the beginning for an unknown place', (tester) async {
      await openReader(tester, const AyahRef(115, 1));
      expect(find.text('Al-Faatiha 1'), findsOneWidget);
    });
  });

  for (final (name, size, language, scale) in [
    ('a small phone with large text', const Size(320, 640), 'en', 2.0),
    ('landscape', const Size(860, 400), 'en', 1.0),
    ('a tablet in Arabic', const Size(1000, 1300), 'ar', 1.0),
  ]) {
    testWidgets('fits $name', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final container = await openQuran(
        tester,
        prepare: (c) async {
          final settings = c.read(appSettingsRepositoryProvider);
          await settings.setLanguage(language);
          await settings.setAppearance(AppAppearance.dark);
          await c
              .read(khatmJourneyRepositoryProvider)
              .create(
                title: 'Khatm',
                startDate: testToday,
                targetDate: testToday.addDays(29),
              );
        },
      );
      final router = container.read(appRouterProvider);
      for (final route in [
        AppRoutes.reader(const AyahRef(77, 20)),
        AppRoutes.quranSource,
      ]) {
        router.push<void>(route).ignore();
        await tester.pumpAndSettle();
      }
      // Overflows are reported as exceptions.
      expect(tester.takeException(), isNull);
    });
  }
}
