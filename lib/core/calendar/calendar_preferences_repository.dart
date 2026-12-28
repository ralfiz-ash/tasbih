import '../error/storage_exception.dart';
import '../preferences/app_preference.dart';
import '../preferences/app_preferences_repository.dart';
import 'calendar_preferences.dart';
import 'hijri_calendar_type.dart';

/// Failures are reported as StorageException.
abstract interface class CalendarPreferencesRepository {
  /// Emits the saved preferences, or the defaults, and every later change.
  Stream<CalendarPreferences> watch();

  /// Saves [preferences] and sets their update time.
  Future<void> save(CalendarPreferences preferences);
}

/// Keeps calendar preferences in the AppPreferences table.
class StoredCalendarPreferencesRepository
    implements CalendarPreferencesRepository {
  const StoredCalendarPreferencesRepository(this._preferences);

  static const typeKey = 'calendar.type';
  static const adjustmentKey = 'calendar.adjustment_days';
  static const arabicMonthNamesKey = 'calendar.arabic_month_names';

  final AppPreferencesRepository _preferences;

  @override
  Stream<CalendarPreferences> watch() => _preferences
      .watch({typeKey, adjustmentKey, arabicMonthNamesKey})
      .map(_fromStored);

  @override
  Future<void> save(CalendarPreferences preferences) async {
    if (!_isValidAdjustment(preferences.adjustmentDays)) {
      throw InvalidRecordException(
        'The adjustment must be within '
        '${CalendarPreferences.maxAdjustmentDays} days',
      );
    }
    await _preferences.setAll({
      typeKey: preferences.calendarType.name,
      adjustmentKey: '${preferences.adjustmentDays}',
      arabicMonthNamesKey: '${preferences.useArabicMonthNames}',
    });
  }

  /// Unreadable values fall back to the defaults, so that a damaged setting
  /// never prevents the date from being shown.
  static CalendarPreferences _fromStored(List<AppPreference> stored) {
    const defaults = CalendarPreferences();
    final values = {for (final p in stored) p.key: p.value};
    final adjustment = int.tryParse(values[adjustmentKey] ?? '');
    DateTime? updatedAt;
    for (final p in stored) {
      if (updatedAt == null || p.updatedAt.isAfter(updatedAt)) {
        updatedAt = p.updatedAt;
      }
    }

    return CalendarPreferences(
      calendarType:
          HijriCalendarType.values.asNameMap()[values[typeKey]] ??
          defaults.calendarType,
      adjustmentDays: adjustment != null && _isValidAdjustment(adjustment)
          ? adjustment
          : defaults.adjustmentDays,
      useArabicMonthNames:
          bool.tryParse(values[arabicMonthNamesKey] ?? '') ??
          defaults.useArabicMonthNames,
      updatedAt: updatedAt,
    );
  }

  static bool _isValidAdjustment(int days) =>
      days.abs() <= CalendarPreferences.maxAdjustmentDays;
}
