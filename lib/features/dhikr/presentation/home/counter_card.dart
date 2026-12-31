import 'dart:math';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../../../core/widgets/progress_ring.dart';
import '../../../../core/widgets/whole_words_text.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/dhikr_counter.dart';
import '../../domain/dhikr_counter_overview.dart';
import '../../domain/goal_progress.dart';
import '../counter_actions.dart';

/// A counter in the list: today's count, its texts and its totals.
///
/// Counts are always shown in full. When they are too long for the space beside
/// the options button, they move to a row of their own.
class CounterCard extends StatelessWidget {
  const CounterCard({required this.overview, super.key});

  final DhikrCounterOverview overview;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final counter = overview.counter;
    final arabicText = counter.arabicText;
    final daily = overview.dailyProgress;
    final overall = overview.overallProgress;
    final todayFits = _TodayCount.fits(
      context,
      overview.todayCount,
      inRing: daily != null,
    );
    final pills = [
      if (daily != null)
        _Pill.goal(
          context,
          icon: Icons.today,
          label: l10n.today,
          // The count beside it says "Today" already.
          showLabel: !todayFits,
          progress: daily,
        )
      else if (!todayFits)
        _Pill(
          icon: Icons.today,
          text: '${l10n.today} ${formatCount(context, overview.todayCount)}',
        ),
      if (overall != null)
        _Pill.goal(
          context,
          icon: Icons.flag_outlined,
          label: l10n.overall,
          progress: overall,
        )
      else
        _Pill(
          icon: Icons.all_inclusive,
          text: '${l10n.overall} ${formatCount(context, counter.totalCount)}',
        ),
    ];
    final totals = Wrap(spacing: 6, runSpacing: 6, children: pills);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.counter(counter.id)),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 4, 14),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final beside =
                  constraints.maxWidth -
                  _TodayCount.size -
                  _gap -
                  kMinInteractiveDimension;
              final totalsFit = pills.every(
                (pill) => pill.widthOnOneLine(context) <= beside,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _TodayCount(
                        count: overview.todayCount,
                        progress: daily,
                        showCount: todayFits,
                      ),
                      const SizedBox(width: _gap),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            WholeWordsText(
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
                                style: arabicTextStyle(
                                  theme.textTheme.titleLarge,
                                ),
                              )
                            else if (counter.isUnnamed)
                              Text(
                                l10n.startedAt(_startDate(context, counter)),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            if (totalsFit) ...[
                              const SizedBox(height: AppDimensions.spaceS),
                              totals,
                            ],
                          ],
                        ),
                      ),
                      _OptionsButton(counter: counter),
                    ],
                  ),
                  if (!totalsFit)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        top: _gap,
                        end: _gap,
                      ),
                      child: totals,
                    ),
                ],
              );
            },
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

class _OptionsButton extends StatelessWidget {
  const _OptionsButton({required this.counter});

  final DhikrCounter counter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return PopupMenuButton<VoidCallback>(
      tooltip: l10n.options,
      iconColor: scheme.onSurfaceVariant,
      onSelected: (action) => action(),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: () => context.push(AppRoutes.editCounter(counter.id)),
          child: Text(l10n.edit),
        ),
        PopupMenuItem(
          value: () => confirmDelete(context, counter),
          child: Text(l10n.delete, style: TextStyle(color: scheme.error)),
        ),
      ],
    );
  }
}

