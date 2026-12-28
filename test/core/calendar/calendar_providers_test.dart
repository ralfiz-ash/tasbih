import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/calendar/calendar_preferences.dart';
import 'package:tasbih/core/calendar/calendar_preferences_repository.dart';
import 'package:tasbih/core/calendar/calendar_providers.dart';
import 'package:tasbih/core/calendar/hijri_calendar_type.dart';
import 'package:tasbih/core/calendar/hijri_date.dart';
import 'package:tasbih/core/database/app_database.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/preferences/drift_app_preferences_repository.dart';
import 'package:tasbih/core/time/clock.dart';
import 'package:tasbih/core/time/current_date_provider.dart';
import 'package:tasbih/core/time/local_date.dart';

import '../../helpers/test_database.dart';

void main() {
  const changed = CalendarPreferences(
    calendarType: HijriCalendarType.civil,
    adjustmentDays: -1,
    useArabicMonthNames: true,
  );

  group('preferences', () {
    test('survive an app restart', () async {
      final directory = Directory.systemTemp.createTempSync('tasbih_test');
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/test.sqlite');
      final clock = TestClock();

      StoredCalendarPreferencesRepository open(AppDatabase db) =>
          StoredCalendarPreferencesRepository(
            DriftAppPreferencesRepository(db, clock.call),
          );

      final first = AppDatabase(NativeDatabase(file));
      expect(await open(first).watch().first, const CalendarPreferences());
      await open(first).save(changed);
      await first.close();

      final second = AppDatabase(NativeDatabase(file));
      addTearDown(second.close);
      final restored = await open(second).watch().first;
      expect(restored.calendarType, HijriCalendarType.civil);
      expect(restored.adjustmentDays, -1);
      expect(restored.useArabicMonthNames, isTrue);
      expect(restored.updatedAt, clock.now);
    });

    test('reject a large adjustment and ignore damaged values', () async {
      final stored = DriftAppPreferencesRepository(
        openTestDatabase(),
        TestClock().call,
      );
      final repository = StoredCalendarPreferencesRepository(stored);
      await expectLater(
        repository.save(const CalendarPreferences(adjustmentDays: 6)),
        throwsA(isA<InvalidRecordException>()),
      );

      await stored.setAll({
        StoredCalendarPreferencesRepository.typeKey: 'unknown',
        StoredCalendarPreferencesRepository.adjustmentKey: '99',
        StoredCalendarPreferencesRepository.arabicMonthNamesKey: 'true',
      });
      final loaded = await repository.watch().first;
      expect(loaded.calendarType, HijriCalendarType.ummAlQura);
      expect(loaded.adjustmentDays, 0);
      expect(loaded.useArabicMonthNames, isTrue);
    });
  });

  test('the current Hijri date follows preference changes', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final container = ProviderContainer.test(
      overrides: [
        appDatabaseProvider.overrideWithValue(openTestDatabase()),
        clockProvider.overrideWithValue(() => DateTime(2026, 12, 28, 12)),
      ],
    );
    container.listen(currentHijriDateProvider, (_, _) {});
    expect(
      await container.read(currentHijriDateProvider.future),
      HijriDate(1448, 7, 19),
    );

    await container
        .read(calendarPreferencesRepositoryProvider)
        .save(const CalendarPreferences(adjustmentDays: 1));
    await pumpEventQueue();
    expect(
      await container.read(currentHijriDateProvider.future),
      HijriDate(1448, 7, 20),
    );
  });

  testWidgets('the current date changes at midnight and on resume', (
    tester,
  ) async {
    final clock = TestClock(DateTime(2026, 12, 28, 23, 59));
    final container = ProviderContainer(
      overrides: [clockProvider.overrideWithValue(clock.call)],
    );
    final dates = <LocalDate>[];
    container.listen(
      currentDateProvider,
      (_, date) => dates.add(date),
      fireImmediately: true,
    );
    expect(dates, [LocalDate(2026, 12, 28)]);

    clock.now = DateTime(2026, 12, 29);
    await tester.pump(const Duration(minutes: 1));
    expect(dates.last, LocalDate(2026, 12, 29));

    // The phone slept for two days, so no timer ran.
    clock.now = DateTime(2026, 12, 31, 8);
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
    await tester.pump();
    expect(dates.last, LocalDate(2026, 12, 31));

    // Without this, the pending midnight timer would fail the test.
    container.dispose();
  });
}
