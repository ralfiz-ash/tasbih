// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(calendarPreferencesRepository)
final calendarPreferencesRepositoryProvider =
    CalendarPreferencesRepositoryProvider._();

final class CalendarPreferencesRepositoryProvider
    extends
        $FunctionalProvider<
          CalendarPreferencesRepository,
          CalendarPreferencesRepository,
          CalendarPreferencesRepository
        >
    with $Provider<CalendarPreferencesRepository> {
  CalendarPreferencesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarPreferencesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarPreferencesRepositoryHash();

  @$internal
  @override
  $ProviderElement<CalendarPreferencesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalendarPreferencesRepository create(Ref ref) {
    return calendarPreferencesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarPreferencesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarPreferencesRepository>(
        value,
      ),
    );
  }
}

String _$calendarPreferencesRepositoryHash() =>
    r'049917af47868e9854302bba73e5740df5fda3aa';

@ProviderFor(calendarPreferences)
final calendarPreferencesProvider = CalendarPreferencesProvider._();

final class CalendarPreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<CalendarPreferences>,
          CalendarPreferences,
          Stream<CalendarPreferences>
        >
    with
        $FutureModifier<CalendarPreferences>,
        $StreamProvider<CalendarPreferences> {
  CalendarPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarPreferencesHash();

  @$internal
  @override
  $StreamProviderElement<CalendarPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<CalendarPreferences> create(Ref ref) {
    return calendarPreferences(ref);
  }
}

String _$calendarPreferencesHash() =>
    r'29e34c216e45e6418cbe185f65ae0ece53059e1b';

/// Asynchronous because it waits for the saved preferences; using the defaults
/// meanwhile would briefly show a wrong date.

@ProviderFor(hijriCalendarService)
final hijriCalendarServiceProvider = HijriCalendarServiceProvider._();

/// Asynchronous because it waits for the saved preferences; using the defaults
/// meanwhile would briefly show a wrong date.

final class HijriCalendarServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<HijriCalendarService>,
          HijriCalendarService,
          FutureOr<HijriCalendarService>
        >
    with
        $FutureModifier<HijriCalendarService>,
        $FutureProvider<HijriCalendarService> {
  /// Asynchronous because it waits for the saved preferences; using the defaults
  /// meanwhile would briefly show a wrong date.
  HijriCalendarServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hijriCalendarServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hijriCalendarServiceHash();

  @$internal
  @override
  $FutureProviderElement<HijriCalendarService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HijriCalendarService> create(Ref ref) {
    return hijriCalendarService(ref);
  }
}

String _$hijriCalendarServiceHash() =>
    r'fd51a2040b4276b3ac1b56f4150aa7e188897e31';

/// Today's Hijri date; follows the current day and the preferences.

@ProviderFor(currentHijriDate)
final currentHijriDateProvider = CurrentHijriDateProvider._();

/// Today's Hijri date; follows the current day and the preferences.

final class CurrentHijriDateProvider
    extends
        $FunctionalProvider<
          AsyncValue<HijriDate>,
          HijriDate,
          FutureOr<HijriDate>
        >
    with $FutureModifier<HijriDate>, $FutureProvider<HijriDate> {
  /// Today's Hijri date; follows the current day and the preferences.
  CurrentHijriDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentHijriDateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentHijriDateHash();

  @$internal
  @override
  $FutureProviderElement<HijriDate> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<HijriDate> create(Ref ref) {
    return currentHijriDate(ref);
  }
}

String _$currentHijriDateHash() => r'b06a214e094f2cbf990473eb27aff52bdf8d72dd';
