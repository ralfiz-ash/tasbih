import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/settings/app_settings.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/core/settings/app_settings_repository.dart';
import 'package:tasbih/features/dhikr/presentation/home/dhikr_screen.dart';
import 'package:tasbih/features/introduction/presentation/introduction_screen.dart';
import 'package:tasbih/features/settings/presentation/settings_screen.dart';
import 'package:tasbih/features/settings/presentation/welcome_screen.dart';

import '../helpers/pump_app.dart';
import '../helpers/test_database.dart';

const _titles = [
  'Welcome to Tasbih',
  'Read Quran every day and feel the blessings of Allah',
  'Set goals, analyse your progress',
  'Always within reach',
];

void main() {
  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testWidgets('leads through every page to the name, once', (tester) async {
    final database = openTestDatabase();
    await pumpApp(tester, userName: null, database: database);
    for (final title in _titles) {
      expect(find.text(title).hitTestable(), findsOneWidget);
      if (title != _titles.last) await tap(tester, 'Next');
    }
    await tap(tester, 'Get started');
    expect(find.byType(WelcomeScreen), findsOneWidget);

    // Closed before a name was given: the introduction does not come again.
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, userName: null, database: database);
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });

  testWidgets('can be skipped, swiped and gone back', (tester) async {
    await pumpApp(tester, userName: null);
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text(_titles[1]).hitTestable(), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(_titles[0]).hitTestable(), findsOneWidget);

    await tap(tester, 'Skip');
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });

  testWidgets('quick taps do not run past the last page', (tester) async {
    await pumpApp(tester, userName: null);
    await tap(tester, 'Next');
    await tap(tester, 'Next');
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byType(FilledButton));
      await tester.pump(const Duration(milliseconds: 60));
    }
    await tester.pumpAndSettle();
    expect(find.text(_titles.last).hitTestable(), findsOneWidget);
  });

  testWidgets('stays open with a message when saving fails', (tester) async {
    await pumpApp(
      tester,
      userName: null,
      overrides: [
        appSettingsRepositoryProvider.overrideWithValue(_FailingSettings()),
      ],
    );
    await tap(tester, 'Skip');
    expect(find.byType(IntroductionScreen), findsOneWidget);
    expect(
      find.text('This could not be saved. Please try again.'),
      findsOneWidget,
    );
  });

  testWidgets('people with a name see it only from the settings', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.byType(DhikrScreen), findsOneWidget);
    await tap(tester, 'Settings');
    await tester.scrollUntilVisible(
      find.text('What Tasbih offers'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tap(tester, 'What Tasbih offers');
    expect(find.text(_titles[0]).hitTestable(), findsOneWidget);
    await tap(tester, 'Skip');
    expect(find.byType(SettingsScreen), findsOneWidget);
  });

  for (final (name, size, scale) in [
    ('small phone with large text', const Size(320, 568), 2.0),
    ('phone on its side', const Size(860, 400), 1.0),
    ('tablet', const Size(1024, 1366), 1.0),
  ]) {
    for (final language in ['en', 'ar']) {
      testWidgets('fits a $name in $language', (tester) async {
        final semantics = tester.ensureSemantics();
        tester.view
          ..physicalSize = size
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await pumpApp(
          tester,
          userName: null,
          prepare: (container) => container
              .read(appSettingsRepositoryProvider)
              .setLanguage(language),
        );
        for (var page = 0; page < _titles.length; page++) {
          expect(tester.takeException(), isNull);
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
          await tester.tap(find.byType(FilledButton));
          await tester.pumpAndSettle();
        }
        expect(find.byType(WelcomeScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
        semantics.dispose();
      });
    }
  }
}

class _FailingSettings implements AppSettingsRepository {
  @override
  Stream<AppSettings> watch() => Stream.value(const AppSettings());

  @override
  Future<void> setIntroductionSeen() async =>
      throw const StorageFailureException('Test');

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
