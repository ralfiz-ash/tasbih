// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The language chosen in the app, or `null` to follow the device.
///
/// Held in memory only; the Settings phase adds persistence.

@ProviderFor(LocaleController)
final localeControllerProvider = LocaleControllerProvider._();

/// The language chosen in the app, or `null` to follow the device.
///
/// Held in memory only; the Settings phase adds persistence.
final class LocaleControllerProvider
    extends $NotifierProvider<LocaleController, Locale?> {
  /// The language chosen in the app, or `null` to follow the device.
  ///
  /// Held in memory only; the Settings phase adds persistence.
  LocaleControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localeControllerHash();

  @$internal
  @override
  LocaleController create() => LocaleController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale?>(value),
    );
  }
}

String _$localeControllerHash() => r'e4d0fa49dd5ce82781813ee90666612f088cf486';

/// The language chosen in the app, or `null` to follow the device.
///
/// Held in memory only; the Settings phase adds persistence.

abstract class _$LocaleController extends $Notifier<Locale?> {
  Locale? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Locale?, Locale?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Locale?, Locale?>,
              Locale?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
