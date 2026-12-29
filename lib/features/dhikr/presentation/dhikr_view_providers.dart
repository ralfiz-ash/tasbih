import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/time/current_date_provider.dart';
import '../dhikr_providers.dart';
import '../domain/counting_style.dart';
import '../domain/dhikr_counter.dart';
import '../domain/dhikr_counter_overview.dart';
import '../domain/dhikr_preset.dart';

part 'dhikr_view_providers.g.dart';

@riverpod
Stream<List<DhikrCounter>> dhikrCounters(Ref ref) =>
    ref.watch(dhikrCounterRepositoryProvider).watchAll();

/// Today's count by counter id; starts over when the day changes.
@riverpod
Stream<Map<int, int>> todayCounts(Ref ref) {
  final today = ref.watch(currentDateProvider);
  return ref
      .watch(dhikrDailyRecordRepositoryProvider)
      .watchRange(today, today)
      .map((records) => {for (final r in records) r.counterId: r.count});
}

@riverpod
Future<List<DhikrCounterOverview>> dhikrOverviews(Ref ref) async {
  final counters = ref.watch(dhikrCountersProvider.future);
  final today = ref.watch(todayCountsProvider.future);
  final (allCounters, counts) = await (counters, today).wait;
  return [
    for (final counter in allCounters)
      DhikrCounterOverview(
        counter: counter,
        todayCount: counts[counter.id] ?? 0,
      ),
  ];
}

/// Null when the counter does not exist.
@riverpod
Future<DhikrCounterOverview?> dhikrOverview(Ref ref, int counterId) async {
  final all = await ref.watch(dhikrOverviewsProvider.future);
  return all.where((o) => o.counter.id == counterId).firstOrNull;
}

@riverpod
Stream<List<DhikrPreset>> dhikrPresets(Ref ref) =>
    ref.watch(dhikrPresetRepositoryProvider).watchActive();

@riverpod
Stream<CountingStyle> countingStyle(Ref ref) =>
    ref.watch(countingStyleRepositoryProvider).watch();
