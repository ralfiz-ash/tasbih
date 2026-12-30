import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/time/clock.dart';
import '../../core/time/current_date_provider.dart';
import '../quran/quran_providers.dart';
import 'data/drift_khatm_journey_repository.dart';
import 'data/drift_khatm_reading_record_repository.dart';
import 'domain/khatm_journey.dart';
import 'domain/khatm_overview.dart';
import 'domain/khatm_reading_record.dart';
import 'domain/khatm_repositories.dart';
import 'domain/manage_khatm_journeys.dart';
import 'domain/record_khatm_reading.dart';

part 'khatm_providers.g.dart';

@Riverpod(keepAlive: true)
KhatmJourneyRepository khatmJourneyRepository(Ref ref) =>
    DriftKhatmJourneyRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );

@Riverpod(keepAlive: true)
KhatmReadingRecordRepository khatmReadingRecordRepository(Ref ref) =>
    DriftKhatmReadingRecordRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );

@riverpod
ManageKhatmJourneys manageKhatmJourneys(Ref ref) =>
    ManageKhatmJourneys(ref.watch(khatmJourneyRepositoryProvider));

@riverpod
RecordKhatmReading recordKhatmReading(Ref ref) => RecordKhatmReading(
  ref.watch(khatmJourneyRepositoryProvider),
  ref.watch(khatmReadingRecordRepositoryProvider),
);

/// Newest first.
@riverpod
Stream<List<KhatmJourney>> khatmJourneys(Ref ref) =>
    ref.watch(khatmJourneyRepositoryProvider).watchAll();

/// The readings of all journeys, oldest first.
@riverpod
Stream<List<KhatmReadingRecord>> khatmReadings(Ref ref) =>
    ref.watch(khatmReadingRecordRepositoryProvider).watchAll();

/// Every journey with its progress as of today, newest first.
@riverpod
Future<List<KhatmOverview>> khatmOverviews(Ref ref) async {
  final today = ref.watch(currentDateProvider);
  final (content, journeys, records) = await (
    ref.watch(quranContentProvider.future),
    ref.watch(khatmJourneysProvider.future),
    ref.watch(khatmReadingsProvider.future),
  ).wait;
  return [
    for (final journey in journeys)
      KhatmOverview.of(
        journey: journey,
        records: [
          for (final record in records)
            if (record.journeyId == journey.id) record,
        ],
        content: content,
        today: today,
      ),
  ];
}

/// Null when the journey does not exist.
@riverpod
Future<KhatmOverview?> khatmOverview(Ref ref, int journeyId) async {
  final all = await ref.watch(khatmOverviewsProvider.future);
  return all.where((o) => o.journey.id == journeyId).firstOrNull;
}

/// The journey being read now, if any. At most one is active at a time.
@riverpod
Future<KhatmOverview?> activeKhatm(Ref ref) async {
  final all = await ref.watch(khatmOverviewsProvider.future);
  return all.where((o) => o.journey.status == KhatmStatus.active).firstOrNull;
}
