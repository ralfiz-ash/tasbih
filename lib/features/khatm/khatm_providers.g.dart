// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'khatm_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(khatmJourneyRepository)
final khatmJourneyRepositoryProvider = KhatmJourneyRepositoryProvider._();

final class KhatmJourneyRepositoryProvider
    extends
        $FunctionalProvider<
          KhatmJourneyRepository,
          KhatmJourneyRepository,
          KhatmJourneyRepository
        >
    with $Provider<KhatmJourneyRepository> {
  KhatmJourneyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'khatmJourneyRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$khatmJourneyRepositoryHash();

  @$internal
  @override
  $ProviderElement<KhatmJourneyRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  KhatmJourneyRepository create(Ref ref) {
    return khatmJourneyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KhatmJourneyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KhatmJourneyRepository>(value),
    );
  }
}

String _$khatmJourneyRepositoryHash() =>
    r'9987ec8dc270dadbf15f9d25af1dd94a3e975026';

@ProviderFor(khatmReadingRecordRepository)
final khatmReadingRecordRepositoryProvider =
    KhatmReadingRecordRepositoryProvider._();

final class KhatmReadingRecordRepositoryProvider
    extends
        $FunctionalProvider<
          KhatmReadingRecordRepository,
          KhatmReadingRecordRepository,
          KhatmReadingRecordRepository
        >
    with $Provider<KhatmReadingRecordRepository> {
  KhatmReadingRecordRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'khatmReadingRecordRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$khatmReadingRecordRepositoryHash();

  @$internal
  @override
  $ProviderElement<KhatmReadingRecordRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  KhatmReadingRecordRepository create(Ref ref) {
    return khatmReadingRecordRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KhatmReadingRecordRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KhatmReadingRecordRepository>(value),
    );
  }
}

String _$khatmReadingRecordRepositoryHash() =>
    r'274e26a5d30cfb8dc66244cd4a03e1438f8c8fc0';

@ProviderFor(manageKhatmJourneys)
final manageKhatmJourneysProvider = ManageKhatmJourneysProvider._();

final class ManageKhatmJourneysProvider
    extends
        $FunctionalProvider<
          ManageKhatmJourneys,
          ManageKhatmJourneys,
          ManageKhatmJourneys
        >
    with $Provider<ManageKhatmJourneys> {
  ManageKhatmJourneysProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'manageKhatmJourneysProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$manageKhatmJourneysHash();

  @$internal
  @override
  $ProviderElement<ManageKhatmJourneys> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ManageKhatmJourneys create(Ref ref) {
    return manageKhatmJourneys(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ManageKhatmJourneys value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ManageKhatmJourneys>(value),
    );
  }
}

String _$manageKhatmJourneysHash() =>
    r'577bd7e34626c62d6ff5f773df48a637a8cd1138';

@ProviderFor(recordKhatmReading)
final recordKhatmReadingProvider = RecordKhatmReadingProvider._();

final class RecordKhatmReadingProvider
    extends
        $FunctionalProvider<
          RecordKhatmReading,
          RecordKhatmReading,
          RecordKhatmReading
        >
    with $Provider<RecordKhatmReading> {
  RecordKhatmReadingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordKhatmReadingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordKhatmReadingHash();

  @$internal
  @override
  $ProviderElement<RecordKhatmReading> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecordKhatmReading create(Ref ref) {
    return recordKhatmReading(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordKhatmReading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordKhatmReading>(value),
    );
  }
}

String _$recordKhatmReadingHash() =>
    r'24eea35552605972ecc092ca23a0d3608f86499a';

/// Newest first.

@ProviderFor(khatmJourneys)
final khatmJourneysProvider = KhatmJourneysProvider._();

/// Newest first.

final class KhatmJourneysProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<KhatmJourney>>,
          List<KhatmJourney>,
          Stream<List<KhatmJourney>>
        >
    with
        $FutureModifier<List<KhatmJourney>>,
        $StreamProvider<List<KhatmJourney>> {
  /// Newest first.
  KhatmJourneysProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'khatmJourneysProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$khatmJourneysHash();

  @$internal
  @override
  $StreamProviderElement<List<KhatmJourney>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<KhatmJourney>> create(Ref ref) {
    return khatmJourneys(ref);
  }
}

