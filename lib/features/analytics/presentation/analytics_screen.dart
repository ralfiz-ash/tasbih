import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/number_format.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/flip_switcher.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/round_icon_button.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../dhikr/domain/goal_progress.dart';
import '../domain/dhikr_summary.dart';
import 'analytics_providers.dart';
import 'segmented_gauge.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navAnalytics),
        actions: [
          RoundIconButton(
            icon: Icons.history,
            tooltip: l10n.history,
            onPressed: () => context.push(AppRoutes.history),
          ),
          const SizedBox(width: AppDimensions.spaceS),
        ],
      ),
      body: switch (ref.watch(dhikrSummaryProvider)) {
        AsyncValue(:final value?) => ListView(
          // Leaves room for the floating navigation bar.
          padding:
              const EdgeInsets.all(AppDimensions.spaceM) +
              EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: _ProgressCard(summaries: value),
              ),
            ),
          ],
        ),
        AsyncValue(hasError: true) => LoadError(
          onRetry: () => ref
            ..invalidate(activeCountersProvider)
            ..invalidate(recentRecordsProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

/// The progress of the selected range. The figures below the gauge select it.
class _ProgressCard extends StatefulWidget {
  const _ProgressCard({required this.summaries});

  final Map<SummaryRange, RangeSummary> summaries;

  @override
  State<_ProgressCard> createState() => _ProgressCardState();
}

class _ProgressCardState extends State<_ProgressCard> {
  SummaryRange _range = SummaryRange.today;
  bool _showCount = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final summary = widget.summaries[_range]!;
    final perDay = summary.progress.goal ~/ _range.days;
    final note = summary.usesDefaultGoal
        ? l10n.analyticsDefaultGoal(formatCount(context, perDay))
        : summary.leavesOutCounts
        ? l10n.analyticsOnlyGoals
        : null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.analyticsProgress,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceL),
            SegmentedGauge(
              // Draws the gauge from the start for each range.
              key: ValueKey(_range),
              fraction: summary.progress.fraction,
              child: _GaugeLabel(
                progress: summary.progress,
                rangeLabel: _label(l10n, _range),
                showCount: _showCount,
                onTap: () => setState(() => _showCount = !_showCount),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceL),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 4,
                children: [
                  for (final range in SummaryRange.values)
                    StatTile(
                      icon: switch (range) {
                        SummaryRange.today => Icons.wb_sunny_outlined,
                        SummaryRange.week => Icons.date_range,
                        SummaryRange.month => Icons.calendar_month,
                      },
                      color: switch (range) {
                        SummaryRange.today => colors.progressEnd,
                        SummaryRange.week => theme.colorScheme.primary,
                        SummaryRange.month => const Color(0xFF4FA87A),
                      },
                      label: _label(l10n, range),
                      value: formatCount(
                        context,
                        widget.summaries[range]!.total,
                      ),
                      selected: range == _range,
                      onTap: () => setState(() => _range = range),
                    ),
                ],
              ),
            ),
            if (note != null) ...[
              const SizedBox(height: AppDimensions.spaceM),
              Text(
                note,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static String _label(AppLocalizations l10n, SummaryRange range) =>
      switch (range) {
        SummaryRange.today => l10n.today,
        SummaryRange.week => l10n.analyticsWeek,
        SummaryRange.month => l10n.analyticsMonth,
      };
}

/// The percentage inside the gauge, which flips to the count when tapped.
class _GaugeLabel extends StatelessWidget {
  const _GaugeLabel({
    required this.progress,
    required this.rangeLabel,
    required this.showCount,
    required this.onTap,
  });

  final GoalProgress progress;
  final String rangeLabel;
  final bool showCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return MergeSemantics(
      child: Semantics(
        button: true,
        onTapHint: showCount ? l10n.showPercentage : l10n.showCount,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          // A fixed width, so that nothing else resizes when the text flips.
          child: SizedBox(
            width: 180,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [colors.progressStart, colors.progressEnd],
                  ).createShader,
                  child: const Icon(
                    Icons.local_fire_department,
                    size: 44,
                    color: Colors.white,
                  ),
                ),
                FlipSwitcher(
                  child: FittedBox(
                    key: ValueKey(showCount),
                    fit: BoxFit.scaleDown,
                    child: Text(
                      showCount
                          ? l10n.countOfGoal(
                              formatCount(context, progress.count),
                              formatCount(context, progress.goal),
                            )
                          : l10n.percentValue(
                              formatCount(context, progress.percent),
                            ),
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        rangeLabel,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: muted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.swap_vert, size: 18, color: muted),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
