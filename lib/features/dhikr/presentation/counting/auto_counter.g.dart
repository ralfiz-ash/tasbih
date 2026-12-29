// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_counter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Counts at a fixed pace while the counting screen is open.

@ProviderFor(AutoCounter)
final autoCounterProvider = AutoCounterFamily._();

/// Counts at a fixed pace while the counting screen is open.
final class AutoCounterProvider
    extends $NotifierProvider<AutoCounter, AutoCounterState> {
  /// Counts at a fixed pace while the counting screen is open.
  AutoCounterProvider._({
    required AutoCounterFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'autoCounterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$autoCounterHash();

  @override
  String toString() {
    return r'autoCounterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AutoCounter create() => AutoCounter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AutoCounterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AutoCounterState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AutoCounterProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$autoCounterHash() => r'fc05dfc663076e21561ba1c4910ecb32579b681c';

/// Counts at a fixed pace while the counting screen is open.

final class AutoCounterFamily extends $Family
    with
        $ClassFamilyOverride<
          AutoCounter,
          AutoCounterState,
          AutoCounterState,
          AutoCounterState,
          int
        > {
  AutoCounterFamily._()
    : super(
        retry: null,
        name: r'autoCounterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Counts at a fixed pace while the counting screen is open.

  AutoCounterProvider call(int counterId) =>
      AutoCounterProvider._(argument: counterId, from: this);

  @override
  String toString() => r'autoCounterProvider';
}

/// Counts at a fixed pace while the counting screen is open.

abstract class _$AutoCounter extends $Notifier<AutoCounterState> {
  late final _$args = ref.$arg as int;
  int get counterId => _$args;

  AutoCounterState build(int counterId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AutoCounterState, AutoCounterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AutoCounterState, AutoCounterState>,
              AutoCounterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
