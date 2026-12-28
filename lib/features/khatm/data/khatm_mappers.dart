import '../../../core/database/app_database.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_position.dart';
import '../domain/khatm_reading_record.dart';

extension KhatmJourneyMapper on KhatmJourneyRow {
  KhatmJourney toEntity() => KhatmJourney(
    id: id,
    title: title,
    startDate: startDate,
    targetDate: targetDate,
    position: KhatmPosition(
      currentSurah: currentSurah,
      completedAyah: completedAyah,
      completedJuz: completedJuz,
      completedPages: completedPages,
    ),
    status: KhatmStatus.values.byName(status),
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension KhatmReadingRecordMapper on KhatmReadingRecordRow {
  KhatmReadingRecord toEntity() => KhatmReadingRecord(
    id: id,
    journeyId: journeyId,
    position: KhatmPosition(
      currentSurah: currentSurah,
      completedAyah: completedAyah,
      completedJuz: completedJuz,
      completedPages: completedPages,
    ),
    readingDate: readingDate,
    createdAt: createdAt,
  );
}
