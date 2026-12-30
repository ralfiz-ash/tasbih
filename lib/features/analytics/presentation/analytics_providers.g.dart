// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recentRecords)
final recentRecordsProvider = RecentRecordsProvider._();

final class RecentRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrDailyRecord>>,
          List<DhikrDailyRecord>,
          Stream<List<DhikrDailyRecord>>
        >
    with
        $FutureModifier<List<DhikrDailyRecord>>,
        $StreamProvider<List<DhikrDailyRecord>> {
  RecentRecordsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentRecordsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentRecordsHash();

  @$internal
  @override
  $StreamProviderElement<List<DhikrDailyRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DhikrDailyRecord>> create(Ref ref) {
    return recentRecords(ref);
  }
}

String _$recentRecordsHash() => r'aef0b9550dbce1acd4c3b5886b098aced0dac469';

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

String _$dhikrSummaryHash() => r'afe6d827f24b6a254bf487565b1d55ba1dd9b73a';
