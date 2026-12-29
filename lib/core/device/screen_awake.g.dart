// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screen_awake.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(setScreenAwake)
final setScreenAwakeProvider = SetScreenAwakeProvider._();

final class SetScreenAwakeProvider
    extends $FunctionalProvider<SetScreenAwake, SetScreenAwake, SetScreenAwake>
    with $Provider<SetScreenAwake> {
  SetScreenAwakeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'setScreenAwakeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$setScreenAwakeHash();

  @$internal
  @override
  $ProviderElement<SetScreenAwake> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SetScreenAwake create(Ref ref) {
    return setScreenAwake(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SetScreenAwake value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SetScreenAwake>(value),
    );
  }
}

String _$setScreenAwakeHash() => r'719c3c82043433534c438367fcac8296d48865c6';
