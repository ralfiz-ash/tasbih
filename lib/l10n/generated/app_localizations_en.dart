// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Tasbih';

  @override
  String get navDhikr => 'Dhikr';

  @override
  String get navQuran => 'Quran';

  @override
  String get navAnalytics => 'Analytics';

  @override
  String get navSettings => 'Settings';

  @override
  String get dhikrPlaceholder => 'Your dhikr counters will appear here.';

  @override
  String get quranPlaceholder =>
      'Quran reading and khatm progress will appear here.';

  @override
  String get analyticsPlaceholder =>
      'Your dhikr history and charts will appear here.';

  @override
  String get settingsPlaceholder =>
      'Language, theme and reminder options will appear here.';

  @override
  String get pageNotFound => 'This page could not be found.';

  @override
  String get backToHome => 'Back to Dhikr';
}
