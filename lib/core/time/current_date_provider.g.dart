// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_date_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Today on the user's calendar, updated while something listens to it.
///
/// It refreshes when the app returns to the foreground, which covers time zone
/// and clock changes, and once at the next local midnight, for users who are
/// counting as the day changes. It does not poll.

@ProviderFor(CurrentDate)
final currentDateProvider = CurrentDateProvider._();

/// Today on the user's calendar, updated while something listens to it.
///
/// It refreshes when the app returns to the foreground, which covers time zone
/// and clock changes, and once at the next local midnight, for users who are
/// counting as the day changes. It does not poll.
final class CurrentDateProvider
    extends $NotifierProvider<CurrentDate, LocalDate> {
  /// Today on the user's calendar, updated while something listens to it.
  ///
  /// It refreshes when the app returns to the foreground, which covers time zone
  /// and clock changes, and once at the next local midnight, for users who are
  /// counting as the day changes. It does not poll.
  CurrentDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentDateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentDateHash();

  @$internal
  @override
  CurrentDate create() => CurrentDate();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalDate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalDate>(value),
    );
  }
}

String _$currentDateHash() => r'f79bd67608395d40db9ba3da5c8595d4061dc2ca';

/// Today on the user's calendar, updated while something listens to it.
///
/// It refreshes when the app returns to the foreground, which covers time zone
/// and clock changes, and once at the next local midnight, for users who are
/// counting as the day changes. It does not poll.

abstract class _$CurrentDate extends $Notifier<LocalDate> {
  LocalDate build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LocalDate, LocalDate>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LocalDate, LocalDate>,
              LocalDate,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
