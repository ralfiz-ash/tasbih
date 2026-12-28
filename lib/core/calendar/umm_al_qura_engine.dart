import 'package:hijri/hijri_calendar.dart';

import '../time/local_date.dart';
import 'hijri_calendar_engine.dart';
import 'hijri_calendar_exception.dart';
import 'hijri_date.dart';

/// The Umm al-Qura calendar, using the month table of the `hijri` package.
///
/// Only the package's conversions are used. Its names and formatting depend on
/// a global language setting, and its `lengthOfYear` counts the wrong months.
///
/// Dates before 1421 AH (April 2000) can be a day off.
class UmmAlQuraEngine implements HijriCalendarEngine {
  const UmmAlQuraEngine();

  static const _firstYear = 1356;
  static const _lastYear = 1500;

  /// Corrects two months that start a day off in the package's table, compared
  /// with the matching calendars of Apple and Java. See ARCHITECTURE.md.
  static final _corrections = {
    _tableKey(1427, 6): _tableDay(LocalDate(2006, 6, 27)),
    _tableKey(1446, 6): _tableDay(LocalDate(2024, 12, 2)),
  };

  // The package identifies a month by the number of months before it and
  // stores its first day as a Julian day number minus 2,400,000.
  static int _tableKey(int year, int month) => (year - 1) * 12 + month - 1;
  static int _tableDay(LocalDate date) => date.epochDay + 40588;

  static HijriCalendar _calendar() =>
      HijriCalendar()..setAdjustments(_corrections);

  @override
  HijriDate fromGregorian(LocalDate date) {
    final calendar = _calendar();
    try {
      calendar.gregorianToHijri(date.year, date.month, date.day);
      // The package throws an Error, not an Exception, outside its table.
      // ignore: avoid_catching_errors
    } on ArgumentError {
      throw HijriDateOutOfRangeException('$date');
    }
    return HijriDate(calendar.hYear, calendar.hMonth, calendar.hDay);
  }

  @override
  LocalDate toGregorian(HijriDate date) {
    if (date.day > daysInMonth(date.year, date.month)) {
      throw InvalidHijriDateException('$date');
    }
    final gregorian = _calendar().hijriToGregorian(
      date.year,
      date.month,
      date.day,
    );
    return LocalDate(gregorian.year, gregorian.month, gregorian.day);
  }

  @override
  int daysInMonth(int year, int month) {
    final first = HijriDate(year, month, 1);
    if (year < _firstYear || year > _lastYear) {
      throw HijriDateOutOfRangeException('$first');
    }
    return _calendar().getDaysInMonth(year, month);
  }
}
