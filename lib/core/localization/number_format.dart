import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Formats [number] with the digits and separators of the app's language.
///
/// Arabic uses Arabic digits, as the Hijri dates do.
String formatCount(BuildContext context, int number) {
  final language = Localizations.localeOf(context).languageCode;
  return NumberFormat.decimalPattern(language == 'ar' ? 'ar_EG' : language)
      .format(number);
}

/// Formats [duration] in seconds with at most one decimal, such as `1.5`.
String formatSeconds(BuildContext context, Duration duration) {
  final language = Localizations.localeOf(context).languageCode;
  return NumberFormat(
    '0.#',
    language == 'ar' ? 'ar_EG' : language,
  ).format(duration.inMilliseconds / Duration.millisecondsPerSecond);
}
