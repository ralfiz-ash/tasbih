/// Stored by name: never rename a value without a data migration.
enum AppAppearance { system, light, dark }

/// The user's name and display choices.
class AppSettings {
  const AppSettings({
    this.userName,
    this.appearance = AppAppearance.system,
    this.languageCode,
  });

  static const maxNameLength = 40;

  /// Null until the user has entered a name.
  final String? userName;

  final AppAppearance appearance;

  /// Null to follow the device.
  final String? languageCode;

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.userName == userName &&
      other.appearance == appearance &&
      other.languageCode == languageCode;

  @override
  int get hashCode => Object.hash(userName, appearance, languageCode);
}
