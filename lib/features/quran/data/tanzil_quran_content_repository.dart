import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../domain/quran_content.dart';
import '../domain/quran_repositories.dart';

/// Reads the unchanged Tanzil files that are part of the app.
class TanzilQuranContentRepository implements QuranContentRepository {
  const TanzilQuranContentRepository(this._bundle);

  static const textAsset = 'assets/quran/quran-uthmani.xml';
  static const metadataAsset = 'assets/quran/quran-data.xml';

  final AssetBundle _bundle;

  @override
  Future<QuranContent> load() async {
    final (text, metadata) = await (
      _bundle.loadString(textAsset, cache: false),
      _bundle.loadString(metadataAsset, cache: false),
    ).wait;
    // Away from the interface, because the text is 1.5 MB.
    return compute(_parse, (text, metadata));
  }
}

QuranContent _parse((String, String) files) =>
    parseTanzil(text: files.$1, metadata: files.$2);

/// Tanzil writes one element per line with plain attributes and no entities, so a
/// full XML parser is not needed. Ayahs are taken over character by character.
///
/// Throws [FormatException] unless text and metadata describe the same ayahs.
@visibleForTesting
QuranContent parseTanzil({required String text, required String metadata}) {
  final surahs = <Surah>[];
  final ayahs = <String>[];
  final openings = <int, String>{};

  var surahNumber = 0;
  for (final match in _textElement.allMatches(text)) {
    final attributes = _attributes(match[2]!);
    if (match[1] == 'sura') {
      surahNumber++;
      _check(attributes['index'] == '$surahNumber', 'surah $surahNumber');
      continue;
    }
    if (attributes['bismillah'] case final opening?) {
      openings[surahNumber] = opening;
    }
    ayahs.add(attributes['text'] ?? '');
    _check(ayahs.last.isNotEmpty, 'ayah ${ayahs.length}');
  }

  for (final match in _surahElement.allMatches(metadata)) {
    final attributes = _attributes(match[1]!);
    final number = surahs.length + 1;
    final first = surahs.isEmpty
        ? 0
        : surahs.last.firstIndex + surahs.last.ayahCount;
    _check(
      attributes['index'] == '$number' && attributes['start'] == '$first',
      'metadata of surah $number',
    );
    surahs.add(
      Surah(
        number: number,
        arabicName: attributes['name']!,
        transliteration: attributes['tname']!,
        englishName: attributes['ename']!,
        revelation: attributes['type'] == 'Meccan'
            ? RevelationPlace.meccan
            : RevelationPlace.medinan,
        ayahCount: int.parse(attributes['ayas']!),
        firstIndex: first,
        bismillah: openings[number],
      ),
    );
  }
  _check(
    surahs.isNotEmpty &&
        surahs.length == surahNumber &&
        surahs.last.firstIndex + surahs.last.ayahCount == ayahs.length,
    'number of ayahs',
  );

  List<int> starts(String element) => [
    for (final match in RegExp('<$element ([^>]*)/>').allMatches(metadata))
      if (_attributes(match[1]!) case {'sura': final s, 'aya': final a})
        surahs[int.parse(s) - 1].firstIndex + int.parse(a) - 1,
  ];
  final pageStarts = starts('page');
  final juzStarts = starts('juz');
  for (final list in [pageStarts, juzStarts]) {
    _check(list.isNotEmpty && list.first == 0, 'page and juz starts');
    for (var i = 1; i < list.length; i++) {
      _check(list[i - 1] < list[i], 'page and juz order');
    }
  }

  return QuranContent(
    edition: QuranEdition(
      id: 'tanzil-uthmani-1.1',
      name: 'Tanzil Quran Text (Uthmani)',
      version: '1.1',
      source: 'Tanzil Project',
      sourceUrl: 'https://tanzil.net',
      license: 'Creative Commons Attribution 3.0',
      pageLayout: 'Madinah Mushaf',
      notice: _notice(text),
    ),
    surahs: surahs,
    ayahs: ayahs,
    pageStarts: pageStarts,
    juzStarts: juzStarts,
  );
}

/// The copyright block at the top of the file, without its comment signs.
String _notice(String text) {
  final comment = RegExp('<!--(.*?)-->', dotAll: true).firstMatch(text);
  _check(comment != null, 'copyright notice');
  return comment![1]!
      .split('\n')
      .map((line) => line.trim().replaceFirst(RegExp(r'^#(=+$)?\s?'), ''))
      .join('\n')
      .trim();
}

Map<String, String> _attributes(String element) => {
  for (final match in _attribute.allMatches(element)) match[1]!: match[2]!,
};

void _check(bool valid, String part) {
  if (!valid) throw FormatException('Damaged Quran content: $part');
}

final _textElement = RegExp('<(sura|aya) ([^>]*)>');
final _surahElement = RegExp('<sura ([^>]*)/>');
final _attribute = RegExp('([a-z]+)="([^"]*)"');
