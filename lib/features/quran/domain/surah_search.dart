import '../../../core/text/text_normalizer.dart';
import 'quran_content.dart';

/// The surahs whose number or Arabic, transliterated or English name matches
/// [query], or all of them when it is blank.
///
/// Transliterations are spelled in many ways, so "fatiha", "Al-Fatihah" and
/// "Al-Faatiha" find the same surah.
List<Surah> searchSurahs(List<Surah> surahs, String query) {
  if (query.trim().isEmpty) return surahs;
  final number = parseLocalizedInt(query);
  if (number != null) {
    return [
      for (final surah in surahs)
        if (surah.number == number) surah,
    ];
  }
  final key = _key(query);
  if (key.isEmpty) return const [];
  return [
    for (final surah in surahs)
      if (_key(surah.arabicName).contains(key) ||
          _key(surah.transliteration).contains(key) ||
          _key(surah.englishName).contains(key))
        surah,
  ];
}

String _key(String text) =>
    normalizeForSearch(text)
        .replaceAll(' ', '')
        .replaceAll('ة', 'ه')
        .replaceAll('oo', 'u')
        .replaceAll('ee', 'i')
        .replaceAll('aw', 'au')
        .replaceAllMapped(_repeated, (match) => match[1]!)
        .replaceAll(_finalH, 'a');

final _repeated = RegExp(r'(.)\1+');
final _finalH = RegExp(r'ah$');
