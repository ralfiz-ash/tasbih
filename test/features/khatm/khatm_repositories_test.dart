import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/khatm/data/drift_khatm_journey_repository.dart';
import 'package:tasbih/features/khatm/data/drift_khatm_reading_record_repository.dart';
import 'package:tasbih/features/khatm/domain/khatm_journey.dart';
import 'package:tasbih/features/khatm/domain/khatm_position.dart';

import '../../helpers/test_database.dart';

void main() {
  late DriftKhatmJourneyRepository journeys;
  late DriftKhatmReadingRecordRepository readings;

  final start = LocalDate(2027, 2, 8);

  setUp(() {
    final db = openTestDatabase();
    final clock = TestClock();
    journeys = DriftKhatmJourneyRepository(db, clock.call);
    readings = DriftKhatmReadingRecordRepository(db, clock.call);
  });

  Future<KhatmJourney> createJourney() => journeys.create(
    title: 'Ramadan',
    startDate: start,
    targetDate: start.addDays(29),
  );

  KhatmPosition page(int pages, {int surah = 2}) => KhatmPosition(
    currentSurah: surah,
    completedAyah: 10,
    completedJuz: 0,
    completedPages: pages,
  );

  test('journeys are created, updated and filtered by status', () async {
    final journey = await createJourney();
    expect(journey.position, KhatmPosition.start);
    expect(journey.status, KhatmStatus.active);
    expect(await journeys.getById(journey.id), journey);

    final updated = await journeys.update(
      journey.copyWith(title: 'Finished', status: KhatmStatus.completed),
    );
    expect(updated.title, 'Finished');
    expect(await journeys.watchAll(status: KhatmStatus.active).first, isEmpty);
    expect(await journeys.watchAll(status: KhatmStatus.completed).first, [
      updated,
    ]);
  });

  test('a journey cannot end before it starts', () async {
    await expectLater(
      journeys.create(
        title: 'Test',
        startDate: start,
        targetDate: start.addDays(-1),
      ),
      throwsA(isA<InvalidRecordException>()),
    );
  });

  test('a journey follows its latest reading by date', () async {
    final journey = await createJourney();
    await readings.add(
      journeyId: journey.id,
      position: page(20),
      readingDate: start.addDays(1),
    );
    // A forgotten earlier reading must not move the journey back.
    await readings.add(
      journeyId: journey.id,
      position: page(8),
      readingDate: start,
    );

    expect((await journeys.getById(journey.id))?.position, page(20));
    final all = await readings.watchForJourney(journey.id).first;
    expect(all.map((r) => r.position.completedPages), [8, 20]);
  });

  test('an invalid reading changes nothing', () async {
    final journey = await createJourney();
    await expectLater(
      readings.add(
        journeyId: journey.id,
        position: page(5, surah: 115),
        readingDate: start,
      ),
      throwsA(isA<InvalidRecordException>()),
    );
    await expectLater(
      readings.add(journeyId: 99, position: page(5), readingDate: start),
      throwsA(isA<RecordNotFoundException>()),
    );
    expect(await journeys.getById(journey.id), journey);
  });

  test('a journey with readings cannot be deleted', () async {
    final unused = await createJourney();
    final used = await createJourney();
    await readings.add(
      journeyId: used.id,
      position: page(1),
      readingDate: start,
    );

    await expectLater(
      journeys.delete(used.id),
      throwsA(isA<RecordInUseException>()),
    );
    await journeys.delete(unused.id);
    expect((await journeys.watchAll().first).single.id, used.id);
  });
}
