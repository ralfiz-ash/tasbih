import '../time/local_date.dart';
import 'civil_hijri_engine.dart';
import 'hijri_calendar_type.dart';
import 'hijri_date.dart';
import 'umm_al_qura_engine.dart';

/// One way of calculating Hijri dates.
///
/// To add a method, implement this class, add a [HijriCalendarType] and extend
/// [HijriCalendarEngine.of].
abstract interface class HijriCalendarEngine {
  factory HijriCalendarEngine.of(HijriCalendarType type) => switch (type) {
    HijriCalendarType.ummAlQura => const UmmAlQuraEngine(),
    HijriCalendarType.civil => const CivilHijriEngine(),
  };

  /// Throws HijriDateOutOfRangeException for unsupported dates.
  HijriDate fromGregorian(LocalDate date);

  /// Throws HijriDateOutOfRangeException for unsupported years and
  /// InvalidHijriDateException when the month is too short.
  LocalDate toGregorian(HijriDate date);

  /// 29 or 30.
  int daysInMonth(int year, int month);
}
