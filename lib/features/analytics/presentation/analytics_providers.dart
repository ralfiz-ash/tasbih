import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/settings/app_settings_provider.dart';
import '../../../core/time/current_date_provider.dart';
import '../../dhikr/dhikr_providers.dart';
import '../../dhikr/domain/dhikr_counter.dart';
import '../domain/dhikr_summary.dart';

part 'analytics_providers.g.dart';

/// The repetitions of each counter during [range], by counter id.
@riverpod
Stream<Map<int, int>> rangeCounts(Ref ref, SummaryRange range) {
  final today = ref.watch(currentDateProvider);
  return ref
      .watch(dhikrDailyRecordRepositoryProvider)
      .watchTotals(today.addDays(1 - range.days), today);
}

@riverpod
Stream<List<DhikrCounter>> activeCounters(Ref ref) =>
    ref.watch(dhikrCounterRepositoryProvider).watchAll();

@riverpod
Future<Map<SummaryRange, RangeSummary>> dhikrSummary(Ref ref) async {
  final counters = ref.watch(activeCountersProvider.future);
  final counts = [
    for (final range in SummaryRange.values)
      ref.watch(rangeCountsProvider(range).future),
  ].wait;
  final defaultGoal = ref.watch(
    appSettingsProvider.selectAsync((settings) => settings.defaultDailyGoal),
  );
  final (allCounters, rangeCounts, defaultDailyGoal) = await (
    counters,
    counts,
    defaultGoal,
  ).wait;
  return {
    for (final range in SummaryRange.values)
      range: summarizeRange(
        range,
        counters: allCounters,
        counts: rangeCounts[range.index],
        defaultDailyGoal: defaultDailyGoal,
      ),
  };
}
