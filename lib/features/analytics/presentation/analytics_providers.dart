import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/time/current_date_provider.dart';
import '../../dhikr/dhikr_providers.dart';
import '../../dhikr/domain/dhikr_counter.dart';
import '../../dhikr/domain/dhikr_daily_record.dart';
import '../domain/dhikr_summary.dart';

part 'analytics_providers.g.dart';

@riverpod
Stream<List<DhikrDailyRecord>> recentRecords(Ref ref) {
  final today = ref.watch(currentDateProvider);
  return ref
      .watch(dhikrDailyRecordRepositoryProvider)
      .watchRange(today.addDays(1 - DhikrSummary.monthDays), today);
}

@riverpod
Stream<List<DhikrCounter>> activeCounters(Ref ref) =>
    ref.watch(dhikrCounterRepositoryProvider).watchAll();

@riverpod
Future<DhikrSummary> dhikrSummary(Ref ref) async {
  final today = ref.watch(currentDateProvider);
  final counters = ref.watch(activeCountersProvider.future);
  final records = ref.watch(recentRecordsProvider.future);
  final (allCounters, allRecords) = await (counters, records).wait;
  return DhikrSummary.of(
    date: today,
    counters: allCounters,
    records: allRecords,
  );
}
