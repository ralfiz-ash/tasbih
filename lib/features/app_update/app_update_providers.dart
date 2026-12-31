import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'data/app_store_update_repository.dart';
import 'data/play_store_update_repository.dart';
import 'domain/app_update.dart';

part 'app_update_providers.g.dart';

/// The version of the installed app, which comes from pubspec.yaml.
@Riverpod(keepAlive: true)
Future<String> appVersion(Ref ref) async =>
    (await PackageInfo.fromPlatform()).version;

@Riverpod(keepAlive: true)
AppUpdateRepository appUpdateRepository(Ref ref) =>
    defaultTargetPlatform == TargetPlatform.iOS
    ? AppStoreUpdateRepository(
        countryCode:
            WidgetsBinding.instance.platformDispatcher.locale.countryCode,
      )
    : const PlayStoreUpdateRepository();

/// The update waiting in the store, or null. Invalidate it to ask again.
@Riverpod(keepAlive: true)
Future<AppUpdate?> availableUpdate(Ref ref) =>
    ref.watch(appUpdateRepositoryProvider).check();
