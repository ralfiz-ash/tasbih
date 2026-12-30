import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Tasbih'**
  String get appTitle;

  /// Dhikr tab
  ///
  /// In en, this message translates to:
  /// **'Dhikr'**
  String get navDhikr;

  /// Quran tab and screen title
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// Analytics tab and screen title
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navAnalytics;

  /// Settings button and screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Temporary text until the Quran module is built
  ///
  /// In en, this message translates to:
  /// **'Quran reading and khatm progress will appear here.'**
  String get quranPlaceholder;

  /// Shown when a route does not exist
  ///
  /// In en, this message translates to:
  /// **'This page could not be found.'**
  String get pageNotFound;

  /// Returns to the Dhikr tab
  ///
  /// In en, this message translates to:
  /// **'Back to Dhikr'**
  String get backToHome;

  /// Back button
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Button that opens a menu
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// Closes a dialog without changes
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Saves a form
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Repeats a failed action
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// Shown when reading the database fails
  ///
  /// In en, this message translates to:
  /// **'Your data could not be loaded.'**
  String get loadFailed;

  /// Shown when writing to the database fails
  ///
  /// In en, this message translates to:
  /// **'This could not be saved. Please try again.'**
  String get saveFailed;

  /// Title of the first screen
  ///
  /// In en, this message translates to:
  /// **'Welcome to Tasbih'**
  String get welcomeTitle;

  /// Introduction on the first screen
  ///
  /// In en, this message translates to:
  /// **'A misbaha to keep track of your dhikr.'**
  String get welcomeMessage;

  /// Asks for the user name
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get nameQuestion;

  /// User name field
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get nameLabel;

  /// User name error
  ///
  /// In en, this message translates to:
  /// **'Enter a name of up to {max} characters.'**
  String nameInvalid(String max);

  /// Explains where the name is stored
  ///
  /// In en, this message translates to:
  /// **'Your name stays on this device.'**
  String get namePrivacy;

  /// Leaves the first screen
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Home screen greeting
  ///
  /// In en, this message translates to:
  /// **'Hi {name}'**
  String greetingName(String name);

  /// Home screen greeting
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum'**
  String get greetingSalam;

  /// Search field on the home screen
  ///
  /// In en, this message translates to:
  /// **'Search your Dhikr'**
  String get searchDhikr;

  /// Empties the search field
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// Heading of the counter list
  ///
  /// In en, this message translates to:
  /// **'Your Dhikr'**
  String get yourDhikr;

  /// Creates a counter
  ///
  /// In en, this message translates to:
  /// **'New Dhikr'**
  String get newDhikr;

  /// Edits a counter
  ///
  /// In en, this message translates to:
  /// **'Edit Dhikr'**
  String get editDhikr;

  /// Menu action
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Reverts the last action
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Empty counter list
  ///
  /// In en, this message translates to:
  /// **'Start your first dhikr'**
  String get emptyTitle;

  /// Empty counter list
  ///
  /// In en, this message translates to:
  /// **'Add one of these, or create your own.'**
  String get emptyMessage;

  /// Empty search result
  ///
  /// In en, this message translates to:
  /// **'No dhikr matches your search.'**
  String get noSearchResults;

  /// Adds a predefined dhikr
  ///
  /// In en, this message translates to:
  /// **'Add {name}'**
  String addPreset(String name);

  /// Predefined dhikr in the form
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// Counter form
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get fieldName;

  /// Counter form
  ///
  /// In en, this message translates to:
  /// **'Arabic text (optional)'**
  String get fieldArabic;

  /// Counter form
  ///
  /// In en, this message translates to:
  /// **'Transliteration (optional)'**
  String get fieldTransliteration;

  /// Counter form
  ///
  /// In en, this message translates to:
  /// **'Meaning or description (optional)'**
  String get fieldMeaning;

  /// Daily limit of a counter
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get dailyLimit;

  /// Overall target of a counter
  ///
  /// In en, this message translates to:
  /// **'Overall target'**
  String get overallTarget;

  /// Value of a limit
  ///
  /// In en, this message translates to:
  /// **'Repetitions'**
  String get limitValue;

  /// Explains limits in the form
  ///
  /// In en, this message translates to:
  /// **'You can keep counting after reaching it.'**
  String get limitHint;

  /// Counter form error
  ///
  /// In en, this message translates to:
  /// **'The name is too long.'**
  String get errorNameTooLong;

  /// Counter form error
  ///
  /// In en, this message translates to:
  /// **'You already have a dhikr with this name.'**
  String get errorNameTaken;

  /// Counter form error
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 1 to {max}.'**
  String errorLimit(String max);

  /// Count of the current day
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Count since the last reset
  ///
  /// In en, this message translates to:
  /// **'Overall'**
  String get overall;

  /// Progress such as 33 / 100
  ///
  /// In en, this message translates to:
  /// **'{count} / {goal}'**
  String countOfGoal(String count, String goal);

  /// Percentage
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percentValue(String value);

  /// A goal was reached
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Repetitions beyond a goal
  ///
  /// In en, this message translates to:
  /// **'+{count} extra'**
  String exceeded(String count);

  /// Counting button, for screen readers
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get countAction;

  /// Instruction of a counting style
  ///
  /// In en, this message translates to:
  /// **'Tap to count'**
  String get tapToCount;

  /// Instruction of a counting style
  ///
  /// In en, this message translates to:
  /// **'Slide to count'**
  String get slideToCount;

  /// Instruction of a counting style
  ///
  /// In en, this message translates to:
  /// **'Tap, or pull up or down'**
  String get pullToCount;

  /// Resets a counter
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// Reset confirmation
  ///
  /// In en, this message translates to:
  /// **'Reset {name}?'**
  String resetTitle(String name);

  /// Reset confirmation
  ///
  /// In en, this message translates to:
  /// **'The overall count goes back to 0. Today’s count and all your history are kept.'**
  String get resetMessage;

  /// After a reset
  ///
  /// In en, this message translates to:
  /// **'Overall count reset. Your history is kept.'**
  String get resetDone;

  /// Shown once when the daily goal is reached
  ///
  /// In en, this message translates to:
  /// **'Daily goal completed. Keep going if you wish.'**
  String get dailyReached;

  /// Shown once when the overall target is reached
  ///
  /// In en, this message translates to:
  /// **'Overall target completed. Keep going if you wish.'**
  String get overallReached;

  /// Shown when one count reaches both goals
  ///
  /// In en, this message translates to:
  /// **'Daily goal and overall target completed!'**
  String get bothReached;

  /// Selects how to count
  ///
  /// In en, this message translates to:
  /// **'Counting style'**
  String get countingStyle;

  /// Counting style
  ///
  /// In en, this message translates to:
  /// **'Ring button'**
  String get styleRing;

  /// Counting style
  ///
  /// In en, this message translates to:
  /// **'Slide'**
  String get styleSlide;

  /// Counting style
  ///
  /// In en, this message translates to:
  /// **'Misbaha beads'**
  String get styleBeads;

  /// Counting style
  ///
  /// In en, this message translates to:
  /// **'Large tap area'**
  String get styleSurface;

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get settingsProfile;

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'Hijri calendar'**
  String get settingsHijri;

  /// Opens the name dialog
  ///
  /// In en, this message translates to:
  /// **'Change name'**
  String get changeName;

  /// Follow the device setting
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get followDevice;

  /// Light theme
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// Dark theme
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// Hijri calendar method
  ///
  /// In en, this message translates to:
  /// **'Calculation method'**
  String get hijriMethod;

  /// Hijri calendar method
  ///
  /// In en, this message translates to:
  /// **'Umm al-Qura'**
  String get hijriUmmAlQura;

  /// Hijri calendar method
  ///
  /// In en, this message translates to:
  /// **'Civil (tabular)'**
  String get hijriCivil;

  /// Moves the Hijri date
  ///
  /// In en, this message translates to:
  /// **'Date adjustment'**
  String get hijriAdjustment;

  /// Explains the adjustment
  ///
  /// In en, this message translates to:
  /// **'Match your local moon sighting.'**
  String get hijriAdjustmentHint;

  /// Adjusts the Hijri date
  ///
  /// In en, this message translates to:
  /// **'One day earlier'**
  String get decrease;

  /// Adjusts the Hijri date
  ///
  /// In en, this message translates to:
  /// **'One day later'**
  String get increase;

  /// Month names in Arabic script
  ///
  /// In en, this message translates to:
  /// **'Arabic month names'**
  String get hijriArabicMonths;

  /// Count of the last 7 days
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get analyticsWeek;

  /// Count of the last 30 days
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get analyticsMonth;

  /// Shown in place of a missing name
  ///
  /// In en, this message translates to:
  /// **'Unnamed dhikr'**
  String get unnamedDhikr;

  /// Tells unnamed counters apart
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String startedAt(String date);

  /// Deletes a counter
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Delete confirmation
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deleteTitle(String name);

  /// Delete confirmation
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes the dhikr with all its counts and history. It cannot be undone.'**
  String get deleteMessage;

  /// After deleting
  ///
  /// In en, this message translates to:
  /// **'{name} was deleted.'**
  String deletedMessage(String name);

  /// Counting style
  ///
  /// In en, this message translates to:
  /// **'Swipe'**
  String get styleSwipe;

  /// Instruction of a counting style
  ///
  /// In en, this message translates to:
  /// **'Swipe any way, or tap'**
  String get swipeToCount;

  /// Edit button beside an unnamed dhikr
  ///
  /// In en, this message translates to:
  /// **'Add a name and details'**
  String get nameDhikr;

  /// Screen reader hint: what a tap does
  ///
  /// In en, this message translates to:
  /// **'show the Hijri date'**
  String get showHijriDate;

  /// Screen reader hint: what a tap does
  ///
  /// In en, this message translates to:
  /// **'show the Gregorian date'**
  String get showGregorianDate;

  /// Button that opens the automatic counting setup
  ///
  /// In en, this message translates to:
  /// **'Auto counting'**
  String get autoCount;

  /// Button while automatic counting runs
  ///
  /// In en, this message translates to:
  /// **'Stop auto counting'**
  String get autoCountStop;

  /// Dialog title
  ///
  /// In en, this message translates to:
  /// **'Setup Auto Counter'**
  String get autoCountTitle;

  /// Tab: set the pace by tapping
  ///
  /// In en, this message translates to:
  /// **'Touch'**
  String get autoCountTouch;

  /// Tab: set the pace in seconds
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get autoCountTimer;

  /// Instruction on the Touch tab
  ///
  /// In en, this message translates to:
  /// **'Set your auto count delay by tapping below 3 times at your required speed.'**
  String get autoCountTouchHint;

  /// Instruction on the Timer tab
  ///
  /// In en, this message translates to:
  /// **'Set your auto count delay in seconds.'**
  String get autoCountTimerHint;

  /// Label of the area to tap
  ///
  /// In en, this message translates to:
  /// **'Tap'**
  String get autoCountTap;

  /// Measures the pace once more
  ///
  /// In en, this message translates to:
  /// **'Tap again'**
  String get autoCountTapAgain;

  /// The pace that was set
  ///
  /// In en, this message translates to:
  /// **'Every {seconds} sec'**
  String autoCountPace(String seconds);

  /// Status while automatic counting runs
  ///
  /// In en, this message translates to:
  /// **'Auto counting every {seconds} sec'**
  String autoCountRunning(String seconds);

  /// Button
  ///
  /// In en, this message translates to:
  /// **'One second less'**
  String get autoCountShorter;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'One second more'**
  String get autoCountLonger;

  /// Unit under the chosen number
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// Starts automatic counting
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// Screen title and button
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// Title of a day
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// Empty history
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get historyEmptyTitle;

  /// Empty history
  ///
  /// In en, this message translates to:
  /// **'Your daily counts appear here once you start counting.'**
  String get historyEmptyMessage;

  /// Today without counts
  ///
  /// In en, this message translates to:
  /// **'Nothing counted yet today'**
  String get historyNothingToday;

  /// A past day without counts
  ///
  /// In en, this message translates to:
  /// **'No dhikr on this day'**
  String get historyNothingOnDay;

  /// Opens the date picker
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get chooseDate;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get previousDay;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get nextDay;

  /// Label of the total count of a day
  ///
  /// In en, this message translates to:
  /// **'Repetitions'**
  String get dayRepetitions;

  /// Label of the number of dhikr counted on a day
  ///
  /// In en, this message translates to:
  /// **'Dhikr used'**
  String get dayDhikrUsed;

  /// Label of the reached daily goals
  ///
  /// In en, this message translates to:
  /// **'Goals reached'**
  String get dayGoalsReached;

  /// Note on a past day, because earlier goals are not stored
  ///
  /// In en, this message translates to:
  /// **'Compared with your current daily goals.'**
  String get dayGoalsNote;

  /// Count of a day compared with the average of the three days before, such as +22%
  ///
  /// In en, this message translates to:
  /// **'{change} vs 3-day average'**
  String historyComparison(String change);

  /// Shown instead of the comparison with the three days before
  ///
  /// In en, this message translates to:
  /// **'No counts in the 3 days before'**
  String get historyNoComparison;

  /// Title of the gauge in Analytics
  ///
  /// In en, this message translates to:
  /// **'Goal progress'**
  String get analyticsProgress;

  /// Explains the gauge when no dhikr has a daily goal
  ///
  /// In en, this message translates to:
  /// **'No dhikr has a daily goal, so all counts are compared with your default of {goal} a day. You can change it in Settings.'**
  String analyticsDefaultGoal(String goal);

  /// Explains why the gauge shows fewer repetitions than the figures
  ///
  /// In en, this message translates to:
  /// **'The graph includes only dhikr with a daily goal.'**
  String get analyticsOnlyGoals;

  /// Hint for screen readers
  ///
  /// In en, this message translates to:
  /// **'Show the count'**
  String get showCount;

  /// Hint for screen readers
  ///
  /// In en, this message translates to:
  /// **'Show the percentage'**
  String get showPercentage;

  /// Setting: repetitions a day used when no dhikr has a goal
  ///
  /// In en, this message translates to:
  /// **'Default daily goal'**
  String get defaultDailyGoal;

  /// Explains the default daily goal
  ///
  /// In en, this message translates to:
  /// **'Analytics uses this while no dhikr has a daily goal of its own.'**
  String get defaultDailyGoalHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
