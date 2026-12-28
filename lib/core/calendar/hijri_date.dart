import 'hijri_calendar_exception.dart';

/// A day in the Hijri calendar.
///
/// Whether day 30 exists depends on the calendar method, so only
/// HijriCalendarService can confirm it.
class HijriDate {
  /// Throws [InvalidHijriDateException] when no calendar has this date.
  factory HijriDate(int year, int month, int day) {
    if (year < 1 || month < 1 || month > 12 || day < 1 || day > 30) {
      throw InvalidHijriDateException('$year-$month-$day');
    }
    return HijriDate._(year, month, day);
  }

  const HijriDate._(this.year, this.month, this.day);

  static const englishMonthNames = [
    'Muharram',
    'Safar',
    'Rabi al-Awwal',
    'Rabi al-Thani',
    'Jumada al-Ula',
    'Jumada al-Akhirah',
    'Rajab',
    'Shaban',
    'Ramadan',
    'Shawwal',
    'Dhu al-Qadah',
    'Dhu al-Hijjah',
  ];

  static const arabicMonthNames = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  final int year;

  /// From Muharram (1) to Dhu al-Hijjah (12).
  final int month;
  final int day;

  String get englishMonthName => englishMonthNames[month - 1];
  String get arabicMonthName => arabicMonthNames[month - 1];

  /// For example `19 Rajab 1448 AH`.
  String get formattedEnglish => '$day $englishMonthName $year AH';

  /// For example `١٩ رجب ١٤٤٨ هـ`.
  String get formattedArabic =>
      '${toArabicDigits(day)} $arabicMonthName ${toArabicDigits(year)} هـ';

  static String toArabicDigits(int number) => String.fromCharCodes(
    '$number'.codeUnits.map((digit) => digit - 0x30 + 0x0660),
  );

  @override
  bool operator ==(Object other) =>
      other is HijriDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => formattedEnglish;
}
