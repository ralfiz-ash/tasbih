import 'package:material_ui/material_ui.dart';

import '../../../core/localization/number_format.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/goal_progress.dart';

/// Shows a goal's progress, and repetitions beyond it separately.
class GoalProgressBar extends StatelessWidget {
  const GoalProgressBar({
    required this.label,
    required this.progress,
    super.key,
  });

  final String label;
  final GoalProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final count = progress.isComplete ? progress.goal : progress.count;

    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Wraps instead of overflowing when the text is large.
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(label, style: muted),
              Text(
                l10n.countOfGoal(
                  formatCount(context, count),
                  formatCount(context, progress.goal),
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                progress.isComplete
                    ? l10n.completed
                    : l10n.percentValue(formatCount(context, progress.percent)),
                style: muted,
              ),
              if (progress.exceeded > 0)
                Text(
                  l10n.exceeded(formatCount(context, progress.exceeded)),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          ExcludeSemantics(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.fraction,
                minHeight: 8,
                color: colors.progressEnd,
                backgroundColor: colors.track,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
