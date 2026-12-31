import '../../../core/preferences/app_preferences_repository.dart';
import '../domain/quran_text_size.dart';

class StoredQuranTextSizeRepository implements QuranTextSizeRepository {
  const StoredQuranTextSizeRepository(this._preferences);

  static const _key = 'quran.text_size';

  final AppPreferencesRepository _preferences;

  @override
  Stream<QuranTextSize> watch() => _preferences
      .watch({_key})
      .map(
        (stored) =>
            QuranTextSize.values.asNameMap()[stored.firstOrNull?.value] ??
            QuranTextSize.medium,
      );

  @override
  Future<void> save(QuranTextSize size) =>
      _preferences.setAll({_key: size.name});
}