String _$khatmJourneysHash() => r'212b65beda92a3d673873b5214e0d2f410736ddc';

/// The readings of all journeys, oldest first.

@ProviderFor(khatmReadings)
final khatmReadingsProvider = KhatmReadingsProvider._();

/// The readings of all journeys, oldest first.

final class KhatmReadingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<KhatmReadingRecord>>,
          List<KhatmReadingRecord>,
          Stream<List<KhatmReadingRecord>>
        >
    with
        $FutureModifier<List<KhatmReadingRecord>>,
        $StreamProvider<List<KhatmReadingRecord>> {
  /// The readings of all journeys, oldest first.
  KhatmReadingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'khatmReadingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$khatmReadingsHash();

  @$internal
  @override
  $StreamProviderElement<List<KhatmReadingRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<KhatmReadingRecord>> create(Ref ref) {
    return khatmReadings(ref);
  }
}

String _$khatmReadingsHash() => r'b0a356e703e04f8a37ec57d72764c9148ddfab26';

/// Every journey with its progress as of today, newest first.

@ProviderFor(khatmOverviews)
final khatmOverviewsProvider = KhatmOverviewsProvider._();

/// Every journey with its progress as of today, newest first.

final class KhatmOverviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<KhatmOverview>>,
          List<KhatmOverview>,
          FutureOr<List<KhatmOverview>>
        >
    with
        $FutureModifier<List<KhatmOverview>>,
        $FutureProvider<List<KhatmOverview>> {
  /// Every journey with its progress as of today, newest first.
  KhatmOverviewsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'khatmOverviewsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$khatmOverviewsHash();

  @$internal
  @override
  $FutureProviderElement<List<KhatmOverview>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<KhatmOverview>> create(Ref ref) {
    return khatmOverviews(ref);
  }
}

String _$khatmOverviewsHash() => r'744a65980847821219815e2823bd05ee13bf8010';

/// Null when the journey does not exist.

@ProviderFor(khatmOverview)
final khatmOverviewProvider = KhatmOverviewFamily._();

/// Null when the journey does not exist.

final class KhatmOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<KhatmOverview?>,
          KhatmOverview?,
          FutureOr<KhatmOverview?>
        >
    with $FutureModifier<KhatmOverview?>, $FutureProvider<KhatmOverview?> {
  /// Null when the journey does not exist.
  KhatmOverviewProvider._({
    required KhatmOverviewFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'khatmOverviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$khatmOverviewHash();

  @override
  String toString() {
    return r'khatmOverviewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<KhatmOverview?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<KhatmOverview?> create(Ref ref) {
    final argument = this.argument as int;
    return khatmOverview(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is KhatmOverviewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$khatmOverviewHash() => r'dc12d32f72d13734976bc3c125a87e6f08ec8407';

/// Null when the journey does not exist.

final class KhatmOverviewFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<KhatmOverview?>, int> {
  KhatmOverviewFamily._()
    : super(
        retry: null,
        name: r'khatmOverviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Null when the journey does not exist.

  KhatmOverviewProvider call(int journeyId) =>
      KhatmOverviewProvider._(argument: journeyId, from: this);

  @override
  String toString() => r'khatmOverviewProvider';
}

/// The journey being read now, if any. At most one is active at a time.

@ProviderFor(activeKhatm)
final activeKhatmProvider = ActiveKhatmProvider._();

/// The journey being read now, if any. At most one is active at a time.

final class ActiveKhatmProvider
    extends
        $FunctionalProvider<
          AsyncValue<KhatmOverview?>,
          KhatmOverview?,
          FutureOr<KhatmOverview?>
        >
    with $FutureModifier<KhatmOverview?>, $FutureProvider<KhatmOverview?> {
  /// The journey being read now, if any. At most one is active at a time.
  ActiveKhatmProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeKhatmProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeKhatmHash();

  @$internal
  @override
  $FutureProviderElement<KhatmOverview?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<KhatmOverview?> create(Ref ref) {
    return activeKhatm(ref);
  }
}

String _$activeKhatmHash() => r'91c1ae779994a74eeaca0ae2b10fb7e2b4f8e1cc';
