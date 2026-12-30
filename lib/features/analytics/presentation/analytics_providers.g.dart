// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The repetitions of each counter during [range], by counter id.

@ProviderFor(rangeCounts)
final rangeCountsProvider = RangeCountsFamily._();

/// The repetitions of each counter during [range], by counter id.

final class RangeCountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<int, int>>,
          Map<int, int>,
          Stream<Map<int, int>>
        >
    with $FutureModifier<Map<int, int>>, $StreamProvider<Map<int, int>> {
  /// The repetitions of each counter during [range], by counter id.
  RangeCountsProvider._({
    required RangeCountsFamily super.from,
    required SummaryRange super.argument,
  }) : super(
         retry: null,
         name: r'rangeCountsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rangeCountsHash();

  @override
  String toString() {
    return r'rangeCountsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Map<int, int>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<int, int>> create(Ref ref) {
    final argument = this.argument as SummaryRange;
    return rangeCounts(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RangeCountsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rangeCountsHash() => r'479a03b41f19c7ef20ddbf54488b51b37889cb71';

/// The repetitions of each counter during [range], by counter id.

final class RangeCountsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Map<int, int>>, SummaryRange> {
  RangeCountsFamily._()
    : super(
        retry: null,
        name: r'rangeCountsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The repetitions of each counter during [range], by counter id.

  RangeCountsProvider call(SummaryRange range) =>
      RangeCountsProvider._(argument: range, from: this);

  @override
  String toString() => r'rangeCountsProvider';
}

@ProviderFor(activeCounters)
final activeCountersProvider = ActiveCountersProvider._();

final class ActiveCountersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrCounter>>,
          List<DhikrCounter>,
          Stream<List<DhikrCounter>>
        >
    with
        $FutureModifier<List<DhikrCounter>>,
        $StreamProvider<List<DhikrCounter>> {
  ActiveCountersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeCountersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeCountersHash();

  @$internal
  @override
  $StreamProviderElement<List<DhikrCounter>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DhikrCounter>> create(Ref ref) {
    return activeCounters(ref);
  }
}

String _$activeCountersHash() => r'8e654c3594ba661f118fb441d753482a044e43e1';

@ProviderFor(dhikrSummary)
final dhikrSummaryProvider = DhikrSummaryProvider._();

final class DhikrSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<SummaryRange, RangeSummary>>,
          Map<SummaryRange, RangeSummary>,
          FutureOr<Map<SummaryRange, RangeSummary>>
        >
    with
        $FutureModifier<Map<SummaryRange, RangeSummary>>,
        $FutureProvider<Map<SummaryRange, RangeSummary>> {
  DhikrSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dhikrSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dhikrSummaryHash();

  @$internal
  @override
  $FutureProviderElement<Map<SummaryRange, RangeSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<SummaryRange, RangeSummary>> create(Ref ref) {
    return dhikrSummary(ref);
  }
}

String _$dhikrSummaryHash() => r'166341d50d66a181f028eceadafd8dfacc2777ee';
