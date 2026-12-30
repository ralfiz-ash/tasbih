import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/settings/app_settings_provider.dart';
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
      .watchRange(today.addDays(1 - SummaryRange.month.days), today);
}

@riverpod
Stream<List<DhikrCounter>> activeCounters(Ref ref) =>
    ref.watch(dhikrCounterRepositoryProvider).watchAll();

@riverpod
Future<Map<SummaryRange, RangeSummary>> dhikrSummary(Ref ref) async {
  final today = ref.watch(currentDateProvider);
  final counters = ref.watch(activeCountersProvider.future);
  final records = ref.watch(recentRecordsProvider.future);
  final defaultGoal = ref.watch(
    appSettingsProvider.selectAsync((settings) => settings.defaultDailyGoal),
  );
  final (allCounters, recent, defaultDailyGoal) = await (
    counters,
    records,
    defaultGoal,
  ).wait;
  return {
    for (final range in SummaryRange.values)
      range: summarizeRange(
        range,
        today: today,
        counters: allCounters,
        records: recent,
        defaultDailyGoal: defaultDailyGoal,
      ),
  };
}
