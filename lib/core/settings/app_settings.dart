/// Stored by name: never rename a value without a data migration.
enum AppAppearance { system, light, dark }

/// The user's name and display choices.
class AppSettings {
  const AppSettings({
    this.userName,
    this.introductionSeen = false,
    this.appearance = AppAppearance.system,
    this.languageCode,
    this.defaultDailyGoal = initialDailyGoal,
  });

  static const maxNameLength = 40;
  static const initialDailyGoal = 500;
  static const maxDailyGoal = 999999999;

  /// Null until the user has entered a name.
  final String? userName;

  /// Whether the introduction of the first start was read or skipped.
  final bool introductionSeen;

  final AppAppearance appearance;

  /// Null to follow the device.
  final String? languageCode;

  /// Repetitions a day that Analytics compares with while no dhikr has a daily
  /// goal of its own.
  final int defaultDailyGoal;

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.userName == userName &&
      other.introductionSeen == introductionSeen &&
      other.appearance == appearance &&
      other.languageCode == languageCode &&
      other.defaultDailyGoal == defaultDailyGoal;

  @override
  int get hashCode => Object.hash(
    userName,
    introductionSeen,
    appearance,
    languageCode,
    defaultDailyGoal,
  );
}
