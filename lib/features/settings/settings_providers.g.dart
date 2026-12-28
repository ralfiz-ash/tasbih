// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reminderSettingsRepository)
final reminderSettingsRepositoryProvider =
    ReminderSettingsRepositoryProvider._();

final class ReminderSettingsRepositoryProvider
    extends
        $FunctionalProvider<
          ReminderSettingsRepository,
          ReminderSettingsRepository,
          ReminderSettingsRepository
        >
    with $Provider<ReminderSettingsRepository> {
  ReminderSettingsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderSettingsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderSettingsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReminderSettingsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReminderSettingsRepository create(Ref ref) {
    return reminderSettingsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReminderSettingsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReminderSettingsRepository>(value),
    );
  }
}

String _$reminderSettingsRepositoryHash() =>
    r'07e82988cc7b87f4d24930318ee791cd2c64ae4e';
