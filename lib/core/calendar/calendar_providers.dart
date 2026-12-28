import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../preferences/app_preferences_provider.dart';
import '../time/current_date_provider.dart';
import 'calendar_preferences.dart';
import 'calendar_preferences_repository.dart';
import 'hijri_calendar_service.dart';
import 'hijri_date.dart';

part 'calendar_providers.g.dart';

@Riverpod(keepAlive: true)
CalendarPreferencesRepository calendarPreferencesRepository(Ref ref) =>
    StoredCalendarPreferencesRepository(
      ref.watch(appPreferencesRepositoryProvider),
    );

@Riverpod(keepAlive: true)
Stream<CalendarPreferences> calendarPreferences(Ref ref) =>
    ref.watch(calendarPreferencesRepositoryProvider).watch();

/// Asynchronous because it waits for the saved preferences; using the defaults
/// meanwhile would briefly show a wrong date.
@Riverpod(keepAlive: true)
Future<HijriCalendarService> hijriCalendarService(Ref ref) async =>
    HijriCalendarService(await ref.watch(calendarPreferencesProvider.future));

/// Today's Hijri date; follows the current day and the preferences.
@riverpod
Future<HijriDate> currentHijriDate(Ref ref) async {
  final today = ref.watch(currentDateProvider);
  final service = await ref.watch(hijriCalendarServiceProvider.future);
  return service.toHijri(today);
}
