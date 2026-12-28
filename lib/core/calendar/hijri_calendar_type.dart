/// How Hijri dates are calculated.
///
/// Stored by name: never rename a value without a data migration.
enum HijriCalendarType {
  /// The calculated calendar of Saudi Arabia, for 1356 to 1500 AH.
  ummAlQura,

  /// The arithmetic calendar with a fixed 30-year leap cycle.
  civil,
}
