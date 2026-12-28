import 'app_preference.dart';

/// Stores small settings as text.
///
/// Wrap it in a typed repository, as CalendarPreferencesRepository does,
/// instead of using keys directly in a feature. Failures are reported as
/// StorageException.
abstract interface class AppPreferencesRepository {
  Future<AppPreference?> get(String key);

  /// The stored preferences among [keys]; missing ones are left out.
  Stream<List<AppPreference>> watch(Set<String> keys);

  /// Saves all [values] or, on failure, none of them.
  Future<void> setAll(Map<String, String> values);

  Future<void> remove(String key);
}
