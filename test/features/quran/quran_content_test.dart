import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/features/quran/data/tanzil_quran_content_repository.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/domain/quran_content.dart';
import 'package:tasbih/features/quran/domain/surah_search.dart';

import '../../helpers/test_quran.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const textAsset = TanzilQuranContentRepository.textAsset;
  const metadataAsset = TanzilQuranContentRepository.metadataAsset;

  group('text integrity', () {
    // Tanzil allows only unchanged copies. If this fails, the files were edited.
    // Restore them; change a checksum only for a new download from tanzil.net.
    test('the files are the originals from Tanzil', () async {
      for (final (file, checksum) in [
        (
          textAsset,
          '8c5aeae20363a98f6963720d29fce040ca8b56a8e75f8b564c257fce7f6d0417',
        ),
        (
          metadataAsset,
          '8867c1d88191472adec9db694b3cd9f135b1a2ef580574d32cf888dcb22c5c7a',
        ),
      ]) {
        final result = await Process.run('shasum', ['-a', '256', file]);
        expect('${result.stdout}'.split(' ').first, checksum, reason: file);
      }
    });

    test('every ayah is taken over character by character', () {
      final file = readQuranFile(textAsset);
      final ayahs = RegExp(' text="([^"]*)"').allMatches(file).toList();
      expect(ayahs, hasLength(testQuran.ayahCount));
      for (final (index, match) in ayahs.indexed) {
        expect(testQuran.textAt(index), match[1]);
      }
    });

    // Written as code points, because editors can reorder vowel marks unseen. Tanzil
    // puts the shadda (0651) before the vowel, which normalizing would change.
    test('known ayahs have their exact code points', () {
      expect(
        testQuran.textAt(2),
        '\u0671\u0644\u0631\u0651\u064E\u062D\u0652\u0645\u064E\u0640\u0670\u0646\u0650 \u0671\u0644\u0631\u0651\u064E\u062D\u0650\u064A\u0645\u0650',
      );
      expect(testQuran.textAt(7), '\u0627\u0644\u0653\u0645\u0653');
    });

    test('opening lines are separate from the ayahs', () {
      expect(testQuran.surah(1).bismillah, isNull);
      expect(testQuran.surah(9).bismillah, isNull);
      expect(
        testQuran.surahs.where((s) => s.bismillah != null),
        hasLength(112),
      );
    });

    test('damaged content is refused', () {
      final text = readQuranFile(textAsset);
      final metadata = readQuranFile(metadataAsset);
      final ayah = RegExp('<aya index="3"[^>]*>').firstMatch(text)![0]!;
      for (final damaged in [
        '',
        text.replaceFirst(ayah, ''),
        text.replaceFirst(RegExp('<!--.*?-->', dotAll: true), ''),
      ]) {
        expect(
          () => parseTanzil(text: damaged, metadata: metadata),
          throwsFormatException,
        );
      }
    });
  });

  test('loads offline from the app bundle', () async {
    final content = await TanzilQuranContentRepository(rootBundle).load();
    expect(content.ayahCount, 6236);
    expect(content.textAt(0), testQuran.textAt(0));
  });

  test('names its source, licence and original notice', () {
    final edition = testQuran.edition;
    expect(edition.id, 'tanzil-uthmani-1.1');
    expect(edition.sourceUrl, 'https://tanzil.net');
    for (final part in [
      'Tanzil Quran Text (Uthmani, Version 1.1)',
      'Creative Commons Attribution 3.0',
      'CHANGING IT IS NOT ALLOWED',
      'http://tanzil.net/updates/',
    ]) {
      expect(edition.notice, contains(part));
    }
  });

  group('structure', () {
    test('has 114 surahs, 30 juz and the pages of the mushaf', () {
      expect(testQuran.surahs, hasLength(114));
      expect(testQuran.juzCount, 30);
      expect(testQuran.pageCount, 604);
      final surah = testQuran.surah(2);
      expect(
        (surah.transliteration, surah.arabicName, surah.ayahCount),
        ('Al-Baqara', 'البقرة', 286),
      );
      expect(surah.revelation, RevelationPlace.medinan);
      expect(surah.nameIn('ar'), 'البقرة');
      expect(surah.nameIn('en'), 'Al-Baqara');
    });

    test('places and indexes convert both ways', () {
      for (var i = 0; i < testQuran.ayahCount; i++) {
        expect(testQuran.indexOf(testQuran.refAt(i)), i);
      }
      expect(testQuran.refAt(6), const AyahRef(1, 7));
      expect(testQuran.refAt(7), const AyahRef(2, 1));
      expect(testQuran.contains(const AyahRef(1, 8)), isFalse);
      expect(testQuran.contains(const AyahRef(115, 1)), isFalse);
      expect(testQuran.contains(const AyahRef(0, 1)), isFalse);
      expect(AyahRef.tryParse('2:255'), const AyahRef(2, 255));
      expect(AyahRef.tryParse('2'), isNull);
    });

    test('finds the page and juz of an ayah', () {
      int index(int surah, int ayah) => testQuran.indexOf(AyahRef(surah, ayah));
      expect(testQuran.pageOf(index(1, 7)), 1);
      expect(testQuran.pageOf(index(2, 1)), 2);
      expect(testQuran.pageOf(index(2, 255)), 42);
      expect(testQuran.pageOf(index(114, 6)), 604);
      expect(testQuran.juzOf(index(2, 141)), 1);
      expect(testQuran.juzOf(index(2, 142)), 2);
      expect(testQuran.juzOf(index(114, 6)), 30);
      expect(testQuran.endOfPage(604), 6236);
    });

    test('measures progress in pages from the exact ayah', () {
      expect(testQuran.pagesCompletedBy(0), 0);
      expect(testQuran.pagesCompletedBy(7), 1);
      // Page 2 holds the first five ayahs of Al-Baqara.
      expect(testQuran.pagesCompletedBy(8), closeTo(1.2, 1e-9));
      expect(testQuran.pagesCompletedBy(6236), 604);
      expect(testQuran.juzCompletedBy(147), 0);
      expect(testQuran.juzCompletedBy(148), 1);
      expect(testQuran.juzCompletedBy(6236), 30);
      for (var ayahs = 0; ayahs <= 6236; ayahs++) {
        expect(
          testQuran.ayahsForPages(testQuran.pagesCompletedBy(ayahs)),
          ayahs,
        );
      }
    });
  });

  group('surah search', () {
    List<int> find(String query) => [
      for (final surah in searchSurahs(testQuran.surahs, query)) surah.number,
    ];

    test('finds common spellings', () {
      for (final (query, number) in [
        ('Al-Fatihah', 1),
        ('fatiha', 1),
        ('baqarah', 2),
        ('imran', 3),
        ('nisa', 4),
        ('taubah', 9),
        ('Ibrahim', 14),
        ('yasin', 36),
        ('Rahman', 55),
        ('ikhlas', 112),
        ('الفاتحة', 1),
        ('البقره', 2),
        ('إبراهيم', 14),
        ('the cow', 2),
      ]) {
        expect(find(query), contains(number), reason: query);
      }
    });

    test('finds numbers in both kinds of digits', () {
      expect(find('36'), [36]);
      expect(find('٣٦'), [36]);
      expect(find('115'), isEmpty);
    });

    test('shows everything for a blank query and nothing without a match', () {
      expect(find('  '), hasLength(114));
      expect(find('xyz'), isEmpty);
      expect(find('-'), isEmpty);
    });
  });
}
