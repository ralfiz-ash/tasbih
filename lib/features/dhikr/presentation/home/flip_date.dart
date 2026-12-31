import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/time/current_date_provider.dart';
import '../../../../core/widgets/flip_switcher.dart';
import '../../../../core/widgets/hijri_date_text.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// Today's Hijri date, which flips to the Gregorian date when tapped.
class FlipDate extends ConsumerStatefulWidget {
  const FlipDate({super.key});

  @override
  ConsumerState<FlipDate> createState() => _FlipDateState();
}

class _FlipDateState extends ConsumerState<FlipDate> {
  bool _showHijri = true;

  /// For example `28 Dec 2026`, with the digits of the app's language.
  String _gregorian(BuildContext context) {
    final date = ref.watch(currentDateProvider);
    final language = Localizations.localeOf(context).languageCode;
    String digits(int number, String pattern) =>
        NumberFormat(pattern, language == 'ar' ? 'ar_EG' : 'en').format(number);
    final month = DateFormat.MMM(language)
        .format(DateTime.utc(date.year, date.month, date.day));
    return '${digits(date.day, '00')} $month ${digits(date.year, '0000')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = AppColors.of(context).progressEnd;
    final style = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: color, fontWeight: FontWeight.w700);

    return Semantics(
      button: true,
      onTapHint: _showHijri ? l10n.showGregorianDate : l10n.showHijriDate,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _showHijri = !_showHijri),
        // Makes the small label easier to hit.
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: FlipSwitcher(
            alignment: AlignmentDirectional.centerStart,
            child: DecoratedBox(
              key: ValueKey(_showHijri),
              decoration: ShapeDecoration(
                shape: StadiumBorder(
                  side: BorderSide(color: color, width: 1.5),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: _showHijri
                          ? HijriDateText(style: style)
                          : Text(_gregorian(context), style: style),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.swap_vert, size: 14, color: color),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
