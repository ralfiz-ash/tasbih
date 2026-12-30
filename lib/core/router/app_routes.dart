/// Every route path in the app.
abstract final class AppRoutes {
  static const welcome = '/welcome';
  static const dhikr = '/dhikr';
  static const quran = '/quran';
  static const analytics = '/analytics';
  static const settings = '/settings';

  static const history = '/history';

  static String counter(int id) => '/dhikr/$id';
  static String editCounter(int id) => '/dhikr/$id/edit';
}
