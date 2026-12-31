import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/time/local_date.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/status_message.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../quran/domain/quran_content.dart';
import '../../quran/quran_providers.dart';
import '../domain/khatm_reading_entry.dart';
import '../khatm_providers.dart';
import 'khatm_labels.dart';
import 'reading_tile.dart';

/// Every recorded reading of all journeys by day, newest first.
class ReadingHistoryScreen extends ConsumerWidget {
  const ReadingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return SubPage(
      title: l10n.khatmHistory,
      body: switch ((
        ref.watch(quranContentProvider),
        ref.watch(khatmOverviewsProvider),
      )) {
        (AsyncValue(value: final content?), AsyncValue(value: final all?)) =>
          _History(
            content: content,
            today: ref.watch(currentDateProvider),
            readings: [
              for (final khatm in all)
                for (final entry in khatm.readings)
                  (entry: entry, title: khatm.journey.title),
            ],
          ),
        (AsyncValue(hasError: true), _) ||
        (_, AsyncValue(hasError: true)) => LoadError(
          onRetry: () => ref
            ..invalidate(quranContentProvider)
            ..invalidate(khatmJourneysProvider)
            ..invalidate(khatmReadingsProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _History extends StatelessWidget {
  const _History({
    required this.content,
    required this.today,
    required this.readings,
  });

  final QuranContent content;
  final LocalDate today;
  final List<({KhatmReadingEntry entry, String title})> readings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (readings.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: StatusMessage(
            icon: Icons.history,
            title: l10n.khatmHistoryEmpty,
          ),
        ),
      );
    }

    final days = <LocalDate, List<({KhatmReadingEntry entry, String title})>>{};
    for (final reading in readings) {
      days.putIfAbsent(reading.entry.date, () => []).add(reading);
    }
    final dates = days.keys.toList()..sort((a, b) => b.compareTo(a));

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceM),
      itemCount: dates.length,
      itemBuilder: (context, index) {
        final date = dates[index];
        final entries = days[date]!
          ..sort((a, b) => b.entry.record.id - a.entry.record.id);
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(
                  date == today
                      ? l10n.today
                      : date == today.addDays(-1)
                      ? l10n.yesterday
                      : formatDate(context, date),
                ),
                Card(
                  child: Column(
                    children: [
                      for (final (:entry, :title) in entries)
                        ReadingTile(
                          entry: entry,
                          content: content,
                          journeyTitle: title,
                          showDate: false,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
