// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every daily record, oldest first. Includes days after today, which exist
/// when the user has travelled west across midnight.

@ProviderFor(allRecords)
final allRecordsProvider = AllRecordsProvider._();

/// Every daily record, oldest first. Includes days after today, which exist
/// when the user has travelled west across midnight.

final class AllRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrDailyRecord>>,
          List<DhikrDailyRecord>,
          Stream<List<DhikrDailyRecord>>
        >
    with
        $FutureModifier<List<DhikrDailyRecord>>,
        $StreamProvider<List<DhikrDailyRecord>> {
  /// Every daily record, oldest first. Includes days after today, which exist
  /// when the user has travelled west across midnight.
  AllRecordsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'allRecordsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$allRecordsHash();

  @$internal
  @override
  $StreamProviderElement<List<DhikrDailyRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DhikrDailyRecord>> create(Ref ref) {
    return allRecords(ref);
  }
}

String _$allRecordsHash() => r'8c711e5ac2fcf692f5911f5a2ed260708be55371';

/// The days that can be selected: from the first count until today. Null while
/// nothing has been counted.

@ProviderFor(historyRange)
final historyRangeProvider = HistoryRangeProvider._();

/// The days that can be selected: from the first count until today. Null while
/// nothing has been counted.

final class HistoryRangeProvider
    extends
        $FunctionalProvider<
          AsyncValue<({LocalDate first, LocalDate last})?>,
          ({LocalDate first, LocalDate last})?,
          FutureOr<({LocalDate first, LocalDate last})?>
        >
    with
        $FutureModifier<({LocalDate first, LocalDate last})?>,
        $FutureProvider<({LocalDate first, LocalDate last})?> {
  /// The days that can be selected: from the first count until today. Null while
  /// nothing has been counted.
  HistoryRangeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'historyRangeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$historyRangeHash();

  @$internal
  @override
  $FutureProviderElement<({LocalDate first, LocalDate last})?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<({LocalDate first, LocalDate last})?> create(Ref ref) {
    return historyRange(ref);
  }
}

String _$historyRangeHash() => r'f10b2608d00f507ad4e9b0bf56935b45ffeec095';

@ProviderFor(daySummary)
final daySummaryProvider = DaySummaryFamily._();

final class DaySummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<DhikrDaySummary>,
          DhikrDaySummary,
          FutureOr<DhikrDaySummary>
        >
    with $FutureModifier<DhikrDaySummary>, $FutureProvider<DhikrDaySummary> {
  DaySummaryProvider._({
    required DaySummaryFamily super.from,
    required LocalDate super.argument,
  }) : super(
         retry: null,
         name: r'daySummaryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$daySummaryHash();

  @override
  String toString() {
    return r'daySummaryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DhikrDaySummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DhikrDaySummary> create(Ref ref) {
    final argument = this.argument as LocalDate;
    return daySummary(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DaySummaryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$daySummaryHash() => r'857117b08ab0c329faae26f41303fa3642a4e6be';

final class DaySummaryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DhikrDaySummary>, LocalDate> {
  DaySummaryFamily._()
    : super(
        retry: null,
        name: r'daySummaryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DaySummaryProvider call(LocalDate date) =>
      DaySummaryProvider._(argument: date, from: this);

  @override
  String toString() => r'daySummaryProvider';
}
