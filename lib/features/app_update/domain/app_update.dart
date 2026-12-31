/// A newer version of the app in the store of this device.
class AppUpdate {
  const AppUpdate({required this.id, required this.storeUrl});

  /// Tells one update from the next: the version on iOS, the build number on
  /// Android, where the store does not name the version.
  final String id;

  final Uri storeUrl;
}

abstract interface class AppUpdateRepository {
  /// The update offered to this device, or null if it has the latest version.
  ///
  /// Throws when the store cannot be asked, for example without a connection.
  Future<AppUpdate?> check();

  /// Starts [update], or opens its store page. Returns whether that worked;
  /// the user declining it in the store's own dialog counts as worked.
  Future<bool> start(AppUpdate update);
}
