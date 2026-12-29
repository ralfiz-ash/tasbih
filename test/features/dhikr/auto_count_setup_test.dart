import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/features/dhikr/domain/auto_count_setup.dart';

void main() {
  Duration? delay(List<int> milliseconds) => AutoCountSetup.fromTaps([
    for (final ms in milliseconds)
      DateTime.utc(2026).add(Duration(milliseconds: ms)),
  ])?.delay;

  test('averages three taps and stays within the limits', () {
    expect(delay([0, 900]), isNull);
    expect(delay([0, 900, 2000]), const Duration(seconds: 1));
    expect(delay([0, 50, 100]), AutoCountSetup.minDelay);
    expect(delay([0, 90000, 180000]), AutoCountSetup.maxDelay);
    // The clock of the phone was set back in between.
    expect(delay([5000, 6000, 0]), AutoCountSetup.minDelay);
  });
}
