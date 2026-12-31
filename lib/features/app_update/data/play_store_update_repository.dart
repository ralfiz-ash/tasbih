import 'package:flutter/services.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/app_update.dart';

/// Asks Google Play, which also downloads and installs the update. Play does
/// the networking, so the app needs no internet permission.
///
/// Only works for an app that was installed from Google Play.
class PlayStoreUpdateRepository implements AppUpdateRepository {
  const PlayStoreUpdateRepository();

  @override
  Future<AppUpdate?> check() async {
    final info = await InAppUpdate.checkForUpdate();
    return switch (info.updateAvailability) {
      UpdateAvailability.updateAvailable ||
      // Started earlier and not finished, so it is offered again.
      UpdateAvailability.developerTriggeredUpdateInProgress => AppUpdate(
        id: '${info.availableVersionCode}',
        storeUrl: Uri.https('play.google.com', '/store/apps/details', {
          'id': info.packageName,
        }),
      ),
      _ => null,
    };
  }

  @override
  Future<bool> start(AppUpdate update) async {
    try {
      // Play accepts the result of a check only once, so ask again.
      final info = await InAppUpdate.checkForUpdate();
      if (info.immediateUpdateAllowed) {
        final result = await InAppUpdate.performImmediateUpdate();
        if (result != AppUpdateResult.inAppUpdateFailed) return true;
      }
    } on PlatformException {
      // The store page below still works.
    }
    return launchUrl(update.storeUrl, mode: LaunchMode.externalApplication);
  }
}
