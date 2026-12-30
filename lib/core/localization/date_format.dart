import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../time/local_date.dart';

/// Formats [date] in the app's language, such as `Mon, Dec 28, 2026`.
String formatDate(BuildContext context, LocalDate date) =>
    DateFormat.yMMMEd(Localizations.localeOf(context).languageCode)
    // UTC, because some local days do not start at midnight.
    .format(DateTime.utc(date.year, date.month, date.day));
