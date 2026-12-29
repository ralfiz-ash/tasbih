import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../core/widgets/round_icon_button.dart';
import '../../../../core/widgets/sub_page.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/dhikr_counter.dart';
import '../../domain/dhikr_counter_overview.dart';
import '../counter_actions.dart';
import '../dhikr_view_providers.dart';
import '../goal_progress_bar.dart';
import 'auto_count_dialog.dart';
import 'auto_counter.dart';
import 'counting_controller.dart';
import 'counting_options_sheet.dart';
import 'styles/count_input.dart';

class CountingScreen extends ConsumerWidget {
  const CountingScreen({required this.counterId, super.key});

  final int counterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(dhikrOverviewProvider(counterId));
    final counter = overview.value?.counter;

    return SubPage(
      action: counter == null
          ? null
          : Row(
              children: [
                _AutoCountButton(counterId: counter.id),
                RoundIconButton(
                  icon: Icons.more_horiz,
                  tooltip: l10n.options,
                  onPressed: () => _showOptions(context, ref, counter),
                ),
              ],
            ),
      body: switch (overview) {
        AsyncValue(:final value?) => _CountingBody(overview: value),
        AsyncValue(hasError: true) => LoadError(
          onRetry: () => ref
            ..invalidate(dhikrCountersProvider)
            ..invalidate(todayCountsProvider),
        ),
        AsyncValue(hasValue: true) => Center(child: Text(l10n.pageNotFound)),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Future<void> _showOptions(
    BuildContext context,
    WidgetRef ref,
    DhikrCounter counter,
  ) async {
    final action = await showCountingOptions(context, counter);
    if (action == null || !context.mounted) return;
    switch (action) {
      case CountingOption.edit:
        await _edit(context, ref, counter.id);
      case CountingOption.reset:
        await confirmReset(context, ref, counter);
      case CountingOption.delete:
        ref.read(autoCounterProvider(counter.id).notifier).stop();
        await confirmDelete(context, counter, beforeDelete: leavePage);
    }
  }
}

Future<void> _edit(BuildContext context, WidgetRef ref, int counterId) async {
  // Counting must not go on behind the form.
  ref.read(autoCounterProvider(counterId).notifier).stop();
  await context.push(AppRoutes.editCounter(counterId));
}

/// Resets the overall count after the user has confirmed it.
Future<void> confirmReset(
  BuildContext context,
  WidgetRef ref,
  DhikrCounter counter,
) async {
  final l10n = AppLocalizations.of(context);
  final controller = ref.read(countingControllerProvider(counter.id).notifier);
  ref.read(autoCounterProvider(counter.id).notifier).stop();
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.resetTitle(counterTitle(l10n, counter))),
      content: Text(l10n.resetMessage),
      scrollable: true,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.reset),
        ),
      ],
    ),
  );
  if (confirmed ?? false) await controller.reset();
}

/// Sets up automatic counting, or stops it while it runs.
class _AutoCountButton extends ConsumerWidget {
  const _AutoCountButton({required this.counterId});

  final int counterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auto = ref.watch(autoCounterProvider(counterId));
    final autoCounter = ref.read(autoCounterProvider(counterId).notifier);

    return RoundIconButton(
      icon: auto.running ? Icons.stop : Icons.motion_photos_auto_outlined,
      tooltip: auto.running ? l10n.autoCountStop : l10n.autoCount,
      active: auto.running,
      onPressed: auto.running
          ? autoCounter.stop
          : () async {
              final setup = await showAutoCountDialog(
                context,
                initial: auto.setup,
              );
              if (setup != null && context.mounted) autoCounter.start(setup);
            },
    );
  }
}

class _CountingBody extends ConsumerWidget {
  const _CountingBody({required this.overview});

  final DhikrCounterOverview overview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final counter = overview.counter;
    final provider = countingControllerProvider(counter.id);
    final state = ref.watch(provider);
    final style = ref.watch(countingStyleProvider).value;
    final autoDelay = ref.watch(
      autoCounterProvider(counter.id)
          .select((auto) => auto.running ? auto.setup?.delay : null),
    );

    ref.listen(provider.select((s) => s.notice), (_, notice) {
      switch (notice) {
        case CountingNotice.dailyReached ||
            CountingNotice.overallReached ||
            CountingNotice.bothReached:
          HapticFeedback.heavyImpact();
        case CountingNotice.resetDone || CountingNotice.failed || null:
          break;
      }
    });

    void count() {
      HapticFeedback.lightImpact();
      ref.read(provider.notifier).count();
    }

    // The large number belongs to the goal that the ring shows.
    final daily = overview.dailyProgress;
    final progress = daily ?? overview.overallProgress;

