import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/dhikr_history.dart';
import '../counter_actions.dart';
import 'trend_line.dart';

/// One dhikr on a day, compared with the days before.
class DhikrHistoryTile extends StatelessWidget {
  const DhikrHistoryTile({required this.entry, super.key});

  final DhikrDayEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = scheme.onSurfaceVariant;

    return Card(
      child: MergeSemantics(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      counterTitle(l10n, entry.counter),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(color: muted),
                    ),
                  ),
                  if (entry.dailyProgress?.isComplete ?? false)
                    Container(
                      margin: const EdgeInsetsDirectional.only(start: 4),
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: scheme.primary.withValues(alpha: 0.12),
                      ),
                      child: Icon(
                        Icons.check,
                        size: 14,
                        color: scheme.primary,
                        semanticLabel: l10n.completed,
                      ),
                    ),
                ],
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  formatCount(context, entry.count),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(switch (entry.changePercent) {
                null => l10n.historyNoComparison,
                final change => l10n.historyComparison(
                  _signed(context, change),
                ),
              }, style: theme.textTheme.bodySmall?.copyWith(color: muted)),
              const Spacer(),
              const SizedBox(height: 12),
              TrendLine(
                values: entry.hasPreviousCounts
                    ? [...entry.previousCounts, entry.count]
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _signed(BuildContext context, int percent) {
    final sign = percent > 0
        ? '+'
        : percent < 0
        ? '−'
        : '';
    final value = AppLocalizations.of(context)
        .percentValue(formatCount(context, percent.abs()));
    // Isolated, because the sign belongs before the number in Arabic too.
    return '\u2066$sign$value\u2069';
  }
}
