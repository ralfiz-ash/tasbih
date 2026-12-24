import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'locale_controller.g.dart';

/// The language chosen in the app, or `null` to follow the device.
///
/// Held in memory only; the Settings phase adds persistence.
@Riverpod(keepAlive: true)
class LocaleController extends _$LocaleController {
  @override
  Locale? build() => null;

  void setLocale(Locale? locale) => state = locale;
}
