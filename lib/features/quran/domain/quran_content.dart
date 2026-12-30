import 'ayah_ref.dart';

/// Identifies which Quran text the app shows and where it came from.
class QuranEdition {
  const QuranEdition({
    required this.id,
    required this.name,
    required this.version,
    required this.source,
    required this.sourceUrl,
    required this.license,
    required this.pageLayout,
    required this.notice,
  });

  /// Stable identifier, for telling editions apart if more are added.
  final String id;
  final String name;
  final String version;
  final String source;
  final String sourceUrl;
  final String license;

  /// The printed mushaf that the page numbers belong to.
  final String pageLayout;

  /// The copyright notice, exactly as supplied with the text.
  final String notice;
}

enum RevelationPlace { meccan, medinan }

class Surah {
  const Surah({
    required this.number,
    required this.arabicName,
    required this.transliteration,
    required this.englishName,
    required this.revelation,
    required this.ayahCount,
    required this.firstIndex,
    required this.bismillah,
  });

  final int number;
  final String arabicName;
  final String transliteration;
  final String englishName;
  final RevelationPlace revelation;
  final int ayahCount;

  /// Position of the first ayah among all ayahs, from 0.
  final int firstIndex;

  /// The opening line above the first ayah. Null for Al-Fatiha, where it is an
  /// ayah itself, and for At-Tawba, which has none.
  final String? bismillah;

  String nameIn(String languageCode) =>
      languageCode == 'ar' ? arabicName : transliteration;
}

/// The Quran text of one edition with its surahs, juz and pages.
///
/// Every ayah has an index from 0 in reading order, so "the number of ayahs read"
/// is also the index of the next ayah. Page and juz numbers start at 1.
class QuranContent {
  QuranContent({
    required this.edition,
    required this.surahs,
    required this._ayahs,
    required this._pageStarts,
    required this._juzStarts,
  });

  final QuranEdition edition;
  final List<Surah> surahs;
  final List<String> _ayahs;

  /// Index of the first ayah of each page and juz.
  final List<int> _pageStarts;
  final List<int> _juzStarts;

  int get ayahCount => _ayahs.length;
  int get pageCount => _pageStarts.length;
  int get juzCount => _juzStarts.length;

  /// The text exactly as supplied by the source.
  String textAt(int index) => _ayahs[index];

  Surah surah(int number) => surahs[number - 1];

  bool contains(AyahRef ref) =>
      ref.surah >= 1 &&
      ref.surah <= surahs.length &&
      ref.ayah >= 1 &&
      ref.ayah <= surah(ref.surah).ayahCount;

  int indexOf(AyahRef ref) {
    if (!contains(ref)) throw ArgumentError.value(ref, 'ref', 'No such ayah');
    return surah(ref.surah).firstIndex + ref.ayah - 1;
  }

  AyahRef refAt(int index) {
    RangeError.checkValidIndex(index, _ayahs);
    final number = _lastAtOrBefore(surahs.length, index, (i) {
      return surahs[i].firstIndex;
    });
    return AyahRef(number, index - surah(number).firstIndex + 1);
  }

  int pageOf(int index) =>
      _lastAtOrBefore(pageCount, index, (i) => _pageStarts[i]);

  int juzOf(int index) =>
      _lastAtOrBefore(juzCount, index, (i) => _juzStarts[i]);

  int firstOfPage(int page) => _pageStarts[page - 1];
  int firstOfJuz(int juz) => _juzStarts[juz - 1];

  /// Index after the last ayah of [page].
  int endOfPage(int page) => page == pageCount ? ayahCount : _pageStarts[page];

  /// Number of juz that are finished after reading [ayahs] ayahs.
  int juzCompletedBy(int ayahs) =>
      ayahs >= ayahCount ? juzCount : juzOf(ayahs) - 1;

  /// Pages finished after reading [ayahs] ayahs. A page that is partly read
  /// counts by its share of ayahs.
  double pagesCompletedBy(int ayahs) {
    if (ayahs >= ayahCount) return pageCount.toDouble();
    final page = pageOf(ayahs);
    final first = firstOfPage(page);
    return page - 1 + (ayahs - first) / (endOfPage(page) - first);
  }

  /// The fewest ayahs with which at least [pages] pages are finished.
  int ayahsForPages(double pages) {
    if (pages >= pageCount) return ayahCount;
    final page = pages.floor() + 1;
    final first = firstOfPage(page);
    // Without the small deduction, rounding errors could add an ayah.
    final share = (pages - pages.floor()) * (endOfPage(page) - first);
    return first + (share - 1e-6).ceil();
  }

  /// The 1-based position of the last of [length] ascending values that is not
  /// above [index].
  static int _lastAtOrBefore(int length, int index, int Function(int) valueAt) {
    var low = 0;
    var high = length;
    while (high - low > 1) {
      final middle = (low + high) ~/ 2;
      if (valueAt(middle) <= index) {
        low = middle;
      } else {
        high = middle;
      }
    }
    return low + 1;
  }
}
