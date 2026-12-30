import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/localization/quantity_format.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/time/local_date.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/khatm_overview.dart';

/// Pages read on each of the last seven days.
class WeekChart extends StatelessWidget {
  const WeekChart({required this.khatm, required this.today, super.key});

  static const _barHeight = 72.0;

  final KhatmOverview khatm;
  final LocalDate today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final weekday = DateFormat.E(Localizations.localeOf(context).languageCode);
    final days = [
      for (var i = 6; i >= 0; i--)
        (date: today.addDays(-i), pages: khatm.pagesOn(today.addDays(-i))),
    ];
    // The daily portion is the scale, so a full bar means a full day.
    final highest = days.fold(
      khatm.plan.dailyPages.toDouble(),
      (max, day) => day.pages > max ? day.pages : max,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (:date, :pages) in days)
              Expanded(
                child: Semantics(
                  label: l10n.khatmAmountOnDate(
                    formatDate(context, date),
                    formatPages(context, pages),
                  ),
                  excludeSemantics: true,
                  child: Column(
                    children: [
                      Container(
                        width: 14,
                        height: _barHeight,
                        alignment: Alignment.bottomCenter,
                        decoration: BoxDecoration(
                          color: colors.track,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Container(
                          height: pages <= 0 || highest <= 0
                              ? 0
                              // A short reading stays visible.
                              : (_barHeight * pages / highest).clamp(
                                  14.0,
                                  _barHeight,
                                ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                colors.progressStart,
                                colors.progressEnd,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        // Seven names must fit beside each other.
                        child: Text(
                          textScaler: MediaQuery.textScalerOf(context)
                              .clamp(maxScaleFactor: 1.2),
                          weekday.format(
                            DateTime.utc(date.year, date.month, date.day),
                          ),
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: date == today ? FontWeight.w800 : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
