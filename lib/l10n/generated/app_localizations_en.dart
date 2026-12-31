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
  String get pageNotFound => 'This page could not be found.';

  @override
  String get backToHome => 'Back to Dhikr';

  @override
  String get back => 'Back';

  @override
  String get options => 'Options';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get retry => 'Try again';

  @override
  String get loadFailed => 'Your data could not be loaded.';

  @override
  String get saveFailed => 'This could not be saved. Please try again.';

  @override
  String get welcomeTitle => 'Welcome to Tasbih';

  @override
  String get nameQuestion => 'What should we call you?';

  @override
  String get nameLabel => 'Your name';

  @override
  String nameInvalid(String max) {
    return 'Enter a name of up to $max characters.';
  }

  @override
  String get namePrivacy => 'Your name stays on this device.';

  @override
  String get continueLabel => 'Continue';

  @override
  String greetingName(String name) {
    return 'Hi $name';
  }

  @override
  String get greetingSalam => 'Assalamu Alaikum';

  @override
  String get searchDhikr => 'Search your Dhikr';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get yourDhikr => 'Your Dhikr';

  @override
  String get newDhikr => 'New Dhikr';

  @override
  String get editDhikr => 'Edit Dhikr';

  @override
  String get edit => 'Edit';

  @override
  String get undo => 'Undo';

  @override
  String get emptyTitle => 'Start your first dhikr';

  @override
  String get emptyMessage => 'Add one of these, or create your own.';

  @override
  String get noSearchResults => 'No dhikr matches your search.';

  @override
  String addPreset(String name) {
    return 'Add $name';
  }

  @override
  String get suggestions => 'Suggestions';

  @override
  String get fieldName => 'Name (optional)';

  @override
  String get fieldArabic => 'Arabic text (optional)';

  @override
  String get fieldTransliteration => 'Transliteration (optional)';

  @override
  String get fieldMeaning => 'Meaning or description (optional)';

  @override
  String get dailyLimit => 'Daily goal';

  @override
  String get overallTarget => 'Overall target';

  @override
  String get limitValue => 'Repetitions';

  @override
  String get limitHint => 'You can keep counting after reaching it.';

  @override
  String get errorNameTooLong => 'The name is too long.';

  @override
  String get errorNameTaken => 'You already have a dhikr with this name.';

  @override
  String errorLimit(String max) {
    return 'Enter a whole number from 1 to $max.';
  }

  @override
  String get today => 'Today';

  @override
  String get overall => 'Overall';

  @override
  String countOfGoal(String count, String goal) {
    return '$count / $goal';
  }

  @override
  String percentValue(String value) {
    return '$value%';
  }

  @override
  String get completed => 'Completed';

  @override
  String exceeded(String count) {
    return '+$count extra';
  }

  @override
  String get countAction => 'Count';

  @override
  String get tapToCount => 'Tap to count';

  @override
  String get slideToCount => 'Slide to count';

  @override
  String get pullToCount => 'Tap, or pull up or down';

  @override
  String get reset => 'Reset';

  @override
  String resetTitle(String name) {
    return 'Reset $name?';
  }

  @override
  String get resetMessage =>
      'The overall count goes back to 0. Today’s count and all your history are kept.';

  @override
  String get resetDone => 'Overall count reset. Your history is kept.';

  @override
  String get dailyReached => 'Daily goal completed. Keep going if you wish.';

  @override
  String get overallReached =>
      'Overall target completed. Keep going if you wish.';

  @override
  String get bothReached => 'Daily goal and overall target completed!';

  @override
  String get countingStyle => 'Counting style';

  @override
  String get styleRing => 'Ring button';

  @override
  String get styleSlide => 'Slide';

  @override
  String get styleBeads => 'Misbaha beads';

  @override
  String get styleSurface => 'Large tap area';

  @override
  String get settingsProfile => 'Profile';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsHijri => 'Hijri calendar';

  @override
  String get changeName => 'Change name';

  @override
  String get followDevice => 'System';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get hijriMethod => 'Calculation method';

  @override
  String get hijriUmmAlQura => 'Umm al-Qura';

  @override
  String get hijriCivil => 'Civil (tabular)';

  @override
  String get hijriAdjustment => 'Date adjustment';

  @override
  String get hijriAdjustmentHint => 'Match your local moon sighting.';

  @override
  String get decrease => 'One day earlier';

  @override
  String get increase => 'One day later';

  @override
  String get hijriArabicMonths => 'Arabic month names';

  @override
  String get analyticsWeek => '7 days';

  @override
  String get analyticsMonth => '30 days';

  @override
  String get unnamedDhikr => 'Un named dhikr';

  @override
  String startedAt(String date) {
    return 'Started $date';
  }

  @override
  String get delete => 'Delete';

  @override
  String deleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteMessage =>
      'This permanently deletes the dhikr with all its counts and history. It cannot be undone.';

  @override
  String deletedMessage(String name) {
    return '$name was deleted.';
  }

  @override
  String get styleSwipe => 'Swipe';

  @override
  String get swipeToCount => 'Swipe any way, or tap';

  @override
  String get nameDhikr => 'Add a name and details';

  @override
  String get showHijriDate => 'show the Hijri date';

  @override
  String get showGregorianDate => 'show the Gregorian date';

  @override
  String get autoCount => 'Auto counting';

  @override
  String get autoCountStop => 'Stop auto counting';

  @override
  String get autoCountTitle => 'Setup Auto Counter';

  @override
  String get autoCountTouch => 'Touch';

  @override
  String get autoCountTimer => 'Timer';

  @override
  String get autoCountTouchHint =>
      'Set your auto count delay by tapping below 3 times at your required speed.';

  @override
  String get autoCountTimerHint => 'Set your auto count delay in seconds.';

  @override
  String get autoCountTap => 'Tap';

  @override
  String get autoCountTapAgain => 'Tap again';

  @override
  String autoCountPace(String seconds) {
    return 'Every $seconds sec';
  }

  @override
  String autoCountRunning(String seconds) {
    return 'Auto counting every $seconds sec';
  }

  @override
  String get autoCountShorter => 'One second less';

  @override
  String get autoCountLonger => 'One second more';

  @override
  String get seconds => 'seconds';

  @override
  String get start => 'Start';

  @override
  String get history => 'History';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get historyEmptyTitle => 'No history yet';

  @override
  String get historyEmptyMessage =>
      'Your daily counts appear here once you start counting.';

  @override
  String get historyNothingToday => 'Nothing counted yet today';

  @override
  String get historyNothingOnDay => 'No dhikr on this day';

  @override
  String get chooseDate => 'Choose a date';

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get dayRepetitions => 'Repetitions';

  @override
  String get dayDhikrUsed => 'Dhikr used';

  @override
  String get dayGoalsReached => 'Goals reached';

  @override
  String get dayGoalsNote => 'Compared with your current daily goals.';

  @override
  String historyComparison(String change) {
    return '$change vs 3-day average';
  }

  @override
  String get historyNoComparison => 'No counts in the 3 days before';

  @override
  String get analyticsProgress => 'Goal progress';

  @override
  String analyticsDefaultGoal(String goal) {
    return 'No dhikr has a daily goal, so all counts are compared with your default of $goal a day. You can change it in Settings.';
  }

  @override
  String get analyticsOnlyGoals =>
      'The graph includes only dhikr with a daily goal.';

  @override
  String get showCount => 'Show the count';

  @override
  String get showPercentage => 'Show the percentage';

  @override
  String get defaultDailyGoal => 'Default daily goal';

  @override
  String get defaultDailyGoalHint =>
      'Analytics uses this while no dhikr has a daily goal of its own.';

  @override
  String pageUnit(int count, String text) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$text pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String ayahUnit(int count, String text) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$text ayahs',
      one: '1 ayah',
    );
    return '$_temp0';
  }

  @override
  String dayUnit(int count, String text) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$text days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get quranContinue => 'Continue reading';

  @override
  String get quranStart => 'Start reading';

  @override
  String get quranStartHint => 'Your place is saved as you read.';

  @override
  String quranAyah(String number) {
    return 'Ayah $number';
  }

  @override
  String quranPage(String number) {
    return 'Page $number';
  }

  @override
  String quranJuz(String number) {
    return 'Juz $number';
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
  String get quranSurahs => 'Surahs';

  @override
  String get quranJuzs => 'Juz';

  @override
  String get quranBookmarks => 'Bookmarks';

  @override
  String get quranMeccan => 'Meccan';

  @override
  String get quranMedinan => 'Medinan';

  @override
  String get quranSearch => 'Search surahs';

  @override
  String get quranNoResults => 'No surah matches your search.';

  @override
  String get quranNoBookmarks =>
      'No bookmarks yet. Tap the bookmark below an open page to save your place.';

  @override
  String get quranAddBookmark => 'Bookmark this ayah';

  @override
  String get quranRemoveBookmark => 'Remove bookmark';

  @override
  String get quranPreviousAyah => 'Previous ayah';

  @override
  String get quranNextAyah => 'Next ayah';

  @override
  String get quranGoTo => 'Go to ayah';

  @override
  String get quranOpen => 'Open';

  @override
  String get quranMarkRead => 'Record reading up to here';

  @override
  String get fieldSurah => 'Surah';

  @override
  String get fieldAyah => 'Ayah';

  @override
  String errorAyah(String max) {
    return 'Enter an ayah from 1 to $max.';
  }

  @override
  String get quranSource => 'About the Quran text';

  @override
  String get quranSourceIntro =>
      'This text is an unchanged copy from the Tanzil Project. It is stored in the app and works without internet.';

  @override
  String get quranSourceEdition => 'Edition';

  @override
  String get quranSourceLicense => 'Licence';

  @override
  String get quranSourcePages => 'Pages and juz';

  @override
  String quranSourcePagesValue(String layout) {
    return '$layout, from the Tanzil metadata (CC BY)';
  }

  @override
  String get quranSourceFont => 'Font';

  @override
  String get quranSourceLink => 'Open tanzil.net';

  @override
  String quranSourceLinkFailed(String url) {
    return 'The page could not be opened. Visit $url';
  }

  @override
  String get quranSourceNotice => 'Copyright notice';

  @override
  String get openSourceLicenses => 'All licences';

  @override
  String get khatm => 'Khatm journey';

  @override
  String get khatmDefaultTitle => 'Khatm al-Quran';

  @override
  String get khatmIntro => 'Read the whole Quran by a date you choose.';

  @override
  String get khatmStart => 'Start a journey';

  @override
  String get khatmNew => 'New journey';

  @override
  String get khatmEdit => 'Edit journey';

  @override
  String get khatmName => 'Name';

  @override
  String get khatmStartDate => 'Start date';

  @override
  String get khatmTargetDate => 'Target date';

  @override
  String khatmPerDay(String pages) {
    return 'About $pages a day';
  }

  @override
  String khatmPerDayFor(String days, String pages) {
    return 'For $days, to finish $pages';
  }

  @override
  String khatmErrorTitle(String max) {
    return 'Enter a name of up to $max characters.';
  }

  @override
  String get khatmErrorOrder =>
      'The target date must not be before the start date.';

  @override
  String get khatmErrorPast => 'The target date has already passed.';

  @override
  String get khatmErrorActive =>
      'Only one journey can be active. Pause or complete the current one first.';

  @override
  String get khatmPaused => 'Paused';

  @override
  String khatmNotStarted(String date) {
    return 'Starts $date';
  }

  @override
  String get khatmAhead => 'Ahead of plan';

  @override
  String get khatmOnTrack => 'On track';

  @override
  String get khatmBehind => 'Behind plan';

  @override
  String get khatmOverdue => 'Target date passed';

  @override
  String get khatmToday => 'Today’s reading';

  @override
  String khatmReadUpTo(String place) {
    return 'Read up to $place';
  }

  @override
  String get khatmTodayDone => 'Today’s reading is done';

  @override
  String khatmTodayAmount(String read, String goal) {
    return '$read of $goal read today';
  }

  @override
  String get khatmRecord => 'Record reading';

  @override
  String get khatmRecordHint =>
      'Choose the last ayah you finished. Opening or scrolling pages never changes your journey.';

  @override
  String khatmRecordFrom(String place) {
    return 'From $place';
  }

  @override
  String khatmRecordTo(String place) {
    return 'To $place';
  }

  @override
  String khatmRecordAlready(String place) {
    return 'You have already recorded up to $place.';
  }

  @override
  String get khatmRecordFinishes => 'This completes your journey.';

  @override
  String get khatmRecordConfirm => 'I have read this';

  @override
  String get khatmRecorded => 'Reading recorded.';

  @override
  String get khatmCompletedMessage =>
      'You have completed your khatm. May Allah accept it.';

  @override
  String get khatmNotActive => 'This journey is not active now.';

  @override
  String get khatmPause => 'Pause journey';

  @override
  String get khatmResume => 'Resume journey';

  @override
  String get khatmPausedHint =>
      'Your progress and history are kept. Resume when you are ready.';

  @override
  String get khatmComplete => 'Complete journey';

  @override
  String get khatmCompleteTitle => 'Complete this journey?';

  @override
  String khatmCompleteMessage(String pages) {
    return 'This records the remaining $pages as read today. It cannot be undone.';
  }

  @override
  String get khatmUndo => 'Undo last reading';

  @override
  String get khatmUndoTitle => 'Undo the last reading?';

  @override
  String khatmUndoMessage(String from, String to) {
    return 'The reading from $from to $to is removed from your history, and the journey goes back to where it was before.';
  }

  @override
  String get khatmProgress => 'Progress';

  @override
  String get khatmRemaining => 'Remaining';

  @override
  String get khatmDaysLeft => 'Days left';

  @override
  String get khatmExpected => 'At your pace';

  @override
  String get khatmExpectedUnknown => 'After your first reading';

  @override
  String get khatmExpectedAfterToday => 'After today\'s reading';

  @override
  String get khatmCompletedOn => 'Last reading';

  @override
  String get khatmWeek => 'Last 7 days';

  @override
  String khatmAmountOnDate(String date, String pages) {
    return '$date: $pages';
  }

  @override
  String get khatmRecent => 'Recent readings';

  @override
  String get khatmSeeAll => 'See all';

  @override
  String get khatmHistory => 'Reading history';

  @override
  String get khatmHistoryEmpty => 'No reading recorded yet.';

  @override
  String khatmRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get khatmJourneys => 'Khatm journeys';

  @override
  String get khatmCurrent => 'Current';

  @override
  String get khatmCompletedList => 'Completed';

  @override
  String khatmPercentRead(String percent) {
    return '$percent read';
  }

  @override
  String get homeWidgetCount => 'Count once';

  @override
  String get homeWidgetEmpty => 'Add a dhikr in Tasbih first.';

  @override
  String get homeWidgetMissing => 'This dhikr was deleted. Choose another one.';

  @override
  String get discardTitle => 'Discard your changes?';

  @override
  String get discardMessage => 'What you changed here has not been saved.';

  @override
  String get discard => 'Discard';

  @override
  String get quranTextSize => 'Text size';

  @override
  String get quranTextSmaller => 'Smaller text';

  @override
  String get quranTextLarger => 'Larger text';

  @override
  String get quranBookmarkRemoved => 'Bookmark removed.';

  @override
  String get khatmPlan => 'Plan';

  @override
  String get introCountMessage =>
      'Count your dhikr in the style you like: tap, swipe the beads, or let Auto mode count. Every count is saved, and your list is easy to manage.';

  @override
  String get introGoalsTitle => 'Set goals, analyse your progress';

  @override
  String get introGoalsMessage =>
      'Set a daily goal for any dhikr, then see today, 7 days and 30 days at a glance in Analytics.';

  @override
  String get introQuranTitle =>
      'Read Quran every day and feel the blessings of Allah';

  @override
  String get introQuranMessage =>
      'Read Quran anytime, offline, at a text size that suits you, and plan a Khatm al-Quran with a finish date.';

  @override
  String get introWidgetTitle => 'Always within reach';

  @override
  String get introWidgetMessage =>
      'Count from a widget on your home screen. Tasbih needs no account and works without internet.';

  @override
  String get introNext => 'Next';

  @override
  String get introSkip => 'Skip';

  @override
  String get introStart => 'Get started';

  @override
  String introPage(String page, String total) {
    return 'Page $page of $total';
  }

  @override
  String get settingsHelp => 'Help';

  @override
  String get showIntroduction => 'What Tasbih offers';

  @override
  String get settingsAbout => 'About';

  @override
  String get aboutTitle => 'Tasbih : A misbaha to your Dhikr and Quran';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get updateChecking => 'Checking…';

  @override
  String get updateLatest => 'You have the latest version';

  @override
  String get updateCheckFailed => 'Could not check. Tap to try again.';

  @override
  String get updateAvailable => 'A new version is available';

  @override
  String get updateMessage =>
      'Update Tasbih to get the latest features and fixes. Your dhikr, counts and Quran progress are kept.';

  @override
  String get updateNow => 'Update now';

  @override
  String get updateLater => 'Later';

  @override
  String get updateFailed => 'Could not open the app store';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get sendFeedbackHint => 'Tell us what to improve';

  @override
  String feedbackSubject(String version) {
    return 'Tasbih $version feedback';
  }

  @override
  String feedbackFailed(String email) {
    return 'No email app found. Write to $email';
  }

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get deleteMyData => 'Delete my data';

  @override
  String get deleteMyDataHint => 'Erases everything and starts again';

  @override
  String get deleteMyDataTitle => 'Delete all your data?';

  @override
  String get deleteMyDataMessage =>
      'Your name, dhikr, counts, history, Quran bookmarks, khatm journeys and settings will be deleted from this device. This cannot be undone.';

  @override
  String get deleteMyDataAction => 'Delete everything';

  @override
  String get deleteMyDataDone => 'All your data was deleted';

  @override
  String get deleteMyDataFailed =>
      'Could not delete your data. Please try again.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get privacyIntro =>
      'Tasbih works without an account. What you count and read stays on your device, and we do not receive it.';

  @override
  String get privacyDate => 'Effective from 31 December 2026';

  @override
  String get privacyDeviceTitle => 'What is stored on your device';

  @override
  String get privacyDevice =>
      'Your name, your dhikr with their counts, goals and history, your last Quran position, bookmarks and khatm journeys, and your settings. The app uses them only to work for you. If you add a home screen widget, it shows some of them on your home screen.';

  @override
  String get privacyNoTrackingTitle => 'No ads and no tracking';

  @override
  String get privacyNoTracking =>
      'The app has no ads and no analytics or tracking services. It does not ask for your location, contacts, photos or microphone. We do not sell or share personal data. Google Play and the App Store may show us general statistics, such as installs and crashes, that do not name you.';

  @override
  String get privacyInternetTitle => 'When the internet is used';

  @override
  String get privacyInternet =>
      'The app asks the store whether a new version is available. On Android, Google Play does this. On iPhone, the app sends its own identifier and the region of your device to Apple, which also sees your IP address, as with any connection. Links you tap open in other apps or websites, which have their own privacy policies.';

  @override
  String get privacyBackupTitle => 'Backups';

  @override
  String get privacyBackup =>
      'If backups are turned on in your device settings, Google or Apple may keep a copy of the app data in your own account. We cannot see it. You can turn this off in your device settings.';

  @override
  String get privacyFeedbackTitle => 'Feedback';

  @override
  String get privacyFeedback =>
      'If you email us, we receive your email address and what you write. We use them only to answer you and to improve the app. Ask us at any time to delete your messages.';

  @override
  String get privacyDeleteTitle => 'Deleting your data';

  @override
  String get privacyDelete =>
      'Settings > Privacy > Delete my data deletes everything the app stored on your device, at once. Removing the app does this too. A backup made earlier by Google or Apple can remain until it is replaced or you delete it.';

  @override
  String get privacyChildrenTitle => 'Children';

  @override
  String get privacyChildren =>
      'The app is suitable for all ages and does not send us personal data of anyone, including children.';

  @override
  String get privacyChangesTitle => 'Changes';

  @override
  String get privacyChanges =>
      'If this policy changes, the new version appears here with a new date.';

  @override
  String get privacyContact => 'Questions about your privacy';
}
