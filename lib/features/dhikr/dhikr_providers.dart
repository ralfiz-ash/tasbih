import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/database/app_database.dart';
import '../../core/time/clock.dart';
import 'data/drift_dhikr_counter_repository.dart';
import 'data/drift_dhikr_daily_record_repository.dart';
import 'data/drift_dhikr_preset_repository.dart';
import 'data/drift_dhikr_session_repository.dart';
import 'domain/dhikr_repositories.dart';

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
