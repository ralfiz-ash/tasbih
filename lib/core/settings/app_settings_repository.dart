import '../error/storage_exception.dart';
import '../preferences/app_preferences_repository.dart';
import 'app_settings.dart';

/// Failures are reported as StorageException.
abstract interface class AppSettingsRepository {
  Stream<AppSettings> watch();

  /// Throws InvalidRecordException when [name] is blank or too long.
  Future<void> setUserName(String name);

  Future<void> setIntroductionSeen();

  Future<void> setAppearance(AppAppearance appearance);

  /// Pass null to follow the device.
  Future<void> setLanguage(String? languageCode);

  /// Throws InvalidRecordException when [goal] is not from 1 to
  /// [AppSettings.maxDailyGoal].
  Future<void> setDefaultDailyGoal(int goal);
}

/// Keeps settings in the AppPreferences table, on this device only.
class StoredAppSettingsRepository implements AppSettingsRepository {
  const StoredAppSettingsRepository(this._preferences);

  static const userNameKey = 'user.name';
  static const introductionSeenKey = 'app.introduction_seen';
  static const appearanceKey = 'app.appearance';
  static const languageKey = 'app.language';
  static const defaultDailyGoalKey = 'dhikr.default_daily_goal';

  final AppPreferencesRepository _preferences;

  @override
  Stream<AppSettings> watch() => _preferences
      .watch({
        userNameKey,
        introductionSeenKey,
        appearanceKey,
        languageKey,
        defaultDailyGoalKey,
      })
      .map((stored) {
        final values = {for (final p in stored) p.key: p.value};
        return AppSettings(
          userName: values[userNameKey],
          introductionSeen: values[introductionSeenKey] == 'true',
          appearance:
              AppAppearance.values.asNameMap()[values[appearanceKey]] ??
              AppAppearance.system,
          languageCode: values[languageKey],
          defaultDailyGoal:
              int.tryParse(values[defaultDailyGoalKey] ?? '') ??
              AppSettings.initialDailyGoal,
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
  Future<void> setIntroductionSeen() =>
      _preferences.setAll({introductionSeenKey: 'true'});

  @override
  Future<void> setAppearance(AppAppearance appearance) =>
      _preferences.setAll({appearanceKey: appearance.name});

  @override
  Future<void> setLanguage(String? languageCode) => languageCode == null
      ? _preferences.remove(languageKey)
      : _preferences.setAll({languageKey: languageCode});

  @override
  Future<void> setDefaultDailyGoal(int goal) async {
    if (goal < 1 || goal > AppSettings.maxDailyGoal) {
      throw const InvalidRecordException('The daily goal is out of range');
    }
    await _preferences.setAll({defaultDailyGoalKey: '$goal'});
  }
}
