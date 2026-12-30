import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/dhikr_counter_overview.dart';
import '../../domain/goal_progress.dart';

/// Today's and the overall count side by side, with progress where a goal is
/// set.
class CountTotals extends StatelessWidget {
  const CountTotals({required this.overview, super.key});

  final DhikrCounterOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // Limited, because the counts are always visible and must leave space for
    // the dhikr itself.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceM,
            vertical: 12,
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _Total(
                    label: l10n.today,
                    count: overview.todayCount,
                    progress: overview.dailyProgress,
                  ),
                ),
                const VerticalDivider(width: AppDimensions.spaceL),
                Expanded(
                  child: _Total(
                    label: l10n.overall,
                    count: overview.counter.totalCount,
                    progress: overview.overallProgress,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({
    required this.label,
    required this.count,
    required this.progress,
  });

  final String label;
  final int count;
  final GoalProgress? progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final progress = this.progress;

    return MergeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: muted,
                ),
              ),
              const SizedBox(width: 6),
              if (progress != null)
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerEnd,
                    child: progress.exceeded > 0
                        ? Text(
                            l10n.exceeded(
                              formatCount(context, progress.exceeded),
                            ),
                            semanticsLabel:
                                '${l10n.completed}, '
                                '${l10n.exceeded(formatCount(context, progress.exceeded))}',
                            maxLines: 1,
                            style: muted?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          )
                        : Text(
                            progress.isComplete
                                ? l10n.completed
                                : l10n.percentValue(
                                    formatCount(context, progress.percent),
                                  ),
                            maxLines: 1,
                            style: muted,
                          ),
                  ),
                ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              progress == null
                  ? formatCount(context, count)
                  : l10n.countOfGoal(
                      formatCount(
                        context,
                        progress.isComplete ? progress.goal : progress.count,
                      ),
                      formatCount(context, progress.goal),
                    ),
              maxLines: 1,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (progress != null) ...[
            const SizedBox(height: 4),
            ExcludeSemantics(child: _Bar(progress.fraction, colors)),
          ],
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar(this.fraction, this.colors);

  final double fraction;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      width: double.infinity,
      decoration: ShapeDecoration(
        color: colors.track,
        shape: const StadiumBorder(),
      ),
      child: FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: fraction,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.centerStart,
              end: AlignmentDirectional.centerEnd,
              colors: [colors.progressStart, colors.progressEnd],
            ),
            shape: const StadiumBorder(),
          ),
        ),
      ),
    );
  }
}
