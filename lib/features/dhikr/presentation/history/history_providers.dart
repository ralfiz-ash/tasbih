import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/time/current_date_provider.dart';
import '../../../../core/time/local_date.dart';
import '../../dhikr_providers.dart';
import '../../domain/dhikr_daily_record.dart';
import '../../domain/dhikr_history.dart';
import '../dhikr_view_providers.dart';

part 'history_providers.g.dart';

/// The records needed to show [date]: its own and those it is compared with.
@riverpod
Stream<List<DhikrDailyRecord>> dayRecords(Ref ref, LocalDate date) => ref
    .watch(dhikrDailyRecordRepositoryProvider)
    .watchRange(date.addDays(-DhikrDayEntry.comparedDays), date);

@riverpod
Stream<({LocalDate first, LocalDate last})?> countedRange(Ref ref) =>
    ref.watch(dhikrDailyRecordRepositoryProvider).watchCountedRange();

/// The days that can be selected: from the first count until today. Null while
/// nothing has been counted. Includes days after today, which exist when the
/// user has travelled west across midnight.
@riverpod
Future<({LocalDate first, LocalDate last})?> historyRange(Ref ref) async {
  final today = ref.watch(currentDateProvider);
  final counted = await ref.watch(countedRangeProvider.future);
  if (counted == null) return null;
  return (
    first: counted.first < today ? counted.first : today,
    last: counted.last > today ? counted.last : today,
  );
}

@riverpod
Future<DhikrDaySummary> daySummary(Ref ref, LocalDate date) async {
  final counters = ref.watch(dhikrCountersProvider.future);
  final records = ref.watch(dayRecordsProvider(date).future);
  final (allCounters, days) = await (counters, records).wait;
  return DhikrDaySummary.of(date: date, counters: allCounters, records: days);
}
