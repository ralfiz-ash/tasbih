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
