import '../../../core/preferences/app_preferences_repository.dart';
import '../domain/ayah_ref.dart';
import '../domain/quran_repositories.dart';

class StoredReadingPositionRepository implements ReadingPositionRepository {
  const StoredReadingPositionRepository(this._preferences);

  static const _key = 'quran.last_read';

  final AppPreferencesRepository _preferences;

  @override
  Stream<AyahRef?> watch() => _preferences
      .watch({_key})
      .map((stored) => AyahRef.tryParse(stored.firstOrNull?.value ?? ''));

  @override
  Future<void> save(AyahRef ref) => _preferences.setAll({_key: '$ref'});
}
