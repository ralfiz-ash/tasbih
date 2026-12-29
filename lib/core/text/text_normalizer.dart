/// Reduces [text] to a form in which spelling variants compare as equal.
///
/// Ignores case, extra spaces, Arabic vowel marks and alef variants, and the
/// Latin letters used for transliteration, so that "Subhan Allah" matches
/// "Subḥān Allāh" and unvocalized Arabic matches vocalized text.
String normalizeForSearch(String text) {
  final buffer = StringBuffer();
  for (final character in text.toLowerCase().split('')) {
    buffer.write(_replacements[character] ?? character);
  }
  return buffer
      .toString()
      .replaceAll(_ignored, '')
      .replaceAll(_spaces, ' ')
      .trim();
}

/// Reads a whole number typed with Western, Arabic or Persian digits.
int? parseLocalizedInt(String text) {
  final western = text.trim().split('').map((character) {
    final code = character.codeUnitAt(0);
    if (code >= 0x0660 && code <= 0x0669) return '${code - 0x0660}';
    if (code >= 0x06F0 && code <= 0x06F9) return '${code - 0x06F0}';
    return character;
  }).join();
  return _digits.hasMatch(western) ? int.tryParse(western) : null;
}

final _digits = RegExp(r'^\d+$');
final _spaces = RegExp(r'\s+');

/// Arabic vowel marks and tatweel, combining accents, and ayn and hamza signs.
final _ignored = RegExp(
  "[\u064B-\u065F\u0670\u0640\u06D6-\u06ED\u0300-\u036F'’‘ʿʾ`-]",
);

const _replacements = {
  'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ٱ': 'ا', 'ى': 'ي', //
  'ā': 'a', 'ī': 'i', 'ū': 'u', 'ḥ': 'h', 'ṣ': 's', 'ḍ': 'd', 'ṭ': 't',
  'ẓ': 'z', 'ḏ': 'd', 'ṯ': 't', 'ġ': 'g', 'š': 's',
};
