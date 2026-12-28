/// The weekdays on which a reminder repeats.
class RepeatDays {
  /// [weekdays] use DateTime's numbering, from Monday (1) to Sunday (7).
  factory RepeatDays(Iterable<int> weekdays) {
    var mask = 0;
    for (final weekday in weekdays) {
      if (weekday < DateTime.monday || weekday > DateTime.sunday) {
        throw ArgumentError.value(weekday, 'weekday');
      }
      mask |= 1 << (weekday - 1);
    }
    return RepeatDays.fromMask(mask);
  }

  /// Bit 0 is Monday and bit 6 is Sunday.
  const RepeatDays.fromMask(this.mask)
    : assert(mask >= 0 && mask <= 127, 'Only seven days exist');

  /// The reminder fires once.
  static const once = RepeatDays.fromMask(0);
  static const daily = RepeatDays.fromMask(127);

  final int mask;

  bool contains(int weekday) => mask & (1 << (weekday - 1)) != 0;

  @override
  bool operator ==(Object other) => other is RepeatDays && other.mask == mask;

  @override
  int get hashCode => mask.hashCode;
}
