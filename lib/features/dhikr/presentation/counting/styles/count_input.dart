import 'package:material_ui/material_ui.dart';

import '../../../../../core/localization/number_format.dart';
import '../../../../../core/theme/app_dimensions.dart';
import '../../../../../l10n/generated/app_localizations.dart';
import '../../../domain/counting_style.dart';
import '../../../domain/goal_progress.dart';
import 'bead_input.dart';
import 'ring_input.dart';
import 'slide_input.dart';
import 'surface_input.dart';
import 'swipe_input.dart';

/// The control for counting, in the selected style.
///
/// Fits into the height it is given. Every style counts once for each gesture.
/// For screen readers all of them are a single button that reads the count.
class CountInput extends StatelessWidget {
  const CountInput({
    required this.style,
    required this.count,
    required this.label,
    required this.progress,
    required this.onCount,
    super.key,
  });

  final CountingStyle style;
  final int count;

  /// What [count] refers to, such as "Today".
  final String label;

  /// Null when no goal is set.
  final GoalProgress? progress;

  final VoidCallback onCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final display = CountDisplay(count: count, label: label);

    return Semantics(
      button: true,
      label: l10n.countAction,
      value: '$label ${formatCount(context, count)}',
      onTap: onCount,
      excludeSemantics: true,
      child: switch (style) {
        CountingStyle.ring => RingInput(
          fraction: progress?.fraction ?? 0,
          onCount: onCount,
          child: display,
        ),
        CountingStyle.surface => SurfaceInput(
          hint: l10n.tapToCount,
          onCount: onCount,
          child: display,
        ),
        CountingStyle.slide => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: FittedBox(fit: BoxFit.scaleDown, child: display),
            ),
            const SizedBox(height: AppDimensions.spaceM),
            SlideInput(hint: l10n.slideToCount, onCount: onCount),
          ],
        ),
        CountingStyle.beads => BeadInput(
          count: count,
          onCount: onCount,
          child: Column(children: [display, Text(l10n.pullToCount)]),
        ),
        CountingStyle.swipe => SwipeInput(
          hint: l10n.swipeToCount,
          onCount: onCount,
          child: display,
        ),
      },
    );
  }
}

class CountDisplay extends StatelessWidget {
  const CountDisplay({required this.count, required this.label, super.key});

  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Shrinks very large numbers instead of cutting them off.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            formatCount(context, count),
            style: theme.textTheme.displayLarge?.copyWith(
              fontWeight: FontWeight.w700,
              // Keeps the digits from moving sideways while counting.
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Text(
          label,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
