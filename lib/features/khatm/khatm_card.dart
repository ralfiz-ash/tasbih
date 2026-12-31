import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/widgets/progress_line.dart';
import '../../l10n/generated/app_localizations.dart';
import '../quran/ayah_label.dart';
import '../quran/domain/quran_content.dart';
import '../quran/quran_providers.dart';
import 'domain/khatm_journey.dart';
import 'domain/khatm_overview.dart';
import 'domain/khatm_plan.dart';
import 'khatm_providers.dart';
import 'presentation/khatm_labels.dart';

/// The current journey on the Quran home, or an invitation to start one.
class KhatmCard extends ConsumerWidget {
  const KhatmCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final content = ref.watch(quranContentProvider).value;
    final journeys = ref.watch(khatmOverviewsProvider);
    final all = journeys.value;
    if (journeys.hasError && all == null) {
      return Card(
        child: ListTile(
          title: Text(l10n.loadFailed),
          trailing: TextButton(
            onPressed: () => ref
              ..invalidate(khatmJourneysProvider)
              ..invalidate(khatmReadingsProvider),
            child: Text(l10n.retry),
          ),
        ),
      );
    }
    if (all == null || content == null) return const SizedBox(height: 96);

    KhatmOverview? withStatus(KhatmStatus status) =>
        all.where((o) => o.journey.status == status).firstOrNull;
    final current =
        withStatus(KhatmStatus.active) ?? withStatus(KhatmStatus.paused);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (current == null)
            const _Invitation()
          else
            _Current(overview: current, content: content),
          if (all.isNotEmpty) ...[
            const Divider(height: 1),
            TextButton(
              onPressed: () => context.push(AppRoutes.khatmJourneys),
              child: Text(l10n.khatmJourneys),
            ),
          ],
        ],
      ),
    );
  }
}

class _Current extends StatelessWidget {
  const _Current({required this.overview, required this.content});

  final KhatmOverview overview;
  final QuranContent content;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final journey = overview.journey;
    final plan = overview.plan;
    final reading =
        journey.status == KhatmStatus.active &&
        plan.pace != KhatmPace.notStarted;

    return InkWell(
      onTap: () => context.push(AppRoutes.khatm(journey.id)),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceM),
        child: Row(
          children: [
            KhatmRing(plan: plan),
            const SizedBox(width: AppDimensions.spaceM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    journey.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  KhatmStatusLabel(overview: overview),
                  if (reading) ...[
                    const SizedBox(height: 2),
                    Text(
                      plan.isTodayDone
                          ? l10n.khatmTodayDone
                          : l10n.khatmReadUpTo(
                              ayahLabel(
                                context,
                                content,
                                content.refAt(plan.goalAyahs - 1),
                              ),
                            ),
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    ProgressLine(fraction: todayFraction(plan)),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _Invitation extends StatelessWidget {
  const _Invitation();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spaceM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.khatm,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.khatmIntro,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          FilledButton.tonal(
            onPressed: () => context.push(AppRoutes.newKhatm),
            child: Text(l10n.khatmStart),
          ),
        ],
      ),
    );
  }
}