    final info = _CenteredScroll(
      child: Column(
        children: [
          _DhikrText(counter: counter),
          const SizedBox(height: AppDimensions.spaceM),
          _Totals(overview: overview),
        ],
      ),
    );

    final input = Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceL),
      // Waits for the saved style, to avoid showing another first.
      child: style == null
          ? null
          : CountInput(
              style: style,
              count: daily != null ? overview.todayCount : counter.totalCount,
              label: daily != null ? l10n.today : l10n.overall,
              progress: progress,
              onCount: count,
            ),
    );
    final actions = Wrap(
      spacing: AppDimensions.spaceM,
      alignment: WrapAlignment.center,
      children: [
        TextButton.icon(
          onPressed: state.canUndo ? ref.read(provider.notifier).undo : null,
          icon: const Icon(Icons.undo),
          label: Text(l10n.undo),
        ),
        TextButton.icon(
          onPressed: counter.totalCount > 0
              ? () => confirmReset(context, ref, counter)
              : null,
          icon: const Icon(Icons.restart_alt),
          label: Text(l10n.reset),
        ),
      ],
    );
    final notice = _NoticeBar(notice: state.notice, autoDelay: autoDelay);

    // Counting must never need scrolling, so only the text above it scrolls.
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > constraints.maxHeight) {
          return Row(
            children: [
              Expanded(child: info),
              Expanded(
                child: Column(
                  children: [
                    notice,
                    Expanded(child: input),
                    actions,
                  ],
                ),
              ),
            ],
          );
        }
        return Column(
          children: [
            Expanded(child: info),
            notice,
            SizedBox(
              height: min(320, constraints.maxHeight * 0.44),
              child: input,
            ),
            const SizedBox(height: AppDimensions.spaceS),
            actions,
            const SizedBox(height: AppDimensions.spaceS),
          ],
        );
      },
    );
  }
}

/// Centres [child] and scrolls it when the space is too small.
class _CenteredScroll extends StatelessWidget {
  const _CenteredScroll({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceL),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxContentWidth,
          ),
          child: child,
        ),
      ),
    );
  }
}

class _DhikrText extends ConsumerWidget {
  const _DhikrText({required this.counter});

  final DhikrCounter counter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final arabicText = counter.arabicText;
    final transliteration = counter.transliteration;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                counterTitle(l10n, counter),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (counter.isUnnamed)
              IconButton(
                onPressed: () => _edit(context, ref, counter.id),
                tooltip: l10n.nameDhikr,
                color: theme.colorScheme.primary,
                icon: const Icon(Icons.edit_outlined, size: 20),
              ),
          ],
        ),
        if (arabicText != null)
          Text(
            arabicText,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            style: arabicTextStyle(theme.textTheme.headlineMedium),
          ),
        if (transliteration != null)
          Text(
            transliteration,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: muted,
              fontStyle: FontStyle.italic,
            ),
          ),
      ],
    );
  }
}

/// Today's and the overall count, with progress where a goal is set.
class _Totals extends StatelessWidget {
  const _Totals({required this.overview});

  final DhikrCounterOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Column(
          children: [
            for (final (label, count, progress) in [
              (l10n.today, overview.todayCount, overview.dailyProgress),
              (
                l10n.overall,
                overview.counter.totalCount,
                overview.overallProgress,
              ),
            ])
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: progress != null
                    ? GoalProgressBar(label: label, progress: progress)
                    : MergeSemantics(
                        child: Row(
                          children: [
                            Expanded(child: Text(label)),
                            Text(
                              formatCount(context, count),
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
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

/// Reserves its space, so that a message never moves the counting button.
class _NoticeBar extends StatelessWidget {
  const _NoticeBar({required this.notice, required this.autoDelay});

  final CountingNotice? notice;

  /// The pace of automatic counting while it runs, shown between messages.
  final Duration? autoDelay;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final delay = autoDelay;
    final (text, icon) = switch (notice) {
      null when delay != null => (
        l10n.autoCountRunning(formatSeconds(context, delay)),
        Icons.motion_photos_auto_outlined,
      ),
      null => ('', null),
      CountingNotice.dailyReached => (l10n.dailyReached, Icons.check_circle),
      CountingNotice.overallReached => (
        l10n.overallReached,
        Icons.check_circle,
      ),
      CountingNotice.bothReached => (l10n.bothReached, Icons.check_circle),
      CountingNotice.resetDone => (l10n.resetDone, Icons.restart_alt),
      CountingNotice.failed => (l10n.saveFailed, Icons.error_outline),
    };
    final color = notice == CountingNotice.failed
        ? theme.colorScheme.error
        : theme.colorScheme.primary;

    return Semantics(
      liveRegion: true,
      // Limited, because the text must fit into the reserved space.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceL),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, color: color),
                const SizedBox(width: AppDimensions.spaceS),
              ],
              Flexible(
                child: Text(
                  text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
