import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/database/app_database.dart';
import 'data/drift_user_data_repository.dart';
import 'domain/user_data_repository.dart';

part 'privacy_providers.g.dart';

/// Opens a link in the app that handles it. Returns whether there was one.
typedef OpenLink = Future<bool> Function(Uri link);

@Riverpod(keepAlive: true)
UserDataRepository userDataRepository(Ref ref) =>
    DriftUserDataRepository(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
OpenLink openLink(Ref ref) => _openLink;

Future<bool> _openLink(Uri link) async {
  try {
    return await launchUrl(link, mode: LaunchMode.externalApplication);
  } on PlatformException {
    return false;
  }
}
