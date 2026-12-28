import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/calendar/calendar_preferences.dart';
import 'package:tasbih/core/calendar/hijri_calendar_exception.dart';
import 'package:tasbih/core/calendar/hijri_calendar_formatter.dart';
import 'package:tasbih/core/calendar/hijri_calendar_service.dart';
import 'package:tasbih/core/calendar/hijri_calendar_type.dart';
import 'package:tasbih/core/calendar/hijri_date.dart';
import 'package:tasbih/core/time/local_date.dart';

import 'reference_umm_al_qura.dart';

void main() {
  final ummAlQura = HijriCalendarService(const CalendarPreferences());
  final civil = HijriCalendarService(
    const CalendarPreferences(calendarType: HijriCalendarType.civil),
  );

  group('Umm al-Qura', () {
    test('matches the reference for every month of 1421 to 1450', () {
      for (final MapEntry(key: year, value: (start, lengths))
          in referenceUmmAlQura.entries) {
        var date = LocalDate.parse(start);
        for (var month = 1; month <= 12; month++) {
          final length = lengths[month - 1] == 'L' ? 30 : 29;
          expect(ummAlQura.daysInMonth(year, month), length);
          expect(ummAlQura.toHijri(date), HijriDate(year, month, 1));
          final last = date.addDays(length - 1);
          expect(ummAlQura.toHijri(last), HijriDate(year, month, length));
          expect(ummAlQura.toGregorian(HijriDate(year, month, 1)), date);
          date = date.addDays(length);
        }
        expect(ummAlQura.toHijri(date), HijriDate(year + 1, 1, 1));
      }
    });

    test('converts known dates', () {
      for (final (gregorian, hijri) in [
        ('2024-03-11', HijriDate(1445, 9, 1)), // Ramadan
        ('2024-07-07', HijriDate(1446, 1, 1)), // New year
        ('2025-03-30', HijriDate(1446, 10, 1)), // Eid al-Fitr
        ('2026-02-18', HijriDate(1447, 9, 1)), // Ramadan
      ]) {
        expect(ummAlQura.toHijri(LocalDate.parse(gregorian)), hijri);
      }
    });

    test('identifies leap years', () {
      expect(ummAlQura.daysInYear(1443), 355);
      expect(ummAlQura.isLeapYear(1443), isTrue);
      // A leap year in the civil calendar only.
      expect(ummAlQura.isLeapYear(1445), isFalse);
      expect(civil.isLeapYear(1445), isTrue);
      // Earlier years in the package's table contain mistakes.
      for (var year = 1421; year <= 1500; year++) {
        expect(ummAlQura.daysInYear(year), anyOf(354, 355), reason: '$year');
      }
    });

    test('reports dates outside its table', () {
      expect(ummAlQura.toHijri(LocalDate(1937, 3, 14)), HijriDate(1356, 1, 1));
      expect(ummAlQura.toHijri(LocalDate(2077, 11, 16)).year, 1500);
      for (final date in [LocalDate(1937, 3, 13), LocalDate(2077, 11, 17)]) {
        expect(
          () => ummAlQura.toHijri(date),
          throwsA(isA<HijriDateOutOfRangeException>()),
        );
      }
      for (final year in [1355, 1501]) {
        expect(
          () => ummAlQura.toGregorian(HijriDate(year, 1, 1)),
          throwsA(isA<HijriDateOutOfRangeException>()),
        );
      }
    });
  });

  group('Civil', () {
    test('has 11 leap years in every 30-year cycle', () {
      expect(
        [
          for (var year = 1; year <= 30; year++)
            if (civil.isLeapYear(year)) year,
        ],
        [2, 5, 7, 10, 13, 16, 18, 21, 24, 26, 29],
      );
      expect(civil.daysInMonth(1445, 12), 30);
      expect(civil.daysInMonth(1446, 12), 29);
    });

    test('is continuous and reversible across 40 years', () {
      var date = LocalDate(2000, 1, 1);
      var previous = civil.toHijri(date);
      while (date.year < 2040) {
        expect(civil.toGregorian(previous), date);
        date = date.addDays(1);
        final next = civil.toHijri(date);
        final sameMonth =
            next.day == previous.day + 1 && next.month == previous.month;
        final newMonth =
            next.day == 1 &&
            previous.day == civil.daysInMonth(previous.year, previous.month);
        expect(sameMonth || newMonth, isTrue, reason: '$date');
        previous = next;
      }
    });

    test('starts on 16 July 622 in the Julian calendar', () {
      // 19 July 622 in the Gregorian calendar.
      expect(civil.toHijri(LocalDate(622, 7, 19)), HijriDate(1, 1, 1));
      expect(
        () => civil.toHijri(LocalDate(622, 7, 18)),
        throwsA(isA<HijriDateOutOfRangeException>()),
      );
    });

    test('can differ from Umm al-Qura by a day', () {
      final date = LocalDate(2024, 7, 7);
      expect(ummAlQura.toHijri(date), HijriDate(1446, 1, 1));
      expect(civil.toHijri(date), HijriDate(1445, 12, 30));
    });
  });

  group('adjustment', () {
    HijriCalendarService adjusted(int days) =>
        HijriCalendarService(CalendarPreferences(adjustmentDays: days));

    test('moves the date in both directions across a year boundary', () {
      final newYear = LocalDate(2024, 7, 7);
      expect(adjusted(1).toHijri(newYear), HijriDate(1446, 1, 2));
      expect(adjusted(-1).toHijri(newYear), HijriDate(1445, 12, 30));
    });

    test('is reversed by toGregorian', () {
      final date = LocalDate(2026, 12, 28);
      for (final days in [-2, -1, 1, 2]) {
        final service = adjusted(days);
        expect(service.toGregorian(service.toHijri(date)), date);
      }
    });
  });

  test('uses the local day of a moment', () {
    final lateEvening = DateTime(2026, 12, 28, 23, 59);
    expect(ummAlQura.at(lateEvening), HijriDate(1448, 7, 19));
    expect(ummAlQura.at(lateEvening.toUtc()), HijriDate(1448, 7, 19));
  });

  test('rejects dates that do not exist', () {
    for (final (year, month, day) in [
      (1448, 0, 1),
      (1448, 13, 1),
      (1448, 1, 0),
      (1448, 1, 31),
      (0, 1, 1),
    ]) {
      expect(
        () => HijriDate(year, month, day),
        throwsA(isA<InvalidHijriDateException>()),
      );
    }
    // Both months have 29 days.
    expect(
      () => ummAlQura.toGregorian(HijriDate(1448, 1, 30)),
      throwsA(isA<InvalidHijriDateException>()),
    );
    expect(
      () => civil.toGregorian(HijriDate(1448, 2, 30)),
      throwsA(isA<InvalidHijriDateException>()),
    );
  });

  group('formatting', () {
    final date = HijriDate(1448, 7, 19);

    test('uses English and Arabic names and digits', () {
      expect(date.englishMonthName, 'Rajab');
      expect(date.arabicMonthName, 'رجب');
      expect(date.formattedEnglish, '19 Rajab 1448 AH');
      expect(date.formattedArabic, '١٩ رجب ١٤٤٨ هـ');
      expect(HijriDate.englishMonthNames.toSet(), hasLength(12));
      expect(HijriDate.arabicMonthNames.toSet(), hasLength(12));
      expect(HijriDate(1448, 9, 1).englishMonthName, 'Ramadan');
      expect(HijriDate(1448, 9, 1).arabicMonthName, 'رمضان');
    });

    test('follows the language and month-name preference', () {
      const english = HijriCalendarFormatter(languageCode: 'en');
      const arabic = HijriCalendarFormatter(languageCode: 'ar');
      const mixed = HijriCalendarFormatter(
        languageCode: 'en',
        useArabicMonthNames: true,
      );
      expect(english.format(date), '19 Rajab 1448 AH');
      expect(english.formatMonth(date), 'Rajab 1448 AH');
      expect(arabic.format(date), '١٩ رجب ١٤٤٨ هـ');
      expect(arabic.formatMonth(date), 'رجب ١٤٤٨ هـ');
      expect(mixed.monthName(7), 'رجب');
      expect(mixed.format(date), '19 \u2068رجب\u2069 1448 AH');
    });
  });
}
