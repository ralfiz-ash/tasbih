/// A wall-clock time without a date or time zone, such as 06:30.
class LocalTime {
  /// Throws [ArgumentError] when the time does not exist.
  factory LocalTime(int hour, int minute) {
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
      throw ArgumentError('Invalid time: $hour:$minute');
    }
    return LocalTime._(hour, minute);
  }

  const LocalTime._(this.hour, this.minute);

  factory LocalTime.fromMinutes(int minutesAfterMidnight) =>
      LocalTime(minutesAfterMidnight ~/ 60, minutesAfterMidnight % 60);

  final int hour;
  final int minute;

  int get minutesAfterMidnight => hour * 60 + minute;

  @override
  bool operator ==(Object other) =>
      other is LocalTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => Object.hash(hour, minute);

  @override
  String toString() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}
