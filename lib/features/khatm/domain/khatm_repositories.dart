import '../../../core/time/local_date.dart';
import 'khatm_journey.dart';
import 'khatm_position.dart';
import 'khatm_reading_record.dart';

/// All repositories report failures as StorageException.
abstract interface class KhatmJourneyRepository {
  /// Newest first, limited to [status] when given.
  Stream<List<KhatmJourney>> watchAll({KhatmStatus? status});

  Future<KhatmJourney?> getById(int id);

  Future<KhatmJourney> create({
    required String title,
    required LocalDate startDate,
    required LocalDate targetDate,
  });

  /// Saves the title, dates and status of [journey].
  ///
  /// Its position is ignored; it changes through
  /// [KhatmReadingRecordRepository.add].
  Future<KhatmJourney> update(KhatmJourney journey);

  /// Deletes a journey without reading records, with its reminders.
  ///
  /// Throws RecordInUseException when it has reading records.
  Future<void> delete(int id);
}

abstract interface class KhatmReadingRecordRepository {
  /// Saves a reading and moves the journey to its latest reading's position,
  /// in one transaction. Adding a forgotten earlier reading therefore does not
  /// move the journey backwards.
  ///
  /// With [after], it saves only while the journey is still at that position and
  /// throws DuplicateRecordException otherwise, so a repeated call cannot record
  /// the same reading twice.
  Future<KhatmReadingRecord> add({
    required int journeyId,
    required KhatmPosition position,
    required LocalDate readingDate,
    KhatmPosition? after,
  });

  /// Deletes the latest reading of a journey that is not completed and moves the
  /// journey back to the one before, in one transaction. Only for correcting a
  /// mistake; throws RecordNotFoundException when there is nothing to undo.
  Future<void> removeLatest(int journeyId);

  /// Oldest first.
  Stream<List<KhatmReadingRecord>> watchForJourney(int journeyId);

  /// The readings of all journeys, oldest first.
  Stream<List<KhatmReadingRecord>> watchAll();
}
