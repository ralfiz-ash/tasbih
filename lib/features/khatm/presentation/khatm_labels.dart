import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/localization/number_format.dart';
import '../../../core/localization/quantity_format.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_overview.dart';
import '../domain/khatm_plan.dart';

const _green = Color(0xFF4FA87A);

/// Whether a journey is paused, completed, or how it keeps up with its plan.
class KhatmStatusLabel extends StatelessWidget {
  const KhatmStatusLabel({required this.overview, super.key});

  final KhatmOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final journey = overview.journey;
    final (label, color) = switch (journey.status) {
      KhatmStatus.paused => (l10n.khatmPaused, scheme.onSurfaceVariant),
      KhatmStatus.completed => (l10n.completed, _green),
      KhatmStatus.active => switch (overview.plan.pace) {
        KhatmPace.notStarted => (
          l10n.khatmNotStarted(formatDate(context, journey.startDate)),
          scheme.onSurfaceVariant,
        ),
        KhatmPace.ahead => (l10n.khatmAhead, _green),
        KhatmPace.onTrack => (l10n.khatmOnTrack, _green),
        KhatmPace.behind => (
          l10n.khatmBehind,
          AppColors.of(context).progressEnd,
        ),
        KhatmPace.overdue => (l10n.khatmOverdue, scheme.error),
      },
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // The colour is only an addition; the text says the same.
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

/// The percentage of a journey in a ring.
class KhatmRing extends StatelessWidget {
  const KhatmRing({required this.plan, this.size = 64, super.key});

  final KhatmPlan plan;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percent = l10n.percentValue(formatCount(context, plan.percent));

    return Semantics(
      label: l10n.khatmPercentRead(percent),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: ProgressRing(
          fraction: plan.fraction,
          width: size / 10,
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(size / 16),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  percent,
                  style: TextStyle(
                    fontSize: size / 4,
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Such as `3.5 of 20 pages read today`.
String readTodayText(BuildContext context, KhatmPlan plan) =>
    AppLocalizations.of(context).khatmTodayAmount(
      formatPageNumber(context, plan.pagesReadToday),
      formatPages(context, plan.dailyPages.toDouble()),
    );

/// How much of today's portion is read, from 0 to 1.
double todayFraction(KhatmPlan plan) => plan.isTodayDone || plan.dailyPages <= 0
    ? 1
    : (plan.pagesReadToday / plan.dailyPages).clamp(0, 1).toDouble();

/// A heading above a card.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {this.action, super.key});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(
      start: AppDimensions.spaceS,
      top: AppDimensions.spaceM,
      bottom: AppDimensions.spaceS,
    ),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        ?action,
      ],
    ),
  );
}
