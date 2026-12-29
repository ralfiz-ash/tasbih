import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/preferences/app_preferences_provider.dart';
import '../../core/time/clock.dart';
import 'data/drift_dhikr_counter_repository.dart';
import 'data/drift_dhikr_daily_record_repository.dart';
import 'data/drift_dhikr_preset_repository.dart';
import 'data/drift_dhikr_session_repository.dart';
import 'data/stored_counting_style_repository.dart';
import 'domain/counting_style.dart';
import 'domain/dhikr_repositories.dart';
import 'domain/save_dhikr_counter.dart';
import 'domain/start_dhikr_counter.dart';

part 'dhikr_providers.g.dart';

@Riverpod(keepAlive: true)
DhikrCounterRepository dhikrCounterRepository(Ref ref) =>
    DriftDhikrCounterRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );

@Riverpod(keepAlive: true)
DhikrDailyRecordRepository dhikrDailyRecordRepository(Ref ref) =>
    DriftDhikrDailyRecordRepository(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
DhikrSessionRepository dhikrSessionRepository(Ref ref) =>
    DriftDhikrSessionRepository(
      ref.watch(appDatabaseProvider),
      ref.watch(clockProvider),
    );

@Riverpod(keepAlive: true)
DhikrPresetRepository dhikrPresetRepository(Ref ref) =>
    DriftDhikrPresetRepository(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
CountingStyleRepository countingStyleRepository(Ref ref) =>
    StoredCountingStyleRepository(ref.watch(appPreferencesRepositoryProvider));

@riverpod
SaveDhikrCounter saveDhikrCounter(Ref ref) =>
    SaveDhikrCounter(ref.watch(dhikrCounterRepositoryProvider));

@riverpod
StartDhikrCounter startDhikrCounter(Ref ref) =>
    StartDhikrCounter(ref.watch(dhikrCounterRepositoryProvider));
