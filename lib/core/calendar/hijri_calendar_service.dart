import '../time/local_date.dart';
import 'calendar_preferences.dart';
import 'hijri_calendar_engine.dart';
import 'hijri_date.dart';

/// Converts between Gregorian and Hijri dates with the user's calendar method
/// and day adjustment.
///
/// Works offline and has no state, so it can be used for any number of dates.
class HijriCalendarService {
  HijriCalendarService(CalendarPreferences preferences)
    : _engine = HijriCalendarEngine.of(preferences.calendarType),
      _adjustmentDays = preferences.adjustmentDays;

  final HijriCalendarEngine _engine;
  final int _adjustmentDays;

  HijriDate toHijri(LocalDate date) =>
      _engine.fromGregorian(date.addDays(_adjustmentDays));

  /// The reverse of [toHijri], including the adjustment.
  LocalDate toGregorian(HijriDate date) =>
      _engine.toGregorian(date).addDays(-_adjustmentDays);

  /// The Hijri date of the local calendar day at [moment].
  HijriDate at(DateTime moment) => toHijri(LocalDate.fromDateTime(moment));

  /// 29 or 30.
  int daysInMonth(int year, int month) => _engine.daysInMonth(year, month);

  /// 354 or 355.
  int daysInYear(int year) {
    var days = 0;
    for (var month = 1; month <= 12; month++) {
      days += daysInMonth(year, month);
    }
    return days;
  }

  bool isLeapYear(int year) => daysInYear(year) == 355;
}
