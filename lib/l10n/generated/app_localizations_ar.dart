// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تسبيح';

  @override
  String get navDhikr => 'الذكر';

  @override
  String get navQuran => 'القرآن';

  @override
  String get navAnalytics => 'الإحصائيات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get dhikrPlaceholder => 'ستظهر عدّادات الذكر هنا.';

  @override
  String get quranPlaceholder => 'ستظهر هنا قراءة القرآن ومتابعة الختمة.';

  @override
  String get analyticsPlaceholder => 'سيظهر هنا سجل أذكارك والرسوم البيانية.';

  @override
  String get settingsPlaceholder =>
      'ستظهر هنا خيارات اللغة والمظهر والتذكيرات.';

  @override
  String get pageNotFound => 'تعذّر العثور على هذه الصفحة.';

  @override
  String get backToHome => 'العودة إلى الذكر';
}
