// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dhikr_view_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dhikrCounters)
final dhikrCountersProvider = DhikrCountersProvider._();

final class DhikrCountersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrCounter>>,
          List<DhikrCounter>,
          Stream<List<DhikrCounter>>
        >
    with
        $FutureModifier<List<DhikrCounter>>,
        $StreamProvider<List<DhikrCounter>> {
  DhikrCountersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dhikrCountersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dhikrCountersHash();

  @$internal
  @override
  $StreamProviderElement<List<DhikrCounter>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DhikrCounter>> create(Ref ref) {
    return dhikrCounters(ref);
  }
}

String _$dhikrCountersHash() => r'47625c64208bf981767078ab5131e0c33a4bcdcc';

/// Today's count by counter id; starts over when the day changes.

@ProviderFor(todayCounts)
final todayCountsProvider = TodayCountsProvider._();

/// Today's count by counter id; starts over when the day changes.

final class TodayCountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<int, int>>,
          Map<int, int>,
          Stream<Map<int, int>>
        >
    with $FutureModifier<Map<int, int>>, $StreamProvider<Map<int, int>> {
  /// Today's count by counter id; starts over when the day changes.
  TodayCountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayCountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayCountsHash();

  @$internal
  @override
  $StreamProviderElement<Map<int, int>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<int, int>> create(Ref ref) {
    return todayCounts(ref);
  }
}

String _$todayCountsHash() => r'0d6a2f45193b505e345f5276d7d4fa823121a934';

@ProviderFor(dhikrOverviews)
final dhikrOverviewsProvider = DhikrOverviewsProvider._();

final class DhikrOverviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrCounterOverview>>,
          List<DhikrCounterOverview>,
          FutureOr<List<DhikrCounterOverview>>
        >
    with
        $FutureModifier<List<DhikrCounterOverview>>,
        $FutureProvider<List<DhikrCounterOverview>> {
  DhikrOverviewsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dhikrOverviewsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dhikrOverviewsHash();

  @$internal
  @override
  $FutureProviderElement<List<DhikrCounterOverview>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DhikrCounterOverview>> create(Ref ref) {
    return dhikrOverviews(ref);
  }
}

String _$dhikrOverviewsHash() => r'26d716c96accd9652cc7cccd106ad15b9d178c1d';

/// Null when the counter does not exist.

@ProviderFor(dhikrOverview)
final dhikrOverviewProvider = DhikrOverviewFamily._();

/// Null when the counter does not exist.

final class DhikrOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<DhikrCounterOverview?>,
          DhikrCounterOverview?,
          FutureOr<DhikrCounterOverview?>
        >
    with
        $FutureModifier<DhikrCounterOverview?>,
        $FutureProvider<DhikrCounterOverview?> {
  /// Null when the counter does not exist.
  DhikrOverviewProvider._({
    required DhikrOverviewFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'dhikrOverviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dhikrOverviewHash();

  @override
  String toString() {
    return r'dhikrOverviewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DhikrCounterOverview?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DhikrCounterOverview?> create(Ref ref) {
    final argument = this.argument as int;
    return dhikrOverview(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DhikrOverviewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dhikrOverviewHash() => r'a12252d54320b577df71cf9be1f24432e4f21210';

/// Null when the counter does not exist.

final class DhikrOverviewFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DhikrCounterOverview?>, int> {
  DhikrOverviewFamily._()
    : super(
        retry: null,
        name: r'dhikrOverviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Null when the counter does not exist.

  DhikrOverviewProvider call(int counterId) =>
      DhikrOverviewProvider._(argument: counterId, from: this);

  @override
  String toString() => r'dhikrOverviewProvider';
}

@ProviderFor(dhikrPresets)
final dhikrPresetsProvider = DhikrPresetsProvider._();

final class DhikrPresetsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhikrPreset>>,
          List<DhikrPreset>,
          Stream<List<DhikrPreset>>
        >
    with
        $FutureModifier<List<DhikrPreset>>,
        $StreamProvider<List<DhikrPreset>> {
  DhikrPresetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dhikrPresetsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dhikrPresetsHash();

  @$internal
  @override
  $StreamProviderElement<List<DhikrPreset>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DhikrPreset>> create(Ref ref) {
    return dhikrPresets(ref);
  }
}

String _$dhikrPresetsHash() => r'ccaa3138ae37b0c8c6591cb34166b15fd4150506';

@ProviderFor(countingStyle)
final countingStyleProvider = CountingStyleProvider._();

final class CountingStyleProvider
    extends
        $FunctionalProvider<
          AsyncValue<CountingStyle>,
          CountingStyle,
          Stream<CountingStyle>
        >
    with $FutureModifier<CountingStyle>, $StreamProvider<CountingStyle> {
  CountingStyleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countingStyleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countingStyleHash();

  @$internal
  @override
  $StreamProviderElement<CountingStyle> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<CountingStyle> create(Ref ref) {
    return countingStyle(ref);
  }
}

String _$countingStyleHash() => r'8c3e6e4707aaa34b0424eefdfd0b742f421aee10';