/// The width of [text] on one line.
double _textWidth(BuildContext context, String text, TextStyle? style) {
  final painter = TextPainter(
    text: TextSpan(
      text: text,
      style: DefaultTextStyle.of(context).style.merge(style),
    ),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

/// Today's count: inside the progress ring of a daily goal, or on a plain tile
/// when there is no goal to progress towards.
class _TodayCount extends StatelessWidget {
  const _TodayCount({
    required this.count,
    required this.progress,
    required this.showCount,
  });

  static const size = 64.0;
  static const _ringWidth = 6.0;
  static const _padding = 4.0;

  final int count;
  final GoalProgress? progress;

  /// False when the count [fits] only in tiny digits and is shown elsewhere.
  /// The progress in percent, or an icon, takes its place.
  final bool showCount;

  /// Whether [count] is readable at this size, with digits of at least 11.
  static bool fits(BuildContext context, int count, {required bool inRing}) {
    final style = _countStyle(context);
    final available = size - 2 * (_padding + (inRing ? _ringWidth : 0));
    final width = _textWidth(context, formatCount(context, count), style);
    final fontSize = MediaQuery.textScalerOf(context).scale(style!.fontSize!);
    return fontSize * available / width >= 11;
  }

  static TextStyle? _countStyle(BuildContext context) =>
      Theme.of(context).textTheme.titleLarge
          ?.copyWith(fontWeight: FontWeight.w800, height: 1.1);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final progress = this.progress;

    // Each line shrinks on its own, so a long count leaves the label readable.
    Widget line(Widget child) => Flexible(
      child: FittedBox(fit: BoxFit.scaleDown, child: child),
    );

    final text = Padding(
      padding: const EdgeInsets.all(_padding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          line(
            !showCount && progress == null
                ? Icon(Icons.today, color: primary)
                : Text(
                    showCount
                        ? formatCount(context, count)
                        : l10n.percentValue(
                            formatCount(context, progress!.percent),
                          ),
                    style: _countStyle(context)
                        ?.copyWith(color: progress == null ? primary : null),
                  ),
          ),
          line(
            Text(
              l10n.today,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );

    return MergeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: progress != null
            ? ProgressRing(
                fraction: progress.fraction,
                width: _ringWidth,
                child: text,
              )
            : DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusField,
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      primary.withValues(alpha: 0.18),
                      primary.withValues(alpha: 0.05),
                    ],
                  ),
                ),
                child: text,
              ),
      ),
    );
  }
}

/// A small label with a total.
class _Pill extends StatelessWidget {
  const _Pill({
    required this.icon,
    required this.text,
    this.semanticLabel,
    this.highlighted = false,
  });

  /// Progress such as "Overall 64 / 100", or "Overall 100 / 100 +5 extra".
  factory _Pill.goal(
    BuildContext context, {
    required IconData icon,
    required String label,
    required GoalProgress progress,
    bool showLabel = true,
  }) {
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

  static const _padding = 8.0;
  static const _iconSize = 14.0;
  static const _iconGap = 4.0;

  final IconData icon;
  final String text;
  final String? semanticLabel;
  final bool highlighted;

  static const _chrome = 2 * _padding + _iconSize + _iconGap;

  double widthOnOneLine(BuildContext context) =>
      _chrome + _width(context, text);

  static double _width(BuildContext context, String text) => _textWidth(
    context,
    text,
    Theme.of(context).textTheme.labelMedium,
  ).ceilToDouble();

  /// The text scale of the device, reduced only when the longest number is wider
  /// than [maxWidth]. Numbers would be split over two lines otherwise.
  TextScaler _scaler(BuildContext context, double maxWidth) {
    final scaler = MediaQuery.textScalerOf(context);
    final style = Theme.of(context).textTheme.labelMedium!;
    var scale = scaler.scale(style.fontSize!) / style.fontSize!;
    final deviceScale = scale;
    for (final word in text.split(' ')) {
      final width = _width(context, word);
      if (width <= maxWidth) continue;
      // Letter spacing does not grow with the text.
      final spacing = word.length * (style.letterSpacing ?? 0);
      scale = min(
        scale,
        deviceScale * (maxWidth - spacing - 1) / (width - spacing),
      );
    }
    return scale == deviceScale ? scaler : TextScaler.linear(scale);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);

    return LayoutBuilder(
      builder: (context, constraints) => DecoratedBox(
        decoration: BoxDecoration(
          color: highlighted
              ? colors.progressStart.withValues(alpha: 0.22)
              : theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _padding,
            vertical: 4,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: _iconSize,
                color: highlighted
                    ? colors.progressEnd
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: _iconGap),
              Flexible(
                child: Text(
                  text,
                  semanticsLabel: semanticLabel,
                  style: theme.textTheme.labelMedium,
                  textScaler: _scaler(context, constraints.maxWidth - _chrome),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
