import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../calendar/calendar_providers.dart';
import '../calendar/hijri_calendar_formatter.dart';

/// Today's Hijri date in the app's language.
class HijriDateText extends ConsumerWidget {
  const HijriDateText({this.style, super.key});

  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(currentHijriDateProvider).value;
    final formatter = HijriCalendarFormatter(
      languageCode: Localizations.localeOf(context).languageCode,
      useArabicMonthNames:
          ref.watch(calendarPreferencesProvider).value?.useArabicMonthNames ??
          false,
    );
    // Keeps its height while loading, and stays empty if the date is outside
    // the calendar's range.
    return Text(date == null ? '' : formatter.format(date), style: style);
  }
}
