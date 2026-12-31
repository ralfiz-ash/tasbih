import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/features/app_update/data/app_store_update_repository.dart';
import 'package:tasbih/features/app_update/domain/app_version.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_app_update.dart';
import '../../helpers/test_database.dart';

const _title = 'A new version is available';

Future<void> _reopen(WidgetTester tester) async {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  await finishDatabaseWork(tester);
}

void main() {
  test('versions are compared as numbers', () {
    expect(compareVersions('1.10.0', '1.9.0'), 1);
    expect(compareVersions('1.0', '1.0.0'), 0);
    expect(compareVersions('1.0.0', '1.0.1'), -1);
    expect(compareVersions('Version 18.2 (Build 22C150)', '15.0'), 1);
    expect(() => compareVersions('new', '1.0.0'), throwsFormatException);
  });

  group('App Store answer', () {
    String? updateIn(Object answer, {String system = 'Version 18.2'}) =>
        parseAppStoreLookup(
          jsonEncode(answer),
          installedVersion: '1.0.0',
          systemVersion: system,
        )?.id;
    Object app(String version) => {
      'resultCount': 1,
      'results': [
        {
          'version': version,
          'trackViewUrl': 'https://apps.apple.com/app/id1',
          'minimumOsVersion': '15.0',
        },
      ],
    };

    test('offers only a newer version', () {
      expect(updateIn(app('1.0.1')), '1.0.1');
      expect(updateIn(app('1.0.0')), isNull);
      expect(updateIn(app('0.9.0')), isNull);
    });

    test('offers nothing the device cannot install', () {
      expect(updateIn(app('2.0.0'), system: 'Version 14.8'), isNull);
    });

    test('is empty before the app is published', () {
      expect(updateIn({'resultCount': 0, 'results': <Object>[]}), isNull);
    });

    test('that is unknown is an error', () {
      expect(() => updateIn({'message': 'busy'}), throwsFormatException);
    });
  });

  testWidgets('a new version is offered once and can be started', (
    tester,
  ) async {
    final clock = TestClock(DateTime(2026, 12, 28, 9));
    final updates = TestAppUpdateRepository(update: testUpdate());
    await pumpApp(tester, updates: updates, clock: clock);
    await finishDatabaseWork(tester);
    expect(find.text(_title), findsOneWidget);
    await tester.tap(find.text('Later'));
    await finishDatabaseWork(tester);
    expect(updates.started, isEmpty);

    // The same version is not offered again, a newer one is.
    clock.now = DateTime(2026, 12, 30, 9);
    await _reopen(tester);
    expect(updates.checks, 2);
    expect(find.text(_title), findsNothing);

    updates.update = testUpdate('1.2.0');
    clock.now = DateTime(2027, 1, 2, 9);
    await _reopen(tester);
    await tester.tap(find.text('Update now'));
    await finishDatabaseWork(tester);
    expect(updates.started, ['1.2.0']);
  });

  testWidgets('opening the app again on the same day does not ask the store', (
    tester,
  ) async {
    final updates = TestAppUpdateRepository();
    await pumpApp(tester, updates: updates);
    await _reopen(tester);
    expect(updates.checks, 1);
  });

  testWidgets('counting is not interrupted', (tester) async {
    final clock = TestClock(DateTime(2026, 12, 28, 9));
    final updates = TestAppUpdateRepository();
    final container = await pumpApp(tester, updates: updates, clock: clock);
    final id = await addCounter(container);
    unawaited(container.read(appRouterProvider).push(AppRoutes.counter(id)));
    await tester.pumpAndSettle();

    updates.update = testUpdate();
    clock.now = DateTime(2026, 12, 30, 9);
    await _reopen(tester);
    expect(updates.checks, 2);
    expect(find.text(_title), findsNothing);
  });

  testWidgets('settings name the app and its version, and update it', (
    tester,
  ) async {
    final updates = TestAppUpdateRepository(
      error: const SocketException('offline'),
    );
    final container = await pumpApp(tester, updates: updates);
    expect(find.text(_title), findsNothing);
    unawaited(container.read(appRouterProvider).push(AppRoutes.settings));
    await tester.pumpAndSettle();
    final failed = find.text('Could not check. Tap to try again.');
    await tester.scrollUntilVisible(
      failed,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(failed);
    await tester.pumpAndSettle();
    expect(
      find.text('Tasbih : A misbaha to your Dhikr and Quran'),
      findsOneWidget,
    );
    expect(find.text('Version 1.0.0'), findsOneWidget);

    updates.error = null;
    await tester.tap(failed);
    await tester.pumpAndSettle();
    expect(find.text('You have the latest version'), findsOneWidget);

    updates
      ..update = testUpdate()
      ..canStart = false;
    await tester.tap(find.text('Check for updates'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_title));
    await tester.pumpAndSettle();
    expect(updates.started, ['1.1.0']);
    expect(find.text('Could not open the app store'), findsOneWidget);
  });
}
