import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/time/current_date_provider.dart';
import '../../../../core/time/local_date.dart';
import '../../dhikr_providers.dart';
import '../../domain/dhikr_daily_record.dart';
import '../../domain/dhikr_history.dart';
import '../dhikr_view_providers.dart';

part 'history_providers.g.dart';

/// Every daily record, oldest first. Includes days after today, which exist
/// when the user has travelled west across midnight.
@riverpod
Stream<List<DhikrDailyRecord>> allRecords(Ref ref) => ref
    .watch(dhikrDailyRecordRepositoryProvider)
    .watchRange(LocalDate.min, LocalDate.max);

/// The days that can be selected: from the first count until today. Null while
/// nothing has been counted.
@riverpod
Future<({LocalDate first, LocalDate last})?> historyRange(Ref ref) async {
  final today = ref.watch(currentDateProvider);
  final records = await ref.watch(allRecordsProvider.future);
  final dates = [
    for (final record in records)
      if (record.count > 0) record.localDate,
  ];
  if (dates.isEmpty) return null;
  return (
    first: dates.first < today ? dates.first : today,
    last: dates.last > today ? dates.last : today,
  );
}

@riverpod
Future<DhikrDaySummary> daySummary(Ref ref, LocalDate date) async {
  final counters = ref.watch(dhikrCountersProvider.future);
  final records = ref.watch(allRecordsProvider.future);
  final (allCounters, all) = await (counters, records).wait;
  return DhikrDaySummary.of(date: date, counters: allCounters, records: all);
}
