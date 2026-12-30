import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/round_icon_button.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_overview.dart';
import '../khatm_providers.dart';
import 'khatm_labels.dart';

/// The current and all completed journeys.
class KhatmJourneysScreen extends ConsumerWidget {
  const KhatmJourneysScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return SubPage(
      title: l10n.khatmJourneys,
      action: RoundIconButton(
        icon: Icons.history,
        tooltip: l10n.khatmHistory,
        onPressed: () => context.push(AppRoutes.readingHistory),
      ),
      body: switch (ref.watch(khatmOverviewsProvider)) {
        AsyncValue(:final value?) => _Journeys(all: value),
        AsyncValue(hasError: true) => LoadError(
          onRetry: () => ref
            ..invalidate(khatmJourneysProvider)
            ..invalidate(khatmReadingsProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Journeys extends StatelessWidget {
  const _Journeys({required this.all});

  final List<KhatmOverview> all;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    List<KhatmOverview> where(KhatmStatus status) => [
      for (final khatm in all)
        if (khatm.journey.status == status) khatm,
    ];
    final active = where(KhatmStatus.active);
    final current = [...active, ...where(KhatmStatus.paused)];
    final completed = where(KhatmStatus.completed);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.maxContentWidth,
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceM),
          children: [
            for (final (title, journeys) in [
              (l10n.khatmCurrent, current),
              (l10n.khatmCompletedList, completed),
            ])
              if (journeys.isNotEmpty) ...[
                SectionTitle(title),
                for (final khatm in journeys)
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppDimensions.spaceS,
                    ),
                    child: _JourneyTile(khatm: khatm),
                  ),
              ],
            const SizedBox(height: AppDimensions.spaceM),
            if (active.isEmpty)
              FilledButton(
                onPressed: () => context.push(AppRoutes.newKhatm),
                child: Text(l10n.khatmStart),
              )
            else
              Text(
                l10n.khatmErrorActive,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            const SizedBox(height: AppDimensions.spaceM),
          ],
        ),
      ),
    );
  }
}

class _JourneyTile extends StatelessWidget {
  const _JourneyTile({required this.khatm});

  final KhatmOverview khatm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final journey = khatm.journey;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.khatm(journey.id)),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          child: Row(
            children: [
              KhatmRing(plan: khatm.plan, size: 52),
              const SizedBox(width: AppDimensions.spaceM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      journey.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    KhatmStatusLabel(overview: khatm),
                    Text(
                      l10n.khatmRange(
                        formatDate(context, journey.startDate),
                        formatDate(context, journey.targetDate),
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
