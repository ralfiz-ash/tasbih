import 'hijri_calendar_type.dart';

class CalendarPreferences {
  const CalendarPreferences({
    this.calendarType = HijriCalendarType.ummAlQura,
    this.adjustmentDays = 0,
    this.useArabicMonthNames = false,
    this.updatedAt,
  });

  /// The largest accepted adjustment in either direction. Local sightings
  /// usually differ from calculated calendars by one or two days.
  static const maxAdjustmentDays = 5;

  final HijriCalendarType calendarType;

  /// Added to the calculated Hijri date; negative values show an earlier date.
  final int adjustmentDays;

  /// Shows Hijri month names in Arabic script when the app is in English.
  final bool useArabicMonthNames;

  /// Null until the user changes a setting for the first time.
  final DateTime? updatedAt;

  CalendarPreferences copyWith({
    HijriCalendarType? calendarType,
    int? adjustmentDays,
    bool? useArabicMonthNames,
  }) {
    return CalendarPreferences(
      calendarType: calendarType ?? this.calendarType,
      adjustmentDays: adjustmentDays ?? this.adjustmentDays,
      useArabicMonthNames: useArabicMonthNames ?? this.useArabicMonthNames,
      updatedAt: updatedAt,
    );
  }

  Object get _fields =>
      (calendarType, adjustmentDays, useArabicMonthNames, updatedAt);

  @override
  bool operator ==(Object other) =>
      other is CalendarPreferences && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
