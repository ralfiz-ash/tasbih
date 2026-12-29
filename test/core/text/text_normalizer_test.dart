import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/text/text_normalizer.dart';

void main() {
  test('search ignores case, accents, vowel marks and alef variants', () {
    expect(normalizeForSearch('  Subḥān   Allāh '), 'subhan allah');
    expect(
      normalizeForSearch('سُبْحَانَ اللَّهِ'),
      normalizeForSearch('سبحان الله'),
    );
    expect(normalizeForSearch('أستغفر'), normalizeForSearch('استغفر'));
  });

  test('numbers are read in every supported digit set', () {
    expect(parseLocalizedInt(' 100 '), 100);
    expect(parseLocalizedInt('١٠٠'), 100);
    expect(parseLocalizedInt('۱۰۰'), 100);
    for (final invalid in ['', '-1', '1.5', 'ten']) {
      expect(parseLocalizedInt(invalid), isNull, reason: invalid);
    }
  });
}
