import '../../../core/error/storage_exception.dart';
import '../../../core/time/local_date.dart';
import '../../quran/domain/ayah_ref.dart';
import '../../quran/domain/quran_content.dart';
import 'khatm_journey.dart';
import 'khatm_reading_entry.dart';
import 'khatm_repositories.dart';

enum RecordReadingResult {
  saved,

  /// The last ayah was read, so the journey is completed.
  completed,

  /// This part was recorded before. Nothing changed.
  alreadyRead,

  /// The journey is paused, completed or starts later. Nothing changed.
  notActive,
}

/// Records that the user has read a journey up to an ayah.
///
/// This is the only way a journey moves forward. Call it only after the user has
/// confirmed the reading, never because a page was opened.
class RecordKhatmReading {
  const RecordKhatmReading(this._journeys, this._readings);

  final KhatmJourneyRepository _journeys;
  final KhatmReadingRecordRepository _readings;

  Future<RecordReadingResult> call({
    required int journeyId,
    required AyahRef upTo,
    required QuranContent content,
    required LocalDate today,
  }) async {
    final journey = await _journeys.getById(journeyId);
    if (journey == null) {
      throw RecordNotFoundException('Khatm journey $journeyId does not exist');
    }
    if (journey.status != KhatmStatus.active || today < journey.startDate) {
      return RecordReadingResult.notActive;
    }
    final position = positionAfter(content, upTo);
    if (position.ayahsIn(content) <= journey.position.ayahsIn(content)) {
      return RecordReadingResult.alreadyRead;
    }

    final earlier = await _readings.watchForJourney(journeyId).first;
    // After travelling west, today can be before the latest reading. Its date then
    // keeps the readings in order.
    final date = earlier.isNotEmpty && today < earlier.last.readingDate
        ? earlier.last.readingDate
        : today;
    try {
      await _readings.add(
        journeyId: journeyId,
        position: position,
        readingDate: date,
        after: journey.position,
      );
    } on DuplicateRecordException {
      return RecordReadingResult.alreadyRead;
    }
    if (position.ayahsIn(content) < content.ayahCount) {
      return RecordReadingResult.saved;
    }
    await _journeys.update(journey.copyWith(status: KhatmStatus.completed));
    return RecordReadingResult.completed;
  }

  /// Completes [journey] by recording everything that is left as read today.
  Future<RecordReadingResult> complete({
    required KhatmJourney journey,
    required QuranContent content,
    required LocalDate today,
  }) async {
    if (journey.position.ayahsIn(content) < content.ayahCount) {
      return call(
        journeyId: journey.id,
        upTo: content.refAt(content.ayahCount - 1),
        content: content,
        today: today,
      );
    }
    // Everything was recorded, but the app was closed before the status changed.
    await _journeys.update(journey.copyWith(status: KhatmStatus.completed));
    return RecordReadingResult.completed;
  }
}
