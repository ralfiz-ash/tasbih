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
  String get quranPlaceholder => 'ستظهر هنا قراءة القرآن ومتابعة الختمة.';

  @override
  String get pageNotFound => 'تعذّر العثور على هذه الصفحة.';

  @override
  String get backToHome => 'العودة إلى الذكر';

  @override
  String get back => 'رجوع';

  @override
  String get options => 'خيارات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loadFailed => 'تعذّر تحميل بياناتك.';

  @override
  String get saveFailed => 'تعذّر الحفظ. يرجى المحاولة مرة أخرى.';

  @override
  String get welcomeTitle => 'مرحبًا بك في تسبيح';

  @override
  String get welcomeMessage => 'مسبحة لمتابعة أذكارك.';

  @override
  String get nameQuestion => 'ما الاسم الذي نناديك به؟';

  @override
  String get nameLabel => 'اسمك';

  @override
  String nameInvalid(String max) {
    return 'أدخل اسمًا لا يتجاوز $max حرفًا.';
  }

  @override
  String get namePrivacy => 'يبقى اسمك على هذا الجهاز فقط.';

  @override
  String get continueLabel => 'متابعة';

  @override
  String greetingName(String name) {
    return 'مرحبًا $name';
  }

  @override
  String get greetingSalam => 'السلام عليكم';

  @override
  String get searchDhikr => 'ابحث في أذكارك';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get yourDhikr => 'أذكارك';

  @override
  String get newDhikr => 'ذكر جديد';

  @override
  String get editDhikr => 'تعديل الذكر';

  @override
  String get edit => 'تعديل';

  @override
  String get undo => 'تراجع';

  @override
  String get emptyTitle => 'ابدأ ذكرك الأول';

  @override
  String get emptyMessage => 'أضف أحد هذه الأذكار أو أنشئ ذكرك الخاص.';

  @override
  String get noSearchResults => 'لا يوجد ذكر يطابق بحثك.';

  @override
  String addPreset(String name) {
    return 'إضافة $name';
  }

  @override
  String get suggestions => 'اقتراحات';

  @override
  String get fieldName => 'الاسم (اختياري)';

  @override
  String get fieldArabic => 'النص العربي (اختياري)';

  @override
  String get fieldTransliteration => 'النطق بالحروف اللاتينية (اختياري)';

  @override
  String get fieldMeaning => 'المعنى أو الوصف (اختياري)';

  @override
  String get dailyLimit => 'الهدف اليومي';

  @override
  String get overallTarget => 'الهدف الإجمالي';

  @override
  String get limitValue => 'عدد التكرارات';

  @override
  String get limitHint => 'يمكنك مواصلة العد بعد بلوغه.';

  @override
  String get errorNameTooLong => 'الاسم طويل جدًا.';

  @override
  String get errorNameTaken => 'لديك ذكر بهذا الاسم بالفعل.';

  @override
  String errorLimit(String max) {
    return 'أدخل عددًا صحيحًا من ١ إلى $max.';
  }

  @override
  String get today => 'اليوم';

  @override
  String get overall => 'الإجمالي';

  @override
  String countOfGoal(String count, String goal) {
    return '$count / $goal';
  }

  @override
  String percentValue(String value) {
    return '$value٪';
  }

  @override
  String get completed => 'مكتمل';

  @override
  String exceeded(String count) {
    return '+$count إضافي';
  }

  @override
  String get countAction => 'عدّ';

  @override
  String get tapToCount => 'اضغط للعد';

  @override
  String get slideToCount => 'اسحب للعد';

  @override
  String get pullToCount => 'اضغط أو اسحب لأعلى أو لأسفل';

  @override
  String get reset => 'تصفير';

  @override
  String resetTitle(String name) {
    return 'تصفير $name؟';
  }

  @override
  String get resetMessage =>
      'يعود العدد الإجمالي إلى الصفر، ويبقى عدد اليوم وسجلّك كاملًا.';

  @override
  String get resetDone => 'تم تصفير العدد الإجمالي، وسجلّك محفوظ.';

  @override
  String get dailyReached => 'اكتمل الهدف اليومي. يمكنك المتابعة إن شئت.';

  @override
  String get overallReached => 'اكتمل الهدف الإجمالي. يمكنك المتابعة إن شئت.';

  @override
  String get bothReached => 'اكتمل الهدف اليومي والهدف الإجمالي!';

  @override
  String get countingStyle => 'طريقة العد';

  @override
  String get styleRing => 'زر دائري';

  @override
  String get styleSlide => 'سحب';

  @override
  String get styleBeads => 'حبات المسبحة';

  @override
  String get styleSurface => 'مساحة ضغط كبيرة';

  @override
  String get settingsProfile => 'الملف الشخصي';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsHijri => 'التقويم الهجري';

  @override
  String get changeName => 'تغيير الاسم';

  @override
  String get followDevice => 'النظام';

  @override
  String get appearanceLight => 'فاتح';

  @override
  String get appearanceDark => 'داكن';

  @override
  String get hijriMethod => 'طريقة الحساب';

  @override
  String get hijriUmmAlQura => 'أم القرى';

  @override
  String get hijriCivil => 'المدني (الحسابي)';

  @override
  String get hijriAdjustment => 'تعديل التاريخ';

  @override
  String get hijriAdjustmentHint => 'ليوافق رؤية الهلال في بلدك.';

  @override
  String get decrease => 'يوم أبكر';

  @override
  String get increase => 'يوم لاحق';

  @override
  String get hijriArabicMonths => 'أسماء الأشهر بالعربية';

  @override
  String get analyticsWeek => '٧ أيام';

  @override
  String get analyticsMonth => '٣٠ يومًا';

  @override
  String get unnamedDhikr => 'ذكر بلا اسم';

  @override
  String startedAt(String date) {
    return 'بدأ في $date';
  }

  @override
  String get delete => 'حذف';

  @override
  String deleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get deleteMessage =>
      'سيُحذف هذا الذكر نهائيًا مع كل أعداده وسجلّه، ولا يمكن التراجع عن ذلك.';

  @override
  String deletedMessage(String name) {
    return 'تم حذف $name.';
  }

  @override
  String get styleSwipe => 'تمرير';

  @override
  String get swipeToCount => 'مرّر في أي اتجاه أو اضغط';

  @override
  String get nameDhikr => 'أضف اسمًا وتفاصيل';

  @override
  String get showHijriDate => 'عرض التاريخ الهجري';

  @override
  String get showGregorianDate => 'عرض التاريخ الميلادي';

  @override
  String get autoCount => 'العدّ التلقائي';

  @override
  String get autoCountStop => 'إيقاف العدّ التلقائي';

  @override
  String get autoCountTitle => 'إعداد العدّاد التلقائي';

  @override
  String get autoCountTouch => 'اللمس';

  @override
  String get autoCountTimer => 'المؤقّت';

  @override
  String get autoCountTouchHint =>
      'حدّد الفاصل بين العدّات بالضغط أدناه ٣ مرات بالسرعة التي تريدها.';

  @override
  String get autoCountTimerHint => 'حدّد الفاصل بين العدّات بالثواني.';

  @override
  String get autoCountTap => 'اضغط';

  @override
  String get autoCountTapAgain => 'إعادة الضغط';

  @override
  String autoCountPace(String seconds) {
    return 'كل $seconds ث';
  }

  @override
  String autoCountRunning(String seconds) {
    return 'عدّ تلقائي كل $seconds ث';
  }

  @override
  String get autoCountShorter => 'أقل بثانية';

  @override
  String get autoCountLonger => 'أكثر بثانية';

  @override
  String get seconds => 'ثانية';

  @override
  String get start => 'ابدأ';

  @override
  String get history => 'السجل';

  @override
  String get yesterday => 'أمس';

  @override
  String get historyEmptyTitle => 'لا يوجد سجل بعد';

  @override
  String get historyEmptyMessage => 'تظهر أعدادك اليومية هنا عندما تبدأ العدّ.';

  @override
  String get historyNothingToday => 'لم تعدّ شيئًا اليوم بعد';

  @override
  String get historyNothingOnDay => 'لا يوجد ذكر في هذا اليوم';

  @override
  String get chooseDate => 'اختر تاريخًا';

  @override
  String get previousDay => 'اليوم السابق';

  @override
  String get nextDay => 'اليوم التالي';

  @override
  String get dayRepetitions => 'التكرارات';

  @override
  String get dayDhikrUsed => 'الأذكار';

  @override
  String get dayGoalsReached => 'الأهداف المحققة';

  @override
  String get dayGoalsNote => 'مقارنةً بأهدافك اليومية الحالية.';

  @override
  String historyComparison(String change) {
    return '$change عن متوسط ٣ أيام';
  }

  @override
  String get historyNoComparison => 'لا أذكار في الأيام الثلاثة السابقة';

  @override
  String get analyticsProgress => 'التقدّم نحو الهدف';

  @override
  String analyticsDefaultGoal(String goal) {
    return 'لا يوجد هدف يومي لأي ذكر، لذلك تُقارَن كل الأذكار بهدفك الافتراضي: $goal في اليوم. يمكنك تغييره من الإعدادات.';
  }

  @override
  String get analyticsOnlyGoals => 'يشمل الرسم الأذكار التي لها هدف يومي فقط.';

  @override
  String get showCount => 'عرض العدد';

  @override
  String get showPercentage => 'عرض النسبة';

  @override
  String get defaultDailyGoal => 'الهدف اليومي الافتراضي';

  @override
  String get defaultDailyGoalHint =>
      'يُستخدم في الإحصاءات ما دام لا يوجد هدف يومي لأي ذكر.';
}
