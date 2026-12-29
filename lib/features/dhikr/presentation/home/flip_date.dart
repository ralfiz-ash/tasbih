import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/time/current_date_provider.dart';
import '../../../../core/widgets/hijri_date_text.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// Today's Gregorian date, which flips to the Hijri date when tapped.
class FlipDate extends ConsumerStatefulWidget {
  const FlipDate({super.key});

  @override
  ConsumerState<FlipDate> createState() => _FlipDateState();
}

class _FlipDateState extends ConsumerState<FlipDate> {
  bool _showHijri = false;

  /// For example `28 12 2026`, with the digits of the app's language.
  String _gregorian(BuildContext context) {
    final date = ref.watch(currentDateProvider);
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    String digits(int number, String pattern) =>
        NumberFormat(pattern, arabic ? 'ar_EG' : 'en').format(number);
    return '${digits(date.day, '00')} ${digits(date.month, '00')} '
        '${digits(date.year, '0000')}';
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
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            // One side turns away in the first half, the other one appears in
            // the second half.
            switchInCurve: const Interval(0.5, 1, curve: Curves.easeOut),
            switchOutCurve: const Interval(0.5, 1, curve: Curves.easeOut),
            transitionBuilder: (child, animation) => AnimatedBuilder(
              animation: animation,
              builder: (context, child) => Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.004)
                  ..rotateX((1 - animation.value) * pi / 2),
                child: child,
              ),
              child: child,
            ),
            layoutBuilder: (current, previous) => Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [...previous, ?current],
            ),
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
