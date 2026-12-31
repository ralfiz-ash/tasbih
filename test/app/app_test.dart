import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/app/shell/floating_nav_bar.dart';
import 'package:tasbih/core/settings/app_settings.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/core/theme/app_colors.dart';
import 'package:tasbih/core/widgets/hijri_date_text.dart';
import 'package:tasbih/features/analytics/presentation/analytics_screen.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/dhikr/presentation/home/dhikr_screen.dart';
import 'package:tasbih/features/quran/presentation/home/quran_screen.dart';
import 'package:tasbih/features/settings/presentation/welcome_screen.dart';

import '../helpers/pump_app.dart';
import '../helpers/test_database.dart';

void main() {
  Finder tab(String label) => find.descendant(
    of: find.byType(FloatingNavBar),
    matching: find.text(label),
  );

  testWidgets('starts on Dhikr and opens every tab', (tester) async {
    await pumpApp(tester);
    expect(find.byType(DhikrScreen), findsOneWidget);

    for (final (label, screen) in [
      ('Quran', QuranScreen),
      ('Analytics', AnalyticsScreen),
      ('Dhikr', DhikrScreen),
    ]) {
      await tester.tap(tab(label));
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsOneWidget, reason: label);
    }
  });

  testWidgets('asks for a name on the first start only', (tester) async {
    final database = openTestDatabase();
    await pumpApp(
      tester,
      userName: null,
      introductionSeen: true,
      database: database,
    );
    expect(find.byType(WelcomeScreen), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a name of up to 40 characters.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Maryam');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(DhikrScreen), findsOneWidget);
    expect(find.text('Hi Maryam'), findsOneWidget);

    // A new start with the same data.
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, userName: null, database: database);
    expect(find.text('Hi Maryam'), findsOneWidget);
  });

  testWidgets('changes the name in the settings', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Change name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Yusuf');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Hi Yusuf'), findsOneWidget);
  });

  testWidgets(
    'flips the date on the home screen and adjusts it in the settings',
    (tester) async {
      await pumpApp(tester);
      // The home screen starts with the Hijri date.
      expect(find.text('19 Rajab 1448 AH'), findsOneWidget);
      await tester.tap(find.text('19 Rajab 1448 AH'));
      await tester.pumpAndSettle();
      expect(find.text('28 Dec 2026'), findsOneWidget);
      expect(find.byType(HijriDateText), findsNothing);
      await tester.tap(find.text('28 Dec 2026'));
      await tester.pumpAndSettle();
      expect(find.text('19 Rajab 1448 AH'), findsOneWidget);
      String date() => tester
          .widget<Text>(
            find.descendant(
              of: find.byType(HijriDateText).last,
              matching: find.byType(Text),
            ),
          )
          .data!;
      final before = date();
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byTooltip('One day later'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('One day later'));
      await tester.pumpAndSettle();
      expect(find.text('+1'), findsOneWidget);
      expect(date(), isNot(before));
    },
  );

  testWidgets('analytics redraws for each range and flips to the count', (
    tester,
  ) async {
    await pumpApp(
      tester,
      prepare: (c) async {
        final id = await addCounter(c, dailyLimit: 100, total: 30);
        await c
            .read(dhikrCounterRepositoryProvider)
            .recordCount(
              counterId: id,
              date: testToday.addDays(-2),
              amount: 180,
            );
      },
    );
    await tester.tap(tab('Analytics'));
    await tester.pumpAndSettle();
    expect(find.text('30%'), findsOneWidget);

    await tester.tap(find.text('30%'));
    await tester.pumpAndSettle();
    expect(find.text('30%'), findsNothing);
    expect(find.text('30 / 100'), findsOneWidget);

    // The gauge shows the count of the other range too.
    await tester.tap(find.text('7 days'));
    await tester.pump();
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
    expect(find.text('210 / 700'), findsOneWidget);

    await tester.tap(find.text('210 / 700'));
    await tester.tap(find.text('30 days'));
    await tester.pumpAndSettle();
    expect(find.text('7%'), findsOneWidget);
  });

  testWidgets('analytics uses the default daily goal from the settings', (
    tester,
  ) async {
    await pumpApp(tester, prepare: (c) => addCounter(c, total: 50));
    await tester.tap(tab('Analytics'));
    await tester.pumpAndSettle();
    expect(find.text('10%'), findsOneWidget);
    expect(find.textContaining('your default of 500 a day'), findsOneWidget);

    await tester.tap(tab('Dhikr'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Default daily goal'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '0');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Enter a whole number'), findsOneWidget);
    // Arabic digits work as well.
    await tester.enterText(find.byType(TextField).last, '٢٠٠');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('200'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(tab('Analytics'));
    await tester.pumpAndSettle();
    expect(find.text('25%'), findsOneWidget);
  });

  testWidgets('switches to Arabic with a right-to-left layout', (tester) async {
    final container = await pumpApp(tester);
    final dhikrXInEnglish = tester.getCenter(tab('Dhikr')).dx;

    await container.read(appSettingsRepositoryProvider).setLanguage('ar');
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(DhikrScreen));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(tester.getCenter(tab('الذكر')).dx, greaterThan(dhikrXInEnglish));
    // Guards against using flutter_localizations' Material delegates, which
    // would leave Material widgets without Arabic text.
    expect(MaterialLocalizations.of(context).cancelButtonLabel, 'الإلغاء');
  });

  testWidgets('applies the selected theme mode', (tester) async {
    final container = await pumpApp(tester);
    final repository = container.read(appSettingsRepositoryProvider);

    for (final (appearance, brightness, colors) in [
      (AppAppearance.dark, Brightness.dark, AppColors.dark),
      (AppAppearance.light, Brightness.light, AppColors.light),
    ]) {
      await repository.setAppearance(appearance);
      await tester.pumpAndSettle();
      final theme = Theme.of(tester.element(find.byType(DhikrScreen)));
      expect(theme.brightness, brightness);
      expect(theme.extension<AppColors>(), colors);
    }
  });

  testWidgets('follows the device theme by default', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await pumpApp(tester);

    final theme = Theme.of(tester.element(find.byType(DhikrScreen)));
    expect(theme.brightness, Brightness.dark);
  });

  testWidgets('recovers from an unknown route', (tester) async {
    final container = await pumpApp(tester);
    container.read(appRouterProvider).go('/missing');
    await tester.pumpAndSettle();
    expect(find.text('This page could not be found.'), findsOneWidget);

    await tester.tap(find.text('Back to Dhikr'));
    await tester.pumpAndSettle();
    expect(find.byType(DhikrScreen), findsOneWidget);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    // An overflow is reported as an exception and fails the test.
    await pumpApp(tester);
    expect(find.byType(FloatingNavBar), findsOneWidget);
  });
}
