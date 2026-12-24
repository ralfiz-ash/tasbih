import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/app/app.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/localization/locale_controller.dart';
import 'package:tasbih/core/theme/app_colors.dart';
import 'package:tasbih/core/theme/theme_mode_controller.dart';
import 'package:tasbih/features/analytics/presentation/analytics_screen.dart';
import 'package:tasbih/features/dhikr/presentation/dhikr_screen.dart';
import 'package:tasbih/features/quran/presentation/quran_screen.dart';
import 'package:tasbih/features/settings/presentation/settings_screen.dart';

void main() {
  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const TasbihApp()),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Finder tab(String label) => find.descendant(
    of: find.byType(NavigationBar),
    matching: find.text(label),
  );

  testWidgets('starts on Dhikr and opens every tab', (tester) async {
    await pumpApp(tester);
    expect(find.byType(DhikrScreen), findsOneWidget);

    for (final (label, screen) in [
      ('Quran', QuranScreen),
      ('Analytics', AnalyticsScreen),
      ('Settings', SettingsScreen),
      ('Dhikr', DhikrScreen),
    ]) {
      await tester.tap(tab(label));
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsOneWidget, reason: label);
    }
  });

  testWidgets('shows a prominent page title', (tester) async {
    await pumpApp(tester);
    final title = tester.renderObject<RenderParagraph>(
      find.descendant(of: find.byType(AppBar), matching: find.text('Dhikr')),
    );
    expect(title.text.style?.fontSize, 24);
  });

  testWidgets('switches to Arabic with a right-to-left layout', (tester) async {
    final container = await pumpApp(tester);
    final dhikrXInEnglish = tester.getCenter(tab('Dhikr')).dx;

    container
        .read(localeControllerProvider.notifier)
        .setLocale(const Locale('ar'));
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
    final notifier = container.read(themeModeControllerProvider.notifier);

    for (final (mode, brightness, colors) in [
      (ThemeMode.dark, Brightness.dark, AppColors.dark),
      (ThemeMode.light, Brightness.light, AppColors.light),
    ]) {
      notifier.setThemeMode(mode);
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
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
