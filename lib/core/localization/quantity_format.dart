import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/generated/app_localizations.dart';
import 'number_format.dart';

/// Such as `12` or `3.5`, for a page count whose unit follows later.
String formatPageNumber(BuildContext context, double pages) {
  final tenths = _tenths(pages);
  if (tenths % 10 == 0) return formatCount(context, tenths ~/ 10);
  final language = Localizations.localeOf(context).languageCode;
  return NumberFormat(
    '#,##0.0',
    language == 'ar' ? 'ar_EG' : language,
  ).format(tenths / 10);
}

/// Something that was read never becomes 0.
int _tenths(double pages) =>
    pages <= 0 ? 0 : (pages * 10).round().clamp(1, 1 << 31);

/// Such as `1 page` or `12 pages`. Partly read pages have one decimal.
String formatPages(BuildContext context, double pages) {
  final tenths = _tenths(pages);
  return AppLocalizations.of(context).pageUnit(
    // 100 selects the general plural form, which fractions use in both languages.
    tenths % 10 == 0 ? tenths ~/ 10 : 100,
    formatPageNumber(context, pages),
  );
}

String formatAyahs(BuildContext context, int ayahs) =>
    AppLocalizations.of(context).ayahUnit(ayahs, formatCount(context, ayahs));

String formatDays(BuildContext context, int days) =>
    AppLocalizations.of(context).dayUnit(days, formatCount(context, days));
