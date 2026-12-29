/// How the user chose the pace of automatic counting.
enum AutoCountMethod { touch, timer }

/// The pace of automatic counting: one count after each [delay].
class AutoCountSetup {
  const AutoCountSetup({required this.method, required this.delay});

  /// The average pace of [taps], or null until there are [requiredTaps].
  static AutoCountSetup? fromTaps(List<DateTime> taps) {
    if (taps.length < requiredTaps) return null;
    final average = taps.last.difference(taps.first) ~/ (taps.length - 1);
    return AutoCountSetup(
      method: AutoCountMethod.touch,
      delay: average < minDelay
          ? minDelay
          : average > maxDelay
          ? maxDelay
          : average,
    );
  }

  static const requiredTaps = 3;
  static const minDelay = Duration(milliseconds: 300);
  static const maxDelay = Duration(seconds: 60);

  final AutoCountMethod method;
  final Duration delay;
}
