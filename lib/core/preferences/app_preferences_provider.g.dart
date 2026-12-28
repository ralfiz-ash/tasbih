// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_preferences_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appPreferencesRepository)
final appPreferencesRepositoryProvider = AppPreferencesRepositoryProvider._();

final class AppPreferencesRepositoryProvider
    extends
        $FunctionalProvider<
          AppPreferencesRepository,
          AppPreferencesRepository,
          AppPreferencesRepository
        >
    with $Provider<AppPreferencesRepository> {
  AppPreferencesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appPreferencesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appPreferencesRepositoryHash();

  @$internal
  @override
  $ProviderElement<AppPreferencesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppPreferencesRepository create(Ref ref) {
    return appPreferencesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppPreferencesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppPreferencesRepository>(value),
    );
  }
}

String _$appPreferencesRepositoryHash() =>
    r'6cce75836aaeac0ece343c3e08726df660778ada';
