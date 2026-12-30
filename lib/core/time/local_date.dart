/// A calendar day without a time or time zone, such as 2026-12-28.
///
/// Use this for anything that belongs to a day rather than a moment, so that
/// UTC conversion can never move it to a neighbouring day.
class LocalDate implements Comparable<LocalDate> {
  /// Throws [ArgumentError] when the date does not exist, such as 30 February.
  factory LocalDate(int year, int month, int day) {
    final date = DateTime.utc(year, month, day);
    if (year < 1 ||
        year > 9999 ||
        date.year != year ||
        date.month != month ||
        date.day != day) {
      throw ArgumentError('Invalid date: $year-$month-$day');
    }
    return LocalDate._(year, month, day);
  }

  const LocalDate._(this.year, this.month, this.day);

  /// The day shown on the user's calendar at [moment].
  factory LocalDate.fromDateTime(DateTime moment) {
    final local = moment.toLocal();
    return LocalDate(local.year, local.month, local.day);
  }

  /// Parses `YYYY-MM-DD`. Throws [FormatException] for anything else.
  factory LocalDate.parse(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) throw FormatException('Expected YYYY-MM-DD', text);
    try {
      return LocalDate(
        int.parse(match[1]!),
        int.parse(match[2]!),
        int.parse(match[3]!),
      );
    } on ArgumentError {
      throw FormatException('Date does not exist', text);
    }
  }

  static final min = LocalDate(1, 1, 1);
  static final max = LocalDate(9999, 12, 31);

  static final _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  final int year;
  final int month;
  final int day;

  /// Days since 1970-01-01.
  int get epochDay =>
      DateTime.utc(year, month, day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;

  /// The first moment of this day in the current time zone.
  DateTime get startOfDay => DateTime(year, month, day);

  LocalDate addDays(int days) {
    // UTC has no daylight saving, so every day is exactly 24 hours.
    final date = DateTime.utc(year, month, day + days);
    return LocalDate(date.year, date.month, date.day);
  }

  @override
  int compareTo(LocalDate other) =>
      (year * 10000 + month * 100 + day) -
      (other.year * 10000 + other.month * 100 + other.day);

  bool operator <(LocalDate other) => compareTo(other) < 0;
  bool operator >(LocalDate other) => compareTo(other) > 0;

  @override
  bool operator ==(Object other) =>
      other is LocalDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  /// The date as `YYYY-MM-DD`.
  @override
  String toString() =>
      '${year.toString().padLeft(4, '0')}-'
      '${month.toString().padLeft(2, '0')}-'
      '${day.toString().padLeft(2, '0')}';
}
