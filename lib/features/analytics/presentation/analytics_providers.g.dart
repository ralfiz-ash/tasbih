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

String _$recentRecordsHash() => r'1b96d12933d536a958080ecc4d36aba894132e9c';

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
          AsyncValue<DhikrSummary>,
          DhikrSummary,
          FutureOr<DhikrSummary>
        >
    with $FutureModifier<DhikrSummary>, $FutureProvider<DhikrSummary> {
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
  $FutureProviderElement<DhikrSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DhikrSummary> create(Ref ref) {
    return dhikrSummary(ref);
  }
}

String _$dhikrSummaryHash() => r'a802ab00af63fbaa781514b4af09b73490548675';
