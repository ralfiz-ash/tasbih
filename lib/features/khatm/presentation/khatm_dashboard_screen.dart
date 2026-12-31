import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/localization/quantity_format.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/progress_line.dart';
import '../../../core/widgets/status_message.dart';
import '../../../core/widgets/storage_action.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../core/widgets/whole_words_text.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../quran/ayah_label.dart';
import '../../quran/domain/quran_content.dart';
import '../../quran/quran_providers.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_overview.dart';
import '../domain/khatm_plan.dart';
import '../khatm_providers.dart';
import 'khatm_labels.dart';
import 'khatm_menu.dart';
import 'reading_tile.dart';
import 'week_chart.dart';

/// Progress, plan and recent readings of one journey.
class KhatmDashboardScreen extends ConsumerWidget {
  const KhatmDashboardScreen({required this.journeyId, super.key});

  final int journeyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final content = ref.watch(quranContentProvider);
    final khatm = ref.watch(khatmOverviewProvider(journeyId));
    final shown = khatm.value;

    return SubPage(
      title: l10n.khatm,
      action:
          shown == null ||
              content.value == null ||
              shown.journey.status == KhatmStatus.completed
          ? null
          : KhatmMenu(khatm: shown, content: content.value!),
      body: switch ((content, khatm)) {
        (AsyncValue(value: final content?), AsyncValue(value: final khatm?)) =>
          _Dashboard(khatm: khatm, content: content),
        (AsyncValue(hasError: true), _) ||
        (_, AsyncValue(hasError: true)) => LoadError(
          onRetry: () => ref
            ..invalidate(quranContentProvider)
            ..invalidate(khatmJourneysProvider)
            ..invalidate(khatmReadingsProvider),
        ),
        (AsyncValue(hasValue: true), AsyncValue(hasValue: true)) =>
          const NotFound(),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Dashboard extends ConsumerWidget {
  const _Dashboard({required this.khatm, required this.content});

  static const _recent = 3;

  final KhatmOverview khatm;
  final QuranContent content;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final readings = khatm.readings.reversed.take(_recent).toList();
    final completed = khatm.journey.status == KhatmStatus.completed;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.maxContentWidth,
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.spaceM,
            0,
            AppDimensions.spaceM,
            AppDimensions.spaceL,
          ),
          children: [
            _Summary(khatm: khatm),
            const SizedBox(height: AppDimensions.spaceM),
            switch (khatm.journey.status) {
              KhatmStatus.active => _TodayCard(khatm: khatm, content: content),
              KhatmStatus.paused => _PausedCard(journey: khatm.journey),
              KhatmStatus.completed => Text(
                l10n.khatmCompletedMessage,
                textAlign: TextAlign.center,
              ),
            },
            if (!completed) ...[
              SectionTitle(l10n.khatmWeek),
              WeekChart(khatm: khatm, today: ref.watch(currentDateProvider)),
            ],
            SectionTitle(l10n.khatmPlan),
            _PlanCard(khatm: khatm),
            SectionTitle(
              l10n.khatmRecent,
              action: readings.isEmpty
                  ? null
                  : TextButton(
                      onPressed: () => context.push(AppRoutes.readingHistory),
                      child: Text(l10n.khatmSeeAll),
                    ),
            ),
            Card(
              child: readings.isEmpty
                  ? SizedBox(
                      width: double.infinity,
                      child: StatusMessage(
                        icon: Icons.history,
                        title: l10n.khatmHistoryEmpty,
                      ),
                    )
                  : Column(
                      children: [
                        for (final entry in readings)
                          ReadingTile(entry: entry, content: content),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The ring with what is read and what remains.
class _Summary extends StatelessWidget {
  const _Summary({required this.khatm});

  final KhatmOverview khatm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final journey = khatm.journey;
    final plan = khatm.plan;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Column(
          children: [
            Row(
              children: [
                KhatmRing(plan: plan, size: 104),
                const SizedBox(width: AppDimensions.spaceM),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WholeWordsText(
                        journey.title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      KhatmStatusLabel(overview: khatm),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceM),
            _Fact(
              label: l10n.khatmProgress,
              value: l10n.quranPlaceLine(
                formatPages(context, plan.pagesRead),
                formatAyahs(context, plan.ayahsRead),
              ),
            ),
            if (!plan.isFinished)
              _Fact(
                label: l10n.khatmRemaining,
                value: l10n.quranPlaceLine(
                  formatPages(context, plan.pagesLeft),
                  formatAyahs(context, plan.ayahsLeft),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The dates of the journey and where its pace leads.
class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.khatm});

  final KhatmOverview khatm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final journey = khatm.journey;
    final plan = khatm.plan;
    final active = journey.status == KhatmStatus.active;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Column(
          children: [
            _Fact(
              label: l10n.khatmStartDate,
              value: formatDate(context, journey.startDate),
            ),
            _Fact(
              label: l10n.khatmTargetDate,
              value: formatDate(context, journey.targetDate),
            ),
            if (active && plan.pace != KhatmPace.overdue)
              _Fact(
                label: l10n.khatmDaysLeft,
                value: formatDays(context, plan.daysLeft),
              ),
            if (active)
              _Fact(
                label: l10n.khatmExpected,
                value: switch (plan.expectedFinish) {
                  final date? => formatDate(context, date),
                  null
                      when plan.ayahsRead > 0 &&
                          plan.pagesRead == plan.pagesReadToday =>
                    l10n.khatmExpectedAfterToday,
                  // Either nothing was read, or the estimate is years away.
                  null when plan.ayahsRead > 0 => '—',
                  null => l10n.khatmExpectedUnknown,
                },
              ),
            if (journey.status == KhatmStatus.completed &&
                khatm.readings.isNotEmpty)
              _Fact(
                label: l10n.khatmCompletedOn,
                value: formatDate(context, khatm.readings.last.date),
              ),
          ],
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = Text(
      label,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
    final amount = Text(
      value,
      style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
    );

    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        // The value moves below the label when both do not fit on one line.
        child: SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: AppDimensions.spaceM,
            children: [name, amount],
          ),
        ),
      ),
    );
  }
}

/// What to read today, with the two ways to go on.
class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.khatm, required this.content});

  final KhatmOverview khatm;
  final QuranContent content;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final plan = khatm.plan;
    final id = khatm.journey.id;
    final started = plan.pace != KhatmPace.notStarted;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.khatmToday,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              !started
                  ? l10n.khatmNotStarted(
                      formatDate(context, khatm.journey.startDate),
                    )
                  : plan.isTodayDone
                  ? l10n.khatmTodayDone
                  : l10n.khatmReadUpTo(
                      ayahLabel(
                        context,
                        content,
                        content.refAt(plan.goalAyahs - 1),
                      ),
                    ),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              started
                  ? readTodayText(context, plan)
                  : l10n.khatmPerDay(
                      formatPages(context, plan.dailyPages.toDouble()),
                    ),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (started) ...[
              const SizedBox(height: AppDimensions.spaceS),
              ProgressLine(fraction: todayFraction(plan)),
            ],
            if (started && !plan.isFinished) ...[
              const SizedBox(height: AppDimensions.spaceM),
              FilledButton.icon(
                onPressed: () => context.push(
                  AppRoutes.reader(content.refAt(plan.ayahsRead)),
                ),
                icon: const Icon(Icons.menu_book),
                label: Text(l10n.quranContinue),
              ),
              const SizedBox(height: AppDimensions.spaceS),
              OutlinedButton.icon(
                onPressed: () => context.push(AppRoutes.recordReading(id)),
                icon: const Icon(Icons.task_alt),
                label: Text(l10n.khatmRecord),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PausedCard extends ConsumerWidget {
  const _PausedCard({required this.journey});

  final KhatmJourney journey;

  Future<void> _resume(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).khatmErrorActive;
    await tryToSave(context, () async {
      final issue = await ref.read(manageKhatmJourneysProvider).resume(journey);
      if (issue != null) {
        messenger.showSnackBar(SnackBar(content: Text(message)));
      }
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.khatmPausedHint),
            const SizedBox(height: AppDimensions.spaceM),
            FilledButton.icon(
              onPressed: () => _resume(context, ref),
              icon: const Icon(Icons.play_arrow),
              label: Text(l10n.khatmResume),
            ),
          ],
        ),
      ),
    );
  }
}
