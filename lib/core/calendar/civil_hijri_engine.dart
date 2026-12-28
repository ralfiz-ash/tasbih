import '../time/local_date.dart';
import 'hijri_calendar_engine.dart';
import 'hijri_calendar_exception.dart';
import 'hijri_date.dart';

/// The civil (tabular) calendar.
///
/// Odd months have 30 days and even months 29. In each 30-year cycle, years 2,
/// 5, 7, 10, 13, 16, 18, 21, 24, 26 and 29 add a day to the last month. The
/// calendar starts on Friday 16 July 622 (Julian).
class CivilHijriEngine implements HijriCalendarEngine {
  const CivilHijriEngine();

  static const _lastYear = 2000;

  /// Days from 1970-01-01 back to 1 Muharram 1 AH.
  static const _epoch = 1948440 - 2440588;

  @override
  HijriDate fromGregorian(LocalDate date) {
    final epochDay = date.epochDay;
    final year = ((epochDay - _epoch) * 30 + 10646) ~/ 10631;
    if (epochDay < _epoch || year > _lastYear) {
      throw HijriDateOutOfRangeException('$date');
    }
    var month = 12;
    while (_monthStart(year, month) > epochDay) {
      month--;
    }
    return HijriDate(year, month, epochDay - _monthStart(year, month) + 1);
  }

  @override
  LocalDate toGregorian(HijriDate date) {
    if (date.day > daysInMonth(date.year, date.month)) {
      throw InvalidHijriDateException('$date');
    }
    return LocalDate(
      1970,
      1,
      1,
    ).addDays(_monthStart(date.year, date.month) + date.day - 1);
  }

  @override
  int daysInMonth(int year, int month) {
    final first = HijriDate(year, month, 1);
    if (year > _lastYear) throw HijriDateOutOfRangeException('$first');
    if (month == 12) return _isLeapYear(year) ? 30 : 29;
    return month.isOdd ? 30 : 29;
  }

  static bool _isLeapYear(int year) => (11 * year + 14) % 30 < 11;

  static int _monthStart(int year, int month) =>
      _epoch +
      (year - 1) * 354 +
      (3 + 11 * year) ~/ 30 +
      (month - 1) * 29 +
      month ~/ 2;
}
