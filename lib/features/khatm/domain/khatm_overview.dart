import '../../../core/time/local_date.dart';
import '../../quran/domain/quran_content.dart';
import 'khatm_journey.dart';
import 'khatm_plan.dart';
import 'khatm_reading_entry.dart';
import 'khatm_reading_record.dart';

/// A journey with its readings and its plan for one day.
class KhatmOverview {
  const KhatmOverview._({
    required this.journey,
    required this.readings,
    required this.plan,
  });

  /// [records] are the readings of [journey], oldest first.
  factory KhatmOverview.of({
    required KhatmJourney journey,
    required List<KhatmReadingRecord> records,
    required QuranContent content,
    required LocalDate today,
  }) {
    final readings = KhatmReadingEntry.listOf(records, content);
    final read = journey.position.ayahsIn(content);
    // A reading can be dated after today when the user has travelled west.
    final readToday = readings
        .where((r) => !(r.date < today))
        .fold(0, (sum, r) => sum + r.ayahs);
    return KhatmOverview._(
      journey: journey,
      readings: readings,
      plan: KhatmPlan.on(
        today,
        startDate: journey.startDate,
        targetDate: journey.targetDate,
        ayahsBeforeToday: read - readToday,
        ayahsRead: read,
        content: content,
      ),
    );
  }

  final KhatmJourney journey;

  /// Oldest first.
  final List<KhatmReadingEntry> readings;
  final KhatmPlan plan;

  /// Pages read on [date].
  double pagesOn(LocalDate date) =>
      readings.where((r) => r.date == date).fold(0, (sum, r) => sum + r.pages);
}
