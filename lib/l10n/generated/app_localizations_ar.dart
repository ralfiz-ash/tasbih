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

  @override
  String pageUnit(int count, String text) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$text صفحة',
      many: '$text صفحة',
      few: '$text صفحات',
      two: 'صفحتان',
      one: 'صفحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String ayahUnit(int count, String text) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$text آية',
      many: '$text آية',
      few: '$text آيات',
      two: 'آيتان',
      one: 'آية واحدة',
    );
    return '$_temp0';
  }

  @override
  String dayUnit(int count, String text) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$text يوم',
      many: '$text يومًا',
      few: '$text أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get quranContinue => 'متابعة القراءة';

  @override
  String get quranStart => 'ابدأ القراءة';

  @override
  String get quranStartHint => 'يُحفظ موضعك أثناء القراءة.';

  @override
  String quranAyah(String number) {
    return 'الآية $number';
  }

  @override
  String quranPage(String number) {
    return 'الصفحة $number';
  }

  @override
  String quranJuz(String number) {
    return 'الجزء $number';
  }

  @override
  String quranPlace(String surah, String ayah) {
    return '$surah $ayah';
  }

  @override
  String quranPlaceLine(String first, String second) {
    return '$first · $second';
  }

  @override
  String get quranSurahs => 'السور';

  @override
  String get quranJuzs => 'الأجزاء';

  @override
  String get quranBookmarks => 'العلامات';

  @override
  String get quranMeccan => 'مكية';

  @override
  String get quranMedinan => 'مدنية';

  @override
  String get quranSearch => 'ابحث عن سورة';

  @override
  String get quranNoResults => 'لا توجد سورة تطابق بحثك.';

  @override
  String get quranNoBookmarks =>
      'لا توجد علامات بعد. اضغط على العلامة أسفل الصفحة المفتوحة لحفظ موضعك.';

  @override
  String get quranAddBookmark => 'أضف علامة لهذه الآية';

  @override
  String get quranRemoveBookmark => 'أزل العلامة';

  @override
  String get quranPreviousAyah => 'الآية السابقة';

  @override
  String get quranNextAyah => 'الآية التالية';

  @override
  String get quranGoTo => 'الانتقال إلى آية';

  @override
  String get quranOpen => 'افتح';

  @override
  String get quranMarkRead => 'سجّل القراءة إلى هنا';

  @override
  String get fieldSurah => 'السورة';

  @override
  String get fieldAyah => 'الآية';

  @override
  String errorAyah(String max) {
    return 'أدخل رقم آية من ١ إلى $max.';
  }

  @override
  String get quranSource => 'عن نص القرآن';

  @override
  String get quranSourceIntro =>
      'هذا النص نسخة غير معدّلة من مشروع تنزيل، وهو محفوظ في التطبيق ويعمل دون إنترنت.';

  @override
  String get quranSourceEdition => 'الإصدار';

  @override
  String get quranSourceLicense => 'الترخيص';

  @override
  String get quranSourcePages => 'الصفحات والأجزاء';

  @override
  String quranSourcePagesValue(String layout) {
    return '$layout، من بيانات تنزيل (CC BY)';
  }

  @override
  String get quranSourceFont => 'الخط';

  @override
  String get quranSourceLink => 'افتح tanzil.net';

  @override
  String quranSourceLinkFailed(String url) {
    return 'تعذّر فتح الصفحة. زُر $url';
  }

  @override
  String get quranSourceNotice => 'إشعار حقوق النشر';

  @override
  String get openSourceLicenses => 'جميع التراخيص';

  @override
  String get khatm => 'رحلة الختمة';

  @override
  String get khatmDefaultTitle => 'ختم القرآن';

  @override
  String get khatmIntro => 'اقرأ القرآن كاملًا حتى تاريخ تختاره.';

  @override
  String get khatmStart => 'ابدأ رحلة';

  @override
  String get khatmNew => 'رحلة جديدة';

  @override
  String get khatmEdit => 'تعديل الرحلة';

  @override
  String get khatmName => 'الاسم';

  @override
  String get khatmStartDate => 'تاريخ البدء';

  @override
  String get khatmTargetDate => 'تاريخ الهدف';

  @override
  String khatmPerDay(String pages) {
    return 'نحو $pages في اليوم';
  }

  @override
  String khatmPerDayFor(String days, String pages) {
    return 'لمدة $days، لإتمام $pages';
  }

  @override
  String khatmErrorTitle(String max) {
    return 'أدخل اسمًا لا يزيد على $max حرف.';
  }

  @override
  String get khatmErrorOrder => 'يجب ألا يسبق تاريخ الهدف تاريخ البدء.';

  @override
  String get khatmErrorPast => 'تاريخ الهدف قد مضى.';

  @override
  String get khatmErrorActive =>
      'يمكن أن تكون رحلة واحدة فقط نشطة. أوقف الرحلة الحالية مؤقتًا أو أكملها أولًا.';

  @override
  String get khatmPaused => 'متوقفة مؤقتًا';

  @override
  String khatmNotStarted(String date) {
    return 'تبدأ $date';
  }

  @override
  String get khatmAhead => 'متقدم على الخطة';

  @override
  String get khatmOnTrack => 'حسب الخطة';

  @override
  String get khatmBehind => 'متأخر عن الخطة';

  @override
  String get khatmOverdue => 'انقضى تاريخ الهدف';

  @override
  String get khatmToday => 'قراءة اليوم';

  @override
  String khatmReadUpTo(String place) {
    return 'اقرأ حتى $place';
  }

  @override
  String get khatmTodayDone => 'اكتملت قراءة اليوم';

  @override
  String khatmTodayAmount(String read, String goal) {
    return 'قُرئ $read من $goal اليوم';
  }

  @override
  String get khatmRecord => 'تسجيل القراءة';

  @override
  String get khatmRecordHint =>
      'اختر آخر آية أتممتها. فتح الصفحات أو تصفحها لا يغيّر رحلتك.';

  @override
  String khatmRecordFrom(String place) {
    return 'من $place';
  }

  @override
  String khatmRecordTo(String place) {
    return 'إلى $place';
  }

  @override
  String khatmRecordAlready(String place) {
    return 'سجّلت القراءة حتى $place من قبل.';
  }

  @override
  String get khatmRecordFinishes => 'بهذا تكتمل رحلتك.';

  @override
  String get khatmRecordConfirm => 'قرأت هذا';

  @override
  String get khatmRecorded => 'سُجّلت القراءة.';

  @override
  String get khatmCompletedMessage => 'أتممت ختمتك. تقبّل الله منك.';

  @override
  String get khatmNotActive => 'هذه الرحلة ليست نشطة الآن.';

  @override
  String get khatmPause => 'إيقاف الرحلة مؤقتًا';

  @override
  String get khatmResume => 'استئناف الرحلة';

  @override
  String get khatmPausedHint => 'تقدّمك وسجلك محفوظان. استأنف متى شئت.';

  @override
  String get khatmComplete => 'إكمال الرحلة';

  @override
  String get khatmCompleteTitle => 'إكمال هذه الرحلة؟';

  @override
  String khatmCompleteMessage(String pages) {
    return 'سيُسجَّل المتبقي ($pages) كمقروء اليوم. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get khatmUndo => 'التراجع عن آخر قراءة';

  @override
  String get khatmUndoTitle => 'التراجع عن آخر قراءة؟';

  @override
  String khatmUndoMessage(String from, String to) {
    return 'ستُحذف القراءة من $from إلى $to من سجلك، وتعود الرحلة إلى ما كانت عليه.';
  }

  @override
  String get khatmProgress => 'التقدم';

  @override
  String get khatmRemaining => 'المتبقي';

  @override
  String get khatmDaysLeft => 'الأيام المتبقية';

  @override
  String get khatmExpected => 'بوتيرتك الحالية';

  @override
  String get khatmExpectedUnknown => 'بعد أول قراءة';

  @override
  String get khatmExpectedAfterToday => 'بعد قراءة اليوم';

  @override
  String get khatmCompletedOn => 'آخر قراءة';

  @override
  String get khatmWeek => 'آخر ٧ أيام';

  @override
  String khatmAmountOnDate(String date, String pages) {
    return '$date: $pages';
  }

  @override
  String get khatmRecent => 'آخر القراءات';

  @override
  String get khatmSeeAll => 'عرض الكل';

  @override
  String get khatmHistory => 'سجل القراءة';

  @override
  String get khatmHistoryEmpty => 'لم تُسجَّل أي قراءة بعد.';

  @override
  String khatmRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get khatmJourneys => 'رحلات الختمة';

  @override
  String get khatmCurrent => 'الحالية';

  @override
  String get khatmCompletedList => 'المكتملة';

  @override
  String khatmPercentRead(String percent) {
    return 'قُرئ $percent';
  }

  @override
  String get homeWidgetCount => 'عدّ مرة';

  @override
  String get homeWidgetEmpty => 'أضف ذكرًا في تسبيح أولًا.';

  @override
  String get homeWidgetMissing => 'حُذف هذا الذكر. اختر ذكرًا آخر.';

  @override
  String get discardTitle => 'هل تريد تجاهل التغييرات؟';

  @override
  String get discardMessage => 'لم يتم حفظ ما غيّرته هنا.';

  @override
  String get discard => 'تجاهل';

  @override
  String get quranTextSize => 'حجم النص';

  @override
  String get quranTextSmaller => 'تصغير النص';

  @override
  String get quranTextLarger => 'تكبير النص';

  @override
  String get quranBookmarkRemoved => 'تمت إزالة الإشارة المرجعية.';

  @override
  String get khatmPlan => 'الخطة';

  @override
  String get introCountMessage =>
      'عُدّ أذكارك بالطريقة التي تفضّلها: بالضغط، أو بتحريك حبات المسبحة، أو بالوضع التلقائي. يُحفظ كل عدد، وإدارة قائمتك سهلة.';

  @override
  String get introGoalsTitle => 'حدّد أهدافك وحلّل تقدّمك';

  @override
  String get introGoalsMessage =>
      'حدّد هدفًا يوميًا لأي ذكر، ثم اطّلع في الإحصائيات على اليوم وآخر ٧ أيام و٣٠ يومًا.';

  @override
  String get introQuranTitle => 'اقرأ القرآن كل يوم واستشعر بركات الله';

  @override
  String get introQuranMessage =>
      'اقرأ القرآن في أي وقت دون إنترنت وبحجم النص الذي يناسبك، وخطّط لختم القرآن بتاريخ انتهاء.';

  @override
  String get introWidgetTitle => 'قريب منك دائمًا';

  @override
  String get introWidgetMessage =>
      'عُدّ من أداة على شاشتك الرئيسية. لا يحتاج تسبيح إلى حساب، ويعمل دون إنترنت.';

  @override
  String get introNext => 'التالي';

  @override
  String get introSkip => 'تخطٍّ';

  @override
  String get introStart => 'ابدأ';

  @override
  String introPage(String page, String total) {
    return 'الصفحة $page من $total';
  }

  @override
  String get settingsHelp => 'المساعدة';

  @override
  String get showIntroduction => 'ما يقدّمه تسبيح';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get aboutTitle => 'تسبيح : مسبحة لأذكارك وللقرآن';

  @override
  String appVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get checkForUpdates => 'البحث عن تحديثات';

  @override
  String get updateChecking => 'جارٍ البحث…';

  @override
  String get updateLatest => 'لديك أحدث إصدار';

  @override
  String get updateCheckFailed => 'تعذّر البحث. اضغط للمحاولة مرة أخرى.';

  @override
  String get updateAvailable => 'يتوفر إصدار جديد';

  @override
  String get updateMessage =>
      'حدّث تسبيح للحصول على أحدث الميزات والإصلاحات. ستبقى أذكارك وأعدادك وتقدّمك في القرآن محفوظة.';

  @override
  String get updateNow => 'التحديث الآن';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get updateFailed => 'تعذّر فتح متجر التطبيقات';

  @override
  String get sendFeedback => 'إرسال ملاحظات';

  @override
  String get sendFeedbackHint => 'أخبرنا بما يمكن تحسينه';

  @override
  String feedbackSubject(String version) {
    return 'ملاحظات حول تسبيح $version';
  }

  @override
  String feedbackFailed(String email) {
    return 'لم يُعثر على تطبيق بريد. راسلنا على $email';
  }

  @override
  String get settingsPrivacy => 'الخصوصية';

  @override
  String get deleteMyData => 'حذف بياناتي';

  @override
  String get deleteMyDataHint => 'يمحو كل شيء ويبدأ من جديد';

  @override
  String get deleteMyDataTitle => 'هل تريد حذف كل بياناتك؟';

  @override
  String get deleteMyDataMessage =>
      'سيُحذف من هذا الجهاز اسمك وأذكارك وأعدادك وسجلّك وإشاراتك المرجعية في القرآن وختماتك وإعداداتك. لا يمكن التراجع عن ذلك.';

  @override
  String get deleteMyDataAction => 'حذف كل شيء';

  @override
  String get deleteMyDataDone => 'حُذفت كل بياناتك';

  @override
  String get deleteMyDataFailed =>
      'تعذّر حذف بياناتك. يُرجى المحاولة مرة أخرى.';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get privacyIntro =>
      'يعمل تسبيح دون حساب. يبقى ما تعدّه وتقرؤه على جهازك، ولا يصل إلينا.';

  @override
  String get privacyDate => 'سارية من ٣١ ديسمبر ٢٠٢٦';

  @override
  String get privacyDeviceTitle => 'ما يُخزَّن على جهازك';

  @override
  String get privacyDevice =>
      'اسمك، وأذكارك مع أعدادها وأهدافها وسجلّها، وآخر موضع قراءة في القرآن والإشارات المرجعية والختمات، وإعداداتك. يستخدمها التطبيق ليعمل من أجلك فقط. وإذا أضفت أداة إلى شاشتك الرئيسية فستعرض بعضها عليها.';

  @override
  String get privacyNoTrackingTitle => 'لا إعلانات ولا تتبّع';

  @override
  String get privacyNoTracking =>
      'لا يحتوي التطبيق على إعلانات ولا على خدمات تحليل أو تتبّع. ولا يطلب موقعك أو جهات اتصالك أو صورك أو الميكروفون. لا نبيع البيانات الشخصية ولا نشاركها. قد يعرض لنا Google Play وApp Store إحصاءات عامة، مثل عمليات التثبيت والأعطال، دون ذكر هويتك.';

  @override
  String get privacyInternetTitle => 'متى يُستخدم الإنترنت';

  @override
  String get privacyInternet =>
      'يسأل التطبيق المتجر عمّا إذا كان هناك إصدار جديد. على أندرويد يتولى Google Play ذلك. وعلى آيفون يرسل التطبيق معرّفه ومنطقة جهازك إلى Apple، التي ترى أيضًا عنوان IP الخاص بك كما في أي اتصال. تُفتح الروابط التي تضغطها في تطبيقات أو مواقع أخرى لها سياسات خصوصية خاصة بها.';

  @override
  String get privacyBackupTitle => 'النسخ الاحتياطية';

  @override
  String get privacyBackup =>
      'إذا كان النسخ الاحتياطي مفعّلًا في إعدادات جهازك، فقد تحتفظ Google أو Apple بنسخة من بيانات التطبيق في حسابك الخاص. لا يمكننا الاطلاع عليها. ويمكنك إيقاف ذلك من إعدادات جهازك.';

  @override
  String get privacyFeedbackTitle => 'الملاحظات';

  @override
  String get privacyFeedback =>
      'إذا راسلتنا بالبريد الإلكتروني، يصلنا عنوان بريدك وما تكتبه. نستخدمهما للرد عليك ولتحسين التطبيق فقط. ويمكنك أن تطلب منا حذف رسائلك في أي وقت.';

  @override
  String get privacyDeleteTitle => 'حذف بياناتك';

  @override
  String get privacyDelete =>
      'يؤدي الخيار «حذف بياناتي» في الإعدادات ضمن قسم الخصوصية إلى حذف كل ما خزّنه التطبيق على جهازك فورًا. وكذلك إزالة التطبيق. وقد تبقى نسخة احتياطية أنشأتها Google أو Apple سابقًا حتى تُستبدل أو تحذفها أنت.';

  @override
  String get privacyChildrenTitle => 'الأطفال';

  @override
  String get privacyChildren =>
      'التطبيق مناسب لجميع الأعمار، ولا يرسل إلينا بيانات شخصية لأي أحد، بمن في ذلك الأطفال.';

  @override
  String get privacyChangesTitle => 'التغييرات';

  @override
  String get privacyChanges =>
      'إذا تغيّرت هذه السياسة، تظهر النسخة الجديدة هنا بتاريخ جديد.';

  @override
  String get privacyContact => 'أسئلة حول خصوصيتك';
}
