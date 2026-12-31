import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/app/app.dart';
import 'package:tasbih/core/database/app_database.dart';
import 'package:tasbih/core/settings/app_settings_provider.dart';
import 'package:tasbih/core/time/clock.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/app_update/app_update_providers.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/quran/quran_providers.dart';

import 'test_app_update.dart';
import 'test_database.dart';
import 'test_quran.dart';

final testToday = LocalDate(2026, 12, 28);

/// The app's providers on an in-memory database, at 28 December 2026, 9:00.
ProviderContainer createContainer({
  AppDatabase? database,
  TestClock? clock,
  TestAppUpdateRepository? updates,
  List<Override> overrides = const [],
}) {
  final container = ProviderContainer(
    retry: neverRetry,
    overrides: [
      appDatabaseProvider.overrideWithValue(database ?? openTestDatabase()),
      clockProvider.overrideWithValue(
        (clock ?? TestClock(DateTime(2026, 12, 28, 9))).call,
      ),
      quranContentRepositoryProvider.overrideWithValue(
        const TestQuranRepository(),
      ),
      appUpdateRepositoryProvider.overrideWithValue(
        updates ?? TestAppUpdateRepository(),
      ),
      appVersionProvider.overrideWith((ref) => '1.0.0'),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  return container;
}

/// Starts the whole app on an in-memory database.
///
/// Pass null as [userName] for a first start, which begins with the introduction
/// unless [introductionSeen].
Future<ProviderContainer> pumpApp(
  WidgetTester tester, {
  String? userName = 'Ashiq',
  bool introductionSeen = false,
  AppDatabase? database,
  TestClock? clock,
  TestAppUpdateRepository? updates,
  bool settle = true,
  List<Override> overrides = const [],
  Future<void> Function(ProviderContainer container)? prepare,
}) async {
  if (tester.view.physicalSize == const Size(2400, 1800)) {
    // The size of a common phone, instead of the test default.
    tester.view
      ..physicalSize = const Size(400, 860)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }
  final container = createContainer(
    database: database,
    clock: clock,
    updates: updates,
    overrides: overrides,
  );
  if (userName != null) {
    await container.read(appSettingsRepositoryProvider).setUserName(userName);
  }
  if (introductionSeen) {
    await container.read(appSettingsRepositoryProvider).setIntroductionSeen();
  }
  await prepare?.call(container);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const TasbihApp()),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    // A progress indicator never settles.
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }
  }
  return container;
}

/// Adds a counter and counts [total] times today.
Future<int> addCounter(
  ProviderContainer container, {
  String name = 'Istighfar',
  String? arabicText,
  int? dailyLimit,
  int? targetLimit,
  int total = 0,
}) async {
  final repository = container.read(dhikrCounterRepositoryProvider);
  final counter = await repository.create(
    name: name,
    arabicText: arabicText,
    dailyLimitEnabled: dailyLimit != null,
    dailyLimit: dailyLimit,
    targetLimitEnabled: targetLimit != null,
    targetLimit: targetLimit,
  );
  if (total > 0) {
    await repository.recordCount(
      counterId: counter.id,
      date: testToday,
      amount: total,
    );
  }
  return counter.id;
}

/// The current value of a database [stream]. Its events need frames to be
/// pumped, so awaiting it directly in a widget test never completes.
Future<T> firstOf<T>(WidgetTester tester, Stream<T> stream) async {
  T? value;
  final subscription = stream.listen((v) => value ??= v);
  await tester.pumpAndSettle();
  unawaited(subscription.cancel());
  await tester.pumpAndSettle();
  return value as T;
}

/// Lets a one-time read of a database stream finish, for example the duplicate
/// name check when saving. It needs the real event loop, which widget tests
/// replace.
Future<void> finishDatabaseWork(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  await tester.pumpAndSettle();
}
