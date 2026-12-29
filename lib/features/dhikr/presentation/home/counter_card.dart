import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/dhikr_counter.dart';
import '../../domain/dhikr_counter_overview.dart';
import '../../domain/goal_progress.dart';
import '../counter_actions.dart';
import '../progress_ring.dart';

/// A counter in the list: today's count in a ring, its texts and its totals.
class CounterCard extends StatelessWidget {
  const CounterCard({required this.overview, super.key});

  final DhikrCounterOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final counter = overview.counter;
    final arabicText = counter.arabicText;
    final daily = overview.dailyProgress;
    final overall = overview.overallProgress;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.counter(counter.id)),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 4, 14),
          child: Row(
            children: [
              _TodayRing(count: overview.todayCount, progress: daily),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      counterTitle(l10n, counter),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: counter.isUnnamed
                            ? theme.colorScheme.onSurfaceVariant
                            : null,
                      ),
                    ),
                    if (arabicText != null)
                      Text(
                        arabicText,
                        textDirection: TextDirection.rtl,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: arabicTextStyle(theme.textTheme.titleLarge),
                      )
                    else if (counter.isUnnamed)
                      Text(
                        l10n.startedAt(_startDate(context, counter)),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    const SizedBox(height: AppDimensions.spaceS),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (daily != null)
                          _GoalPill(
                            icon: Icons.today,
                            label: l10n.today,
                            // The ring beside it says "Today" already.
                            showLabel: false,
                            progress: daily,
                          ),
                        if (overall != null)
                          _GoalPill(
                            icon: Icons.flag_outlined,
                            label: l10n.overall,
                            progress: overall,
                          )
                        else
                          _Pill(
                            icon: Icons.all_inclusive,
                            text:
                                '${l10n.overall} '
                                '${formatCount(context, counter.totalCount)}',
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<VoidCallback>(
                tooltip: l10n.options,
                iconColor: theme.colorScheme.onSurfaceVariant,
                onSelected: (action) => action(),
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: () =>
                        context.push(AppRoutes.editCounter(counter.id)),
                    child: Text(l10n.edit),
                  ),
                  PopupMenuItem(
                    value: () => confirmDelete(context, counter),
                    child: Text(
                      l10n.delete,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _startDate(BuildContext context, DhikrCounter counter) =>
      DateFormat.MMMd(Localizations.localeOf(context).languageCode)
          .add_jm()
          .format(counter.createdAt.toLocal());
}

/// Today's count, inside the progress of the daily goal when there is one.
class _TodayRing extends StatelessWidget {
  const _TodayRing({required this.count, required this.progress});

  final int count;
  final GoalProgress? progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return MergeSemantics(
      child: SizedBox.square(
        dimension: 64,
        child: ProgressRing(
          fraction: progress?.fraction ?? 0,
          width: 6,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  Text(
                    formatCount(context, count),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    l10n.today,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Progress such as "Overall 64 / 100", or "Overall 100 / 100 +5 extra".
class _GoalPill extends StatelessWidget {
  const _GoalPill({
    required this.icon,
    required this.label,
    required this.progress,
    this.showLabel = true,
  });

  final IconData icon;
  final String label;
  final bool showLabel;
  final GoalProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final done = progress.isComplete;
    final numbers = l10n.countOfGoal(
      formatCount(context, done ? progress.goal : progress.count),
      formatCount(context, progress.goal),
    );
    final extra = progress.exceeded > 0
        ? ' ${l10n.exceeded(formatCount(context, progress.exceeded))}'
        : '';

    return _Pill(
      icon: done ? Icons.check_circle : icon,
      text: showLabel ? '$label $numbers$extra' : '$numbers$extra',
      semanticLabel:
          '$label $numbers$extra${done ? ', ${l10n.completed}' : ''}',
      highlighted: done,
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.icon,
    required this.text,
    this.semanticLabel,
    this.highlighted = false,
  });

  final IconData icon;
  final String text;
  final String? semanticLabel;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: highlighted
            ? colors.progressStart.withValues(alpha: 0.22)
            : theme.scaffoldBackgroundColor,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: highlighted
                  ? colors.progressEnd
                  : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                text,
                semanticsLabel: semanticLabel,
                style: theme.textTheme.labelMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
