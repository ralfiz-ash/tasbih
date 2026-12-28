sealed class HijriCalendarException implements Exception {
  const HijriCalendarException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// The Hijri date does not exist, such as month 13 or day 30 of a short month.
final class InvalidHijriDateException extends HijriCalendarException {
  const InvalidHijriDateException(super.message);
}

/// The selected calendar has no data for the date.
final class HijriDateOutOfRangeException extends HijriCalendarException {
  const HijriDateOutOfRangeException(super.message);
}
