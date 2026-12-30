import 'dart:math';

import '../../../core/time/local_date.dart';
import '../../quran/domain/ayah_ref.dart';
import '../../quran/domain/quran_content.dart';
import 'khatm_position.dart';
import 'khatm_reading_record.dart';

extension KhatmPositionInContent on KhatmPosition {
  /// Number of ayahs read, which is also the index of the next ayah.
  int ayahsIn(QuranContent content) {
    final surah = content.surah(currentSurah);
    return surah.firstIndex + min(completedAyah, surah.ayahCount);
  }
}

/// The position after reading everything up to and including [ref].
KhatmPosition positionAfter(QuranContent content, AyahRef ref) {
  final ayahs = content.indexOf(ref) + 1;
  return KhatmPosition(
    currentSurah: ref.surah,
    completedAyah: ref.ayah,
    completedJuz: content.juzCompletedBy(ayahs),
    completedPages: content.pagesCompletedBy(ayahs).floor(),
  );
}

/// One recorded reading as a range of ayahs.
///
/// Records store only the position reached. The reading started after the ayah
/// where the one before it ended.
class KhatmReadingEntry {
  const KhatmReadingEntry({
    required this.record,
    required this.from,
    required this.to,
    required this.ayahs,
    required this.pages,
  });

  final KhatmReadingRecord record;
  final AyahRef from;
  final AyahRef to;
  final int ayahs;

  /// A page that is partly read counts by its share of ayahs.
  final double pages;

  LocalDate get date => record.readingDate;

  /// The entries of one journey. [records] are its readings, oldest first.
  static List<KhatmReadingEntry> listOf(
    List<KhatmReadingRecord> records,
    QuranContent content,
  ) {
    final entries = <KhatmReadingEntry>[];
    var before = 0;
    for (final record in records) {
      final after = record.position.ayahsIn(content);
      // A record that did not move the journey forward has no range.
      if (after <= before) continue;
      entries.add(
        KhatmReadingEntry(
          record: record,
          from: content.refAt(before),
          to: content.refAt(after - 1),
          ayahs: after - before,
          pages:
              content.pagesCompletedBy(after) -
              content.pagesCompletedBy(before),
        ),
      );
      before = after;
    }
    return entries;
  }
}
