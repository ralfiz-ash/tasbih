import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/features/khatm/domain/khatm_plan.dart';
import 'package:tasbih/features/khatm/domain/khatm_position.dart';
import 'package:tasbih/features/khatm/domain/khatm_reading_entry.dart';
import 'package:tasbih/features/khatm/domain/khatm_reading_record.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';

import '../../helpers/test_quran.dart';

void main() {
  final start = LocalDate(2027, 2, 8);

  int ayahs(double pages) => testQuran.ayahsForPages(pages);

  KhatmPlan plan({
    int day = 1,
    int days = 30,
    double before = 0,
    double? read,
  }) => KhatmPlan.on(
    start.addDays(day - 1),
    startDate: start,
    targetDate: start.addDays(days - 1),
    ayahsBeforeToday: ayahs(before),
    ayahsRead: ayahs(read ?? before),
    content: testQuran,
  );

  test('counts both the first and the last day', () {
    expect(daysInclusive(start, start), 1);
    expect(daysInclusive(start, start.addDays(29)), 30);
    // Across a daylight saving change and a leap day.
    expect(daysInclusive(LocalDate(2028, 2, 1), LocalDate(2028, 4, 1)), 61);
  });

  test('spreads the pages of the edition over the days', () {
    final first = plan();
    expect((first.totalPages, first.daysLeft), (604, 30));
    // 604 / 30 = 20.1, rounded up so that the plan ends in time.
    expect(first.dailyPages, 21);
    expect(first.goalAyahs, testQuran.firstOfPage(22));
    expect(first.percent, 0);
    expect(first.expectedFinish, isNull);
  });

  test('the portion does not change while it is being read', () {
    final half = plan(read: 10);
    expect(half.dailyPages, 21);
    expect(half.pagesReadToday, closeTo(10, 1e-9));
    expect(half.isTodayDone, isFalse);
    expect(plan(read: 21).isTodayDone, isTrue);
    // The next day spreads what is left.
    expect(plan(day: 2, before: 21).dailyPages, 21);
    expect(plan(day: 2, before: 100).dailyPages, 18);
  });

  test('a journey of one day needs everything today', () {
    final day = plan(days: 1);
    expect((day.daysLeft, day.dailyPages), (1, 604));
    expect(day.goalAyahs, 6236);
    expect(day.pace, KhatmPace.onTrack);
  });

  test('on the last day everything left is due', () {
    final last = plan(day: 30, before: 594);
    expect((last.daysLeft, last.dailyPages), (1, 10));
    expect(last.goalAyahs, 6236);
  });

  test('compares progress with an even distribution', () {
    expect(plan(day: 0).pace, KhatmPace.notStarted);
    expect(plan(day: 0).daysLeft, 30);
    expect(plan().pace, KhatmPace.onTrack);
    expect(plan(read: 25).pace, KhatmPace.ahead);
    expect(plan(day: 11, before: 100).pace, KhatmPace.behind);
    expect(plan(day: 11, before: 202).pace, KhatmPace.onTrack);
    expect(plan(day: 11, before: 230).pace, KhatmPace.ahead);
    final late = plan(day: 31, before: 500);
    expect(late.pace, KhatmPace.overdue);
    expect((late.daysLeft, late.dailyPages), (1, 104));
  });

  test('estimates the end from the pace so far', () {
    // A tenth in 10 finished days, so 90 days remain, and today is the first.
    expect(plan(day: 11, before: 60.4).expectedFinish, start.addDays(99));
    expect(plan(day: 10, before: 604).expectedFinish, start.addDays(9));
    expect(plan(day: 100, before: 0.2).expectedFinish, isNull);
  });

  test('a day without reading yet does not delay the end', () {
    // As planned for three days, and nothing read on the fourth.
    final morning = plan(day: 4, before: 60.4);
    expect(morning.pace, KhatmPace.onTrack);
    expect(morning.expectedFinish, start.addDays(29));
    // A day that was missed does.
    expect(
      plan(day: 5, before: 60.4).expectedFinish! > start.addDays(29),
      isTrue,
    );
  });

  test('the first day has an estimate once its portion is read', () {
    expect(plan(read: 10).expectedFinish, isNull);
    expect(plan(read: 21).expectedFinish, start.addDays(28));
    // Without a finished day of reading, today is all there is.
    expect(plan(day: 3, read: 30.2).expectedFinish, start.addDays(59));
  });

  test('reading more never moves the end later', () {
    for (final (day, before) in [
      (2, 5.0),
      (4, 60.4),
      (4, 100.0),
      (20, 200.0),
    ]) {
      var last = plan(day: day, before: before).expectedFinish!;
      for (var read = before; read <= 604; read += 7) {
        final next = plan(day: day, before: before, read: read).expectedFinish!;
        expect(next > last, isFalse, reason: 'day $day, $read pages');
        last = next;
      }
    }
  });

  test('on track in the morning never shows an end after the target', () {
    for (var day = 2; day <= 30; day++) {
      for (var before = 12.0; before < 604; before += 11) {
        final p = plan(day: day, before: before);
        final late = p.expectedFinish! > start.addDays(29);
        expect(late, p.pace == KhatmPace.behind, reason: 'day $day, $before');
      }
    }
  });

  test('shows 100% only when everything was read', () {
    final almost = KhatmPlan.on(
      start,
      startDate: start,
      targetDate: start,
      ayahsBeforeToday: 0,
      ayahsRead: 6235,
      content: testQuran,
    );
    expect(almost.percent, 99);
    expect(almost.isFinished, isFalse);
    expect(plan(read: 604).percent, 100);
  });

  test('a position keeps the ayah and derives pages and juz', () {
    final position = positionAfter(testQuran, const AyahRef(2, 141));
    expect(
      position,
      const KhatmPosition(
        currentSurah: 2,
        completedAyah: 141,
        completedJuz: 1,
        completedPages: 21,
      ),
    );
    expect(position.ayahsIn(testQuran), 148);
    expect(KhatmPosition.start.ayahsIn(testQuran), 0);
  });

  test('each reading starts after the one before', () {
    KhatmReadingRecord record(int id, AyahRef upTo) => KhatmReadingRecord(
      id: id,
      journeyId: 1,
      position: positionAfter(testQuran, upTo),
      readingDate: start,
      createdAt: DateTime.utc(2027),
    );
    final entries = KhatmReadingEntry.listOf([
      record(1, const AyahRef(1, 7)),
      record(2, const AyahRef(2, 141)),
      record(3, const AyahRef(2, 20)), // Behind the progress.
      record(4, const AyahRef(3, 1)),
    ], testQuran);

    expect(entries.map((e) => (e.from, e.to, e.ayahs)), const [
      (AyahRef(1, 1), AyahRef(1, 7), 7),
      (AyahRef(2, 1), AyahRef(2, 141), 141),
      (AyahRef(2, 142), AyahRef(3, 1), 146),
    ]);
    expect(entries.first.pages, 1);
  });
}
