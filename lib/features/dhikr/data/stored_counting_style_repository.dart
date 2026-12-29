import '../../../core/preferences/app_preferences_repository.dart';
import '../domain/counting_style.dart';

class StoredCountingStyleRepository implements CountingStyleRepository {
  const StoredCountingStyleRepository(this._preferences);

  static const _key = 'dhikr.counting_style';

  final AppPreferencesRepository _preferences;

  @override
  Stream<CountingStyle> watch() => _preferences
      .watch({_key})
      .map(
        (stored) =>
            CountingStyle.values.asNameMap()[stored.firstOrNull?.value] ??
            CountingStyle.ring,
      );

  @override
  Future<void> save(CountingStyle style) =>
      _preferences.setAll({_key: style.name});
}
