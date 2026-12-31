import 'dart:convert';
import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/app_update.dart';
import '../domain/app_version.dart';

/// Asks Apple's public lookup service for the version in the App Store. Only
/// the bundle identifier and the region of the device are sent.
class AppStoreUpdateRepository implements AppUpdateRepository {
  const AppStoreUpdateRepository({required this.countryCode});

  static const _timeout = Duration(seconds: 10);

  /// The store to ask; without one Apple uses the store of the United States.
  final String? countryCode;

  @override
  Future<AppUpdate?> check() async {
    final app = await PackageInfo.fromPlatform();
    final client = HttpClient()..connectionTimeout = _timeout;
    try {
      final body = await _get(
        client,
        Uri.https('itunes.apple.com', '/lookup', {
          'bundleId': app.packageName,
          'country': ?countryCode,
        }),
      ).timeout(_timeout);
      return parseAppStoreLookup(
        body,
        installedVersion: app.version,
        systemVersion: Platform.operatingSystemVersion,
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<String> _get(HttpClient client, Uri url) async {
    final response = await (await client.getUrl(url)).close();
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('Status ${response.statusCode}', uri: url);
    }
    return utf8.decodeStream(response);
  }

  @override
  Future<bool> start(AppUpdate update) =>
      launchUrl(update.storeUrl, mode: LaunchMode.externalApplication);
}

/// The update in an answer of the lookup service. Null if the app is not in the
/// store, is not newer, or needs a newer system than this device has.
AppUpdate? parseAppStoreLookup(
  String body, {
  required String installedVersion,
  required String systemVersion,
}) {
  switch (jsonDecode(body)) {
    case {'results': []}:
      return null;
    case {
      'results': [
        {
          'version': final String version,
          'trackViewUrl': final String storeUrl,
          'minimumOsVersion': final String minimumSystem,
        },
        ...,
      ],
    }:
      final usable =
          compareVersions(version, installedVersion) > 0 &&
          compareVersions(systemVersion, minimumSystem) >= 0;
      return usable
          ? AppUpdate(id: version, storeUrl: Uri.parse(storeUrl))
          : null;
    default:
      throw const FormatException('Unknown answer from the App Store');
  }
}
