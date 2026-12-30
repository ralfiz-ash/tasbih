import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/date_format.dart';
import '../../../../core/localization/number_format.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/time/current_date_provider.dart';
import '../../../../core/time/local_date.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../core/widgets/round_icon_button.dart';
import '../../../../core/widgets/stat_tile.dart';
import '../../../../core/widgets/sub_page.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/dhikr_history.dart';
import '../dhikr_view_providers.dart';
import 'dhikr_history_tile.dart';
import 'history_providers.dart';

/// What was counted on the selected day, at first today.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  /// Null while showing today, so that the page moves on at midnight.
  LocalDate? _selected;

  void _select(LocalDate date) => setState(
    () => _selected = date == ref.read(currentDateProvider) ? null : date,
  );

  Future<void> _pick(LocalDate date, LocalDate first, LocalDate last) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: date.startOfDay,
      firstDate: first.startOfDay,
      lastDate: last.startOfDay,
    );
    if (picked != null && mounted) _select(LocalDate.fromDateTime(picked));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final today = ref.watch(currentDateProvider);
    final range = ref.watch(historyRangeProvider);
    var date = _selected ?? today;
    // The range shrinks when a dhikr is deleted or its counts are undone.
    if (range.value case (:final first, :final last)) {
      if (date < first) date = first;
      if (date > last) date = last;
    }

    return SubPage(
      title: l10n.history,
      body: switch ((range, ref.watch(daySummaryProvider(date)))) {
        (AsyncValue(hasValue: true, value: null), _) => Center(
          child: SingleChildScrollView(
            child: _Message(
              icon: Icons.history,
              title: l10n.historyEmptyTitle,
              message: l10n.historyEmptyMessage,
            ),
          ),
        ),
        (
          AsyncValue(value: (:final first, :final last)),
          AsyncValue(value: final summary?),
        ) =>
          Column(
            children: [
              _Content(
                child: _DateNavigator(
                  date: date,
                  today: today,
                  onPrevious: date > first
                      ? () => _select(date.addDays(-1))
                      : null,
                  onNext: date < last ? () => _select(date.addDays(1)) : null,
                  onPick: () => _pick(date, first, last),
                ),
              ),
              Expanded(
                child: _DayView(
                  key: ValueKey(date),
                  summary: summary,
                  isToday: date == today,
                ),
              ),
            ],
          ),
        (AsyncValue(hasError: true), _) ||
        (_, AsyncValue(hasError: true)) => LoadError(
          onRetry: () => ref
            ..invalidate(dhikrCountersProvider)
            ..invalidate(countedRangeProvider)
            ..invalidate(dayRecordsProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _DateNavigator extends StatelessWidget {
  const _DateNavigator({
    required this.date,
    required this.today,
    required this.onPrevious,
    required this.onNext,
    required this.onPick,
  });

  final LocalDate date;
  final LocalDate today;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final fullDate = formatDate(context, date);
    final title = date == today
        ? l10n.today
        : date == today.addDays(-1)
        ? l10n.yesterday
        : fullDate;

    return Row(
      children: [
        RoundIconButton(
          icon: Icons.chevron_left,
          tooltip: l10n.previousDay,
          onPressed: onPrevious,
        ),
        Expanded(
          child: Tooltip(
            message: l10n.chooseDate,
            child: InkWell(
              onTap: onPick,
              borderRadius: BorderRadius.circular(AppDimensions.radiusField),
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.spaceS),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          Icons.calendar_month,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                      ],
                    ),
                    if (title != fullDate)
                      Text(
                        fullDate,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        RoundIconButton(
          icon: Icons.chevron_right,
          tooltip: l10n.nextDay,
          onPressed: onNext,
        ),
      ],
    );
  }
}

class _DayView extends StatelessWidget {
  const _DayView({required this.summary, required this.isToday, super.key});

  final DhikrDaySummary summary;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListView(
      children: [
        _Content(
          child: _SummaryCard(summary: summary, isToday: isToday),
        ),
        if (summary.entries.isEmpty)
          _Message(
            icon: Icons.blur_circular,
            title: isToday
                ? l10n.historyNothingToday
                : l10n.historyNothingOnDay,
          )
        else
          _Content(child: _TileGrid(entries: summary.entries)),
        if (!isToday && summary.entries.isNotEmpty && summary.goals > 0)
          _Content(
            child: Text(
              l10n.dayGoalsNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

/// Tiles side by side, with equal heights in each row.
class _TileGrid extends StatelessWidget {
  const _TileGrid({required this.entries});

  static const _spacing = 12.0;

  final List<DhikrDayEntry> entries;

  @override
  Widget build(BuildContext context) {
    // Larger text gets wider tiles.
    final minWidth = MediaQuery.textScalerOf(context).scale(14) * 9.5;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = (constraints.maxWidth / (minWidth + _spacing))
            .floor()
            .clamp(1, 3);
        return Column(
          spacing: _spacing,
          children: [
            for (var row = 0; row < entries.length; row += columns)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: _spacing,
                  children: [
                    for (var i = row; i < row + columns; i++)
                      Expanded(
                        child: i < entries.length
                            ? DhikrHistoryTile(entry: entries[i])
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

/// The figures of all dhikr together. A golden edge marks today.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary, required this.isToday});

  final DhikrDaySummary summary;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        side: isToday
            ? BorderSide(color: colors.progressEnd, width: 1.5)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Column(
          children: [
            MergeSemantics(
              child: Column(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      formatCount(context, summary.total),
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    l10n.dayRepetitions,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceM),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatTile(
                  icon: Icons.blur_circular,
                  color: theme.colorScheme.primary,
                  label: l10n.dayDhikrUsed,
                  value: formatCount(context, summary.entries.length),
                ),
                StatTile(
                  icon: Icons.flag_outlined,
                  color: colors.progressEnd,
                  label: l10n.dayGoalsReached,
                  value: summary.goals == 0
                      ? '–'
                      : l10n.countOfGoal(
                          formatCount(context, summary.goalsReached),
                          formatCount(context, summary.goals),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Limits a list item to a readable width.
class _Content extends StatelessWidget {
  const _Content({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: AppDimensions.maxContentWidth,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.spaceM,
          0,
          AppDimensions.spaceM,
          12,
        ),
        child: SizedBox(width: double.infinity, child: child),
      ),
    ),
  );
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.title, this.message});

  final IconData icon;
  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final message = this.message;

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spaceL),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 44, color: muted),
          const SizedBox(height: AppDimensions.spaceM),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          if (message != null) ...[
            const SizedBox(height: AppDimensions.spaceS),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: muted),
            ),
          ],
        ],
      ),
    );
  }
}
