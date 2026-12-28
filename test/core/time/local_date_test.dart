import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/core/time/local_time.dart';

void main() {
  test('uses the local calendar day, also for UTC moments', () {
    final lateEvening = DateTime(2026, 12, 28, 23, 59);
    final earlyMorning = DateTime(2026, 12, 28, 0, 1);
    for (final moment in [lateEvening, earlyMorning]) {
      expect(LocalDate.fromDateTime(moment), LocalDate(2026, 12, 28));
      expect(LocalDate.fromDateTime(moment.toUtc()), LocalDate(2026, 12, 28));
    }
  });

  test('adds days across months, leap days and daylight saving', () {
    expect(LocalDate(2028, 2, 28).addDays(1), LocalDate(2028, 2, 29));
    expect(LocalDate(2026, 12, 31).addDays(1), LocalDate(2027, 1, 1));
    expect(LocalDate(2027, 1, 1).addDays(-1), LocalDate(2026, 12, 31));
    var date = LocalDate(2026, 1, 1);
    for (var i = 0; i < 365; i++) {
      expect(date.addDays(1).epochDay, date.epochDay + 1);
      date = date.addDays(1);
    }
    expect(date, LocalDate(2027, 1, 1));
  });

  test('round-trips through sortable ISO text', () {
    final date = LocalDate(2026, 3, 9);
    expect('$date', '2026-03-09');
    expect(LocalDate.parse('$date'), date);
    expect(LocalDate(2026, 9, 30) < LocalDate(2026, 10, 1), isTrue);
  });

  test('rejects dates and times that do not exist', () {
    expect(() => LocalDate(2027, 2, 29), throwsArgumentError);
    expect(() => LocalDate(2027, 13, 1), throwsArgumentError);
    for (final text in ['2027-02-29', '2027-1-1', '', '2027-01-01T00:00']) {
      expect(() => LocalDate.parse(text), throwsFormatException);
    }
    expect(() => LocalTime(24, 0), throwsArgumentError);
    expect(LocalTime.fromMinutes(390), LocalTime(6, 30));
  });
}
