// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counting_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Runs the counting session of the open counting screen.
///
/// The counts themselves come from the database streams, so the screen always
/// shows what was saved.

@ProviderFor(CountingController)
final countingControllerProvider = CountingControllerFamily._();

/// Runs the counting session of the open counting screen.
///
/// The counts themselves come from the database streams, so the screen always
/// shows what was saved.
final class CountingControllerProvider
    extends $NotifierProvider<CountingController, CountingState> {
  /// Runs the counting session of the open counting screen.
  ///
  /// The counts themselves come from the database streams, so the screen always
  /// shows what was saved.
  CountingControllerProvider._({
    required CountingControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'countingControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countingControllerHash();

  @override
  String toString() {
    return r'countingControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CountingController create() => CountingController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountingState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CountingControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countingControllerHash() =>
    r'881107a86ea9812a46512542a90d14507c109764';

/// Runs the counting session of the open counting screen.
///
/// The counts themselves come from the database streams, so the screen always
/// shows what was saved.

final class CountingControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CountingController,
          CountingState,
          CountingState,
          CountingState,
          int
        > {
  CountingControllerFamily._()
    : super(
        retry: null,
        name: r'countingControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Runs the counting session of the open counting screen.
  ///
  /// The counts themselves come from the database streams, so the screen always
  /// shows what was saved.

  CountingControllerProvider call(int counterId) =>
      CountingControllerProvider._(argument: counterId, from: this);

  @override
  String toString() => r'countingControllerProvider';
}

/// Runs the counting session of the open counting screen.
///
/// The counts themselves come from the database streams, so the screen always
/// shows what was saved.

abstract class _$CountingController extends $Notifier<CountingState> {
  late final _$args = ref.$arg as int;
  int get counterId => _$args;

  CountingState build(int counterId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CountingState, CountingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CountingState, CountingState>,
              CountingState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
