// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userDataRepository)
final userDataRepositoryProvider = UserDataRepositoryProvider._();

final class UserDataRepositoryProvider
    extends
        $FunctionalProvider<
          UserDataRepository,
          UserDataRepository,
          UserDataRepository
        >
    with $Provider<UserDataRepository> {
  UserDataRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userDataRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userDataRepositoryHash();

  @$internal
  @override
  $ProviderElement<UserDataRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UserDataRepository create(Ref ref) {
    return userDataRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserDataRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserDataRepository>(value),
    );
  }
}

String _$userDataRepositoryHash() =>
    r'188208fd7e93943f0924842c4ba7771e1c0d1aaf';

@ProviderFor(openLink)
final openLinkProvider = OpenLinkProvider._();

final class OpenLinkProvider
    extends $FunctionalProvider<OpenLink, OpenLink, OpenLink>
    with $Provider<OpenLink> {
  OpenLinkProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openLinkProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openLinkHash();

  @$internal
  @override
  $ProviderElement<OpenLink> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OpenLink create(Ref ref) {
    return openLink(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OpenLink value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OpenLink>(value),
    );
  }
}

String _$openLinkHash() => r'f667fc5f0d85eb523d6afc499d25c738a5775fbb';
