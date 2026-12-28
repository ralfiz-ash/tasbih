import 'hijri_date.dart';

/// Formats Hijri dates for the app's language and the user's preference.
class HijriCalendarFormatter {
  const HijriCalendarFormatter({
    required this.languageCode,
    this.useArabicMonthNames = false,
  });

  final String languageCode;

  /// Shows month names in Arabic script in other languages too.
  final bool useArabicMonthNames;

  bool get _isArabic => languageCode == 'ar';

  String monthName(int month) => _isArabic || useArabicMonthNames
      ? HijriDate.arabicMonthNames[month - 1]
      : HijriDate.englishMonthNames[month - 1];

  /// For example `19 Rajab 1448 AH`.
  String format(HijriDate date) {
    if (_isArabic) return date.formattedArabic;
    if (!useArabicMonthNames) return date.formattedEnglish;
    return '${date.day} ${_isolated(date.month)} ${date.year} AH';
  }

  /// For example `Rajab 1448 AH`.
  String formatMonth(HijriDate date) {
    if (_isArabic) {
      return '${date.arabicMonthName} ${HijriDate.toArabicDigits(date.year)} هـ';
    }
    final month = useArabicMonthNames
        ? _isolated(date.month)
        : date.englishMonthName;
    return '$month ${date.year} AH';
  }

  /// Wraps the Arabic name in Unicode isolates; without them the numbers around
  /// it would be displayed in the wrong order.
  String _isolated(int month) => '\u2068${monthName(month)}\u2069';
}
