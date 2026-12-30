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
  String get quranPlaceholder =>
      'Quran reading and khatm progress will appear here.';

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
  String get welcomeMessage => 'A misbaha to keep track of your dhikr.';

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
  String get unnamedDhikr => 'Unnamed dhikr';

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
}
