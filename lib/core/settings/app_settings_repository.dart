import '../error/storage_exception.dart';
import '../preferences/app_preferences_repository.dart';
import 'app_settings.dart';

/// Failures are reported as StorageException.
abstract interface class AppSettingsRepository {
  Stream<AppSettings> watch();

  /// Throws InvalidRecordException when [name] is blank or too long.
  Future<void> setUserName(String name);

  Future<void> setAppearance(AppAppearance appearance);

  /// Pass null to follow the device.
  Future<void> setLanguage(String? languageCode);
}

/// Keeps settings in the AppPreferences table, on this device only.
class StoredAppSettingsRepository implements AppSettingsRepository {
  const StoredAppSettingsRepository(this._preferences);

  static const userNameKey = 'user.name';
  static const appearanceKey = 'app.appearance';
  static const languageKey = 'app.language';

  final AppPreferencesRepository _preferences;

  @override
  Stream<AppSettings> watch() => _preferences
      .watch({userNameKey, appearanceKey, languageKey})
      .map((stored) {
        final values = {for (final p in stored) p.key: p.value};
        return AppSettings(
          userName: values[userNameKey],
          appearance:
              AppAppearance.values.asNameMap()[values[appearanceKey]] ??
              AppAppearance.system,
          languageCode: values[languageKey],
        );
      });

  @override
  Future<void> setUserName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed.length > AppSettings.maxNameLength) {
      throw const InvalidRecordException('The name is blank or too long');
    }
    await _preferences.setAll({userNameKey: trimmed});
  }

  @override
  Future<void> setAppearance(AppAppearance appearance) =>
      _preferences.setAll({appearanceKey: appearance.name});

  @override
  Future<void> setLanguage(String? languageCode) => languageCode == null
      ? _preferences.remove(languageKey)
      : _preferences.setAll({languageKey: languageCode});
}
