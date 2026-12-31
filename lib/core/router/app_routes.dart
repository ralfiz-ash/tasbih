/// Every route path in the app.
abstract final class AppRoutes {
  static const introduction = '/introduction';
  static const welcome = '/welcome';
  static const dhikr = '/dhikr';
  static const quran = '/quran';
  static const analytics = '/analytics';
  static const settings = '/settings';
  static const privacyPolicy = '/settings/privacy';

  static const history = '/history';

  static const quranSource = '/quran/source';
  static const khatmJourneys = '/khatm';
  static const newKhatm = '/khatm/new';
  static const readingHistory = '/khatm/history';

  static String counter(int id) => '/dhikr/$id';
  static String editCounter(int id) => '/dhikr/$id/edit';

  /// [place] is an ayah such as `2:255`.
  static String reader(Object place) => '/quran/read?at=$place';
  static String khatm(int id) => '/khatm/$id';
  static String editKhatm(int id) => '/khatm/$id/edit';

  /// The page to confirm a reading, optionally up to [place].
  static String recordReading(int id, [Object? place]) =>
      '/khatm/$id/record${place == null ? '' : '?to=$place'}';
}
