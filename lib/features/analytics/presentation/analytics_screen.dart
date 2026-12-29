import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/number_format.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/load_error.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/dhikr_summary.dart';
import 'analytics_providers.dart';
import 'segmented_gauge.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).navAnalytics)),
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
                child: _TodayCard(summary: value),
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

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.summary});

  final DhikrSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final progress = summary.goalProgress;
    final (number, label) = progress == null
        ? (summary.today, l10n.analyticsCounted)
        : progress.isComplete
        ? (progress.goal, l10n.completed)
        : (progress.remaining, l10n.analyticsRemaining);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.analyticsToday,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceL),
            MergeSemantics(
              child: SegmentedGauge(
                fraction: progress?.fraction ?? 0,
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
                    Text(
                      formatCount(context, number),
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      label,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (progress == null) ...[
              const SizedBox(height: AppDimensions.spaceM),
              Text(
                l10n.analyticsNoGoals,
                style: theme.textTheme.bodyMedium?.copyWith(color: muted),
              ),
            ],
            const SizedBox(height: AppDimensions.spaceL),
            IntrinsicHeight(
              child: Row(
                children: [
                  _Stat(
                    icon: Icons.wb_sunny_outlined,
                    color: colors.progressEnd,
                    label: l10n.today,
                    count: summary.today,
                  ),
                  const VerticalDivider(),
                  _Stat(
                    icon: Icons.date_range,
                    color: theme.colorScheme.primary,
                    label: l10n.analyticsWeek,
                    count: summary.lastWeek,
                  ),
                  const VerticalDivider(),
                  _Stat(
                    icon: Icons.calendar_month,
                    color: const Color(0xFF4FA87A),
                    label: l10n.analyticsMonth,
                    count: summary.lastMonth,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.icon,
    required this.color,
    required this.label,
    required this.count,
  });

  final IconData icon;
  final Color color;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: MergeSemantics(
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatCount(context, count),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
