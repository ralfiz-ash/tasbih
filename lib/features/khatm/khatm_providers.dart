import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/time/clock.dart';
import 'data/drift_khatm_journey_repository.dart';
import 'data/drift_khatm_reading_record_repository.dart';
import 'domain/khatm_repositories.dart';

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
