// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The records needed to show [date]: its own and those it is compared with.

@ProviderFor(dayRecords)
final dayRecordsProvider = DayRecordsFamily._();

/// The records needed to show [date]: its own and those it is compared with.

final class DayRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrDailyRecord>>,
          List<DhikrDailyRecord>,
          Stream<List<DhikrDailyRecord>>
        >
    with
        $FutureModifier<List<DhikrDailyRecord>>,
        $StreamProvider<List<DhikrDailyRecord>> {
  /// The records needed to show [date]: its own and those it is compared with.
  DayRecordsProvider._({
    required DayRecordsFamily super.from,
    required LocalDate super.argument,
  }) : super(
         retry: null,
         name: r'dayRecordsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dayRecordsHash();

  @override
  String toString() {
    return r'dayRecordsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<DhikrDailyRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DhikrDailyRecord>> create(Ref ref) {
    final argument = this.argument as LocalDate;
    return dayRecords(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DayRecordsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dayRecordsHash() => r'948cc3f15972c936cf7ea9c2d6bba86fea1a3dca';

/// The records needed to show [date]: its own and those it is compared with.

final class DayRecordsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<DhikrDailyRecord>>, LocalDate> {
  DayRecordsFamily._()
    : super(
        retry: null,
        name: r'dayRecordsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The records needed to show [date]: its own and those it is compared with.

  DayRecordsProvider call(LocalDate date) =>
      DayRecordsProvider._(argument: date, from: this);

  @override
  String toString() => r'dayRecordsProvider';
}

@ProviderFor(countedRange)
final countedRangeProvider = CountedRangeProvider._();

final class CountedRangeProvider
    extends
        $FunctionalProvider<
          AsyncValue<({LocalDate first, LocalDate last})?>,
          ({LocalDate first, LocalDate last})?,
          Stream<({LocalDate first, LocalDate last})?>
        >
    with
        $FutureModifier<({LocalDate first, LocalDate last})?>,
        $StreamProvider<({LocalDate first, LocalDate last})?> {
  CountedRangeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countedRangeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countedRangeHash();

  @$internal
  @override
  $StreamProviderElement<({LocalDate first, LocalDate last})?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<({LocalDate first, LocalDate last})?> create(Ref ref) {
    return countedRange(ref);
  }
}

String _$countedRangeHash() => r'ffd338e62ad538a31c2c0825b9ae6bb40b8626ac';

/// The days that can be selected: from the first count until today. Null while
/// nothing has been counted. Includes days after today, which exist when the
/// user has travelled west across midnight.

@ProviderFor(historyRange)
final historyRangeProvider = HistoryRangeProvider._();

/// The days that can be selected: from the first count until today. Null while
/// nothing has been counted. Includes days after today, which exist when the
/// user has travelled west across midnight.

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
  /// nothing has been counted. Includes days after today, which exist when the
  /// user has travelled west across midnight.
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

String _$historyRangeHash() => r'd9db73a47cf2ba9e9fa50edad2f30606c995a2c3';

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

String _$daySummaryHash() => r'8c68db822fe44e4b5bfdec961ca9af7a5c40a06c';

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
