import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/features/khatm/domain/khatm_journey.dart';
import 'package:tasbih/features/khatm/domain/khatm_overview.dart';
import 'package:tasbih/features/khatm/domain/khatm_plan.dart';
import 'package:tasbih/features/khatm/domain/khatm_position.dart';
import 'package:tasbih/features/khatm/domain/manage_khatm_journeys.dart';
import 'package:tasbih/features/khatm/domain/record_khatm_reading.dart';
import 'package:tasbih/features/khatm/khatm_providers.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/quran_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_quran.dart';

void main() {
  late ProviderContainer container;
  late ManageKhatmJourneys manage;

  setUp(() {
    container = createContainer();
    manage = container.read(manageKhatmJourneysProvider);
  });

  Future<KhatmJourneyIssue?> start({
    String title = 'Khatm',
    int startsIn = 0,
    int days = 30,
  }) => manage.start(
    title: title,
    startDate: testToday.addDays(startsIn),
    targetDate: testToday.addDays(startsIn + days - 1),
    today: testToday,
  );

  Future<List<KhatmJourney>> journeys() =>
      container.read(khatmJourneyRepositoryProvider).watchAll().first;

  Future<KhatmJourney> newest() async => (await journeys()).first;

  Future<RecordReadingResult> record(AyahRef upTo, {int day = 0}) async =>
      container.read(recordKhatmReadingProvider)(
        journeyId: (await newest()).id,
        upTo: upTo,
        content: testQuran,
        today: testToday.addDays(day),
      );

  Future<int> readingCount() async =>
      (await container
              .read(khatmReadingRecordRepositoryProvider)
              .watchAll()
              .first)
          .length;

  group('starting', () {
    test('saves an active journey without progress', () async {
      expect(await start(title: ' Ramadan '), isNull);
      final journey = await newest();
      expect(journey.title, 'Ramadan');
      expect(journey.status, KhatmStatus.active);
      expect(journey.position, KhatmPosition.start);
      expect(journey.targetDate, testToday.addDays(29));
    });

    test('may start and end today', () async {
      expect(await start(days: 1), isNull);
    });

    test('refuses wrong dates and names', () async {
      expect(await start(days: 0), KhatmJourneyIssue.targetBeforeStart);
      expect(
        await start(startsIn: -10, days: 5),
        KhatmJourneyIssue.targetInPast,
      );
      expect(await start(title: '  '), KhatmJourneyIssue.titleMissing);
      expect(await start(title: 'a' * 201), KhatmJourneyIssue.titleTooLong);
      expect(await journeys(), isEmpty);
    });

    test('allows one active journey at a time', () async {
      await start();
      expect(await start(), KhatmJourneyIssue.anotherActive);

      final first = await newest();
      await manage.pause(first);
      expect(await start(title: 'Second'), isNull);
      expect(await manage.resume(first), KhatmJourneyIssue.anotherActive);
    });
  });

  group('recording', () {
    test('moves the journey and keeps each reading', () async {
      await start();
      expect(await record(const AyahRef(1, 7)), RecordReadingResult.saved);
      expect(
        await record(const AyahRef(2, 141), day: 1),
        RecordReadingResult.saved,
      );

      final position = (await newest()).position;
      expect((position.currentSurah, position.completedAyah), (2, 141));
      expect((position.completedPages, position.completedJuz), (21, 1));
      expect(await readingCount(), 2);
    });

    test('ignores what was already recorded', () async {
      await start();
      await record(const AyahRef(2, 20));
      expect(
        await record(const AyahRef(2, 20)),
        RecordReadingResult.alreadyRead,
      );
      expect(
        await record(const AyahRef(1, 3)),
        RecordReadingResult.alreadyRead,
      );
      expect(await readingCount(), 1);
    });

    test('a double tap records once', () async {
      await start();
      final results = await [
        record(const AyahRef(2, 20)),
        record(const AyahRef(2, 20)),
      ].wait;
      expect(results, [
        RecordReadingResult.saved,
        RecordReadingResult.alreadyRead,
      ]);
      expect(await readingCount(), 1);
    });

    test('needs a journey that is active and has started', () async {
      await start(startsIn: 3);
      expect(await record(const AyahRef(1, 7)), RecordReadingResult.notActive);
      expect(
        await record(const AyahRef(1, 7), day: 3),
        RecordReadingResult.saved,
      );
      await manage.pause(await newest());
      expect(
        await record(const AyahRef(2, 7), day: 3),
        RecordReadingResult.notActive,
      );
      expect(await readingCount(), 1);
    });

    test('stays in order after travelling to an earlier day', () async {
      await start(startsIn: -5);
      await record(const AyahRef(2, 20));
      await record(const AyahRef(2, 40), day: -1);
      expect((await newest()).position.completedAyah, 40);
    });

    test('the last reading can be undone', () async {
      await start();
      await record(const AyahRef(1, 7));
      final before = await newest();
      await record(const AyahRef(5, 7));

      final readings = container.read(khatmReadingRecordRepositoryProvider);
      await readings.removeLatest(before.id);
      expect((await newest()).position, before.position);
      await readings.removeLatest(before.id);
      expect((await newest()).position, KhatmPosition.start);
      await expectLater(
        readings.removeLatest(before.id),
        throwsA(isA<RecordNotFoundException>()),
      );
    });

    test('opening the reader or saving its place changes nothing', () async {
      await start();
      final journey = await newest();
      await container
          .read(readingPositionRepositoryProvider)
          .save(const AyahRef(50, 1));
      expect(await newest(), journey);
      expect(await readingCount(), 0);
    });
  });

  group('managing', () {
    test('pausing and resuming keep progress and history', () async {
      await start();
      await record(const AyahRef(2, 20));
      final before = await newest();

      await manage.pause(before);
      expect((await newest()).status, KhatmStatus.paused);
      expect((await newest()).position, before.position);
      expect(await readingCount(), 1);

      expect(await manage.resume(await newest()), isNull);
      expect((await newest()).status, KhatmStatus.active);
      expect((await newest()).position, before.position);
    });

    test('editing changes the dates and not the progress', () async {
      await start();
      await record(const AyahRef(2, 20));
      final journey = await newest();
      Future<KhatmJourneyIssue?> edit(int days) => manage.edit(
        journey,
        title: 'New',
        startDate: testToday,
        targetDate: testToday.addDays(days),
        today: testToday,
      );
      expect(await edit(-1), KhatmJourneyIssue.targetBeforeStart);
      expect(await edit(60), isNull);
      final edited = await newest();
      expect(edited.targetDate, testToday.addDays(60));
      expect(edited.position, journey.position);
    });

    test('reading the last ayah completes the journey', () async {
      await start();
      expect(
        await record(const AyahRef(114, 6)),
        RecordReadingResult.completed,
      );
      final done = await newest();
      expect(done.status, KhatmStatus.completed);
      expect(done.position.completedPages, 604);
      expect(done.position.completedJuz, 30);

      // It stays, with its history, beside a new one.
      expect(await start(title: 'Second'), isNull);
      expect((await journeys()).map((j) => (j.title, j.status)), [
        ('Second', KhatmStatus.active),
        ('Khatm', KhatmStatus.completed),
      ]);
      expect(await readingCount(), 1);
      await expectLater(
        container
            .read(khatmReadingRecordRepositoryProvider)
            .removeLatest(done.id),
        throwsA(isA<RecordNotFoundException>()),
      );
    });

    test('completing records everything that is left', () async {
      await start();
      await record(const AyahRef(2, 20));
      final result = await container
          .read(recordKhatmReadingProvider)
          .complete(
            journey: await newest(),
            content: testQuran,
            today: testToday,
          );
      expect(result, RecordReadingResult.completed);
      expect((await newest()).status, KhatmStatus.completed);
      expect(await readingCount(), 2);
    });
  });

  test('an overview joins the journey, its readings and today', () async {
    await start(startsIn: -1);
    await record(const AyahRef(2, 5), day: -1);
    await record(const AyahRef(2, 16));
    final readings = await container
        .read(khatmReadingRecordRepositoryProvider)
        .watchAll()
        .first;
    final overview = KhatmOverview.of(
      journey: await newest(),
      records: readings,
      content: testQuran,
      today: testToday,
    );
    expect(overview.plan.pagesRead, 3);
    expect(overview.plan.pagesReadToday, 1);
    expect(overview.pagesOn(testToday.addDays(-1)), 2);
    expect(overview.plan.pace, KhatmPace.behind);
  });
}
