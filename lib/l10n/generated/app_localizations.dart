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
  /// **'Un named dhikr'**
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

  /// Edit button beside an un named dhikr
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

  /// Number of mushaf pages
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 page} other{{text} pages}}'**
  String pageUnit(int count, String text);

  /// Number of ayahs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 ayah} other{{text} ayahs}}'**
  String ayahUnit(int count, String text);

  /// Number of days
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day} other{{text} days}}'**
  String dayUnit(int count, String text);

  /// Opens the reader at the last position
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get quranContinue;

  /// Opens the reader at the first ayah
  ///
  /// In en, this message translates to:
  /// **'Start reading'**
  String get quranStart;

  /// Shown before the first reading
  ///
  /// In en, this message translates to:
  /// **'Your place is saved as you read.'**
  String get quranStartHint;

  /// An ayah number
  ///
  /// In en, this message translates to:
  /// **'Ayah {number}'**
  String quranAyah(String number);

  /// A page number of the mushaf
  ///
  /// In en, this message translates to:
  /// **'Page {number}'**
  String quranPage(String number);

  /// A juz number
  ///
  /// In en, this message translates to:
  /// **'Juz {number}'**
  String quranJuz(String number);

  /// A surah name with an ayah number
  ///
  /// In en, this message translates to:
  /// **'{surah} {ayah}'**
  String quranPlace(String surah, String ayah);

  /// Two short facts beside each other
  ///
  /// In en, this message translates to:
  /// **'{first} · {second}'**
  String quranPlaceLine(String first, String second);

  /// List of surahs
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get quranSurahs;

  /// List of juz
  ///
  /// In en, this message translates to:
  /// **'Juz'**
  String get quranJuzs;

  /// List of bookmarked ayahs
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get quranBookmarks;

  /// Surah revealed in Makkah
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get quranMeccan;

  /// Surah revealed in Madinah
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get quranMedinan;

  /// Search field above the surah list
  ///
  /// In en, this message translates to:
  /// **'Search surahs'**
  String get quranSearch;

  /// Empty search result
  ///
  /// In en, this message translates to:
  /// **'No surah matches your search.'**
  String get quranNoResults;

  /// Empty bookmark list
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet. Tap the bookmark below an open page to save your place.'**
  String get quranNoBookmarks;

  /// Reader button
  ///
  /// In en, this message translates to:
  /// **'Bookmark this ayah'**
  String get quranAddBookmark;

  /// Reader button and bookmark list
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get quranRemoveBookmark;

  /// Reader button
  ///
  /// In en, this message translates to:
  /// **'Previous ayah'**
  String get quranPreviousAyah;

  /// Reader button
  ///
  /// In en, this message translates to:
  /// **'Next ayah'**
  String get quranNextAyah;

  /// Opens a surah and ayah selection
  ///
  /// In en, this message translates to:
  /// **'Go to ayah'**
  String get quranGoTo;

  /// Opens the selected ayah
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get quranOpen;

  /// Reader button that opens the khatm recording page
  ///
  /// In en, this message translates to:
  /// **'Record reading up to here'**
  String get quranMarkRead;

  /// Selects a surah
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get fieldSurah;

  /// Number field for an ayah
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get fieldAyah;

  /// The ayah does not exist in the surah
  ///
  /// In en, this message translates to:
  /// **'Enter an ayah from 1 to {max}.'**
  String errorAyah(String max);

  /// Page with source and licence
  ///
  /// In en, this message translates to:
  /// **'About the Quran text'**
  String get quranSource;

  /// Explains the source
  ///
  /// In en, this message translates to:
  /// **'This text is an unchanged copy from the Tanzil Project. It is stored in the app and works without internet.'**
  String get quranSourceIntro;

  /// Edition of the Quran text
  ///
  /// In en, this message translates to:
  /// **'Edition'**
  String get quranSourceEdition;

  /// Licence of the Quran text
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get quranSourceLicense;

  /// Origin of the page numbers
  ///
  /// In en, this message translates to:
  /// **'Pages and juz'**
  String get quranSourcePages;

  /// Origin of the page numbers
  ///
  /// In en, this message translates to:
  /// **'{layout}, from the Tanzil metadata (CC BY)'**
  String quranSourcePagesValue(String layout);

  /// Font of the Quran text
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get quranSourceFont;

  /// Link to the source
  ///
  /// In en, this message translates to:
  /// **'Open tanzil.net'**
  String get quranSourceLink;

  /// Shown when no browser opens
  ///
  /// In en, this message translates to:
  /// **'The page could not be opened. Visit {url}'**
  String quranSourceLinkFailed(String url);

  /// Heading above the original notice
  ///
  /// In en, this message translates to:
  /// **'Copyright notice'**
  String get quranSourceNotice;

  /// Opens the licence list
  ///
  /// In en, this message translates to:
  /// **'All licences'**
  String get openSourceLicenses;

  /// A reading of the whole Quran
  ///
  /// In en, this message translates to:
  /// **'Khatm journey'**
  String get khatm;

  /// Suggested name of a new journey
  ///
  /// In en, this message translates to:
  /// **'Khatm al-Quran'**
  String get khatmDefaultTitle;

  /// Invites to start a journey
  ///
  /// In en, this message translates to:
  /// **'Read the whole Quran by a date you choose.'**
  String get khatmIntro;

  /// Opens the form or saves it
  ///
  /// In en, this message translates to:
  /// **'Start a journey'**
  String get khatmStart;

  /// Title of the form
  ///
  /// In en, this message translates to:
  /// **'New journey'**
  String get khatmNew;

  /// Title of the form
  ///
  /// In en, this message translates to:
  /// **'Edit journey'**
  String get khatmEdit;

  /// Name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get khatmName;

  /// Start date
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get khatmStartDate;

  /// Target date
  ///
  /// In en, this message translates to:
  /// **'Target date'**
  String get khatmTargetDate;

  /// Daily portion
  ///
  /// In en, this message translates to:
  /// **'About {pages} a day'**
  String khatmPerDay(String pages);

  /// Explains the daily portion
  ///
  /// In en, this message translates to:
  /// **'For {days}, to finish {pages}'**
  String khatmPerDayFor(String days, String pages);

  /// Enter a name of up to {max} characters.
  ///
  /// In en, this message translates to:
  /// **'Enter a name of up to {max} characters.'**
  String khatmErrorTitle(String max);

  /// The target date must not be before the start date.
  ///
  /// In en, this message translates to:
  /// **'The target date must not be before the start date.'**
  String get khatmErrorOrder;

  /// The target date has already passed.
  ///
  /// In en, this message translates to:
  /// **'The target date has already passed.'**
  String get khatmErrorPast;

  /// Only one journey can be active. Pause or complete the current one first.
  ///
  /// In en, this message translates to:
  /// **'Only one journey can be active. Pause or complete the current one first.'**
  String get khatmErrorActive;

  /// Journey status
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get khatmPaused;

  /// Journey status
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String khatmNotStarted(String date);

  /// Journey status
  ///
  /// In en, this message translates to:
  /// **'Ahead of plan'**
  String get khatmAhead;

  /// Journey status
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get khatmOnTrack;

  /// Journey status
  ///
  /// In en, this message translates to:
  /// **'Behind plan'**
  String get khatmBehind;

  /// Journey status
  ///
  /// In en, this message translates to:
  /// **'Target date passed'**
  String get khatmOverdue;

  /// Heading
  ///
  /// In en, this message translates to:
  /// **'Today’s reading'**
  String get khatmToday;

  /// Goal of today
  ///
  /// In en, this message translates to:
  /// **'Read up to {place}'**
  String khatmReadUpTo(String place);

  /// Today’s reading is done
  ///
  /// In en, this message translates to:
  /// **'Today’s reading is done'**
  String get khatmTodayDone;

  /// {read} of {goal} read today
  ///
  /// In en, this message translates to:
  /// **'{read} of {goal} read today'**
  String khatmTodayAmount(String read, String goal);

  /// Button and page title
  ///
  /// In en, this message translates to:
  /// **'Record reading'**
  String get khatmRecord;

  /// Choose the last ayah you finished. Opening or scrolling pages never changes your journey.
  ///
  /// In en, this message translates to:
  /// **'Choose the last ayah you finished. Opening or scrolling pages never changes your journey.'**
  String get khatmRecordHint;

  /// Start of the reading
  ///
  /// In en, this message translates to:
  /// **'From {place}'**
  String khatmRecordFrom(String place);

  /// End of the reading
  ///
  /// In en, this message translates to:
  /// **'To {place}'**
  String khatmRecordTo(String place);

  /// You have already recorded up to {place}.
  ///
  /// In en, this message translates to:
  /// **'You have already recorded up to {place}.'**
  String khatmRecordAlready(String place);

  /// This completes your journey.
  ///
  /// In en, this message translates to:
  /// **'This completes your journey.'**
  String get khatmRecordFinishes;

  /// Confirms the reading
  ///
  /// In en, this message translates to:
  /// **'I have read this'**
  String get khatmRecordConfirm;

  /// Reading recorded.
  ///
  /// In en, this message translates to:
  /// **'Reading recorded.'**
  String get khatmRecorded;

  /// You have completed your khatm. May Allah accept it.
  ///
  /// In en, this message translates to:
  /// **'You have completed your khatm. May Allah accept it.'**
  String get khatmCompletedMessage;

  /// This journey is not active now.
  ///
  /// In en, this message translates to:
  /// **'This journey is not active now.'**
  String get khatmNotActive;

  /// Pause journey
  ///
  /// In en, this message translates to:
  /// **'Pause journey'**
  String get khatmPause;

  /// Resume journey
  ///
  /// In en, this message translates to:
  /// **'Resume journey'**
  String get khatmResume;

  /// Your progress and history are kept. Resume when you are ready.
  ///
  /// In en, this message translates to:
  /// **'Your progress and history are kept. Resume when you are ready.'**
  String get khatmPausedHint;

  /// Complete journey
  ///
  /// In en, this message translates to:
  /// **'Complete journey'**
  String get khatmComplete;

  /// Complete this journey?
  ///
  /// In en, this message translates to:
  /// **'Complete this journey?'**
  String get khatmCompleteTitle;

  /// This records the remaining {pages} as read today. It cannot be undone.
  ///
  /// In en, this message translates to:
  /// **'This records the remaining {pages} as read today. It cannot be undone.'**
  String khatmCompleteMessage(String pages);

  /// Undo last reading
  ///
  /// In en, this message translates to:
  /// **'Undo last reading'**
  String get khatmUndo;

  /// Undo the last reading?
  ///
  /// In en, this message translates to:
  /// **'Undo the last reading?'**
  String get khatmUndoTitle;

  /// The reading from {from} to {to} is removed from your history, and the journey goes back to where it was before.
  ///
  /// In en, this message translates to:
  /// **'The reading from {from} to {to} is removed from your history, and the journey goes back to where it was before.'**
  String khatmUndoMessage(String from, String to);

  /// Progress
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get khatmProgress;

  /// Remaining
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get khatmRemaining;

  /// Days left
  ///
  /// In en, this message translates to:
  /// **'Days left'**
  String get khatmDaysLeft;

  /// Estimated end date
  ///
  /// In en, this message translates to:
  /// **'At your pace'**
  String get khatmExpected;

  /// No estimate yet
  ///
  /// In en, this message translates to:
  /// **'After your first reading'**
  String get khatmExpectedUnknown;

  /// No estimate yet on the first day, until its portion is read
  ///
  /// In en, this message translates to:
  /// **'After today\'s reading'**
  String get khatmExpectedAfterToday;

  /// Date of the last reading
  ///
  /// In en, this message translates to:
  /// **'Last reading'**
  String get khatmCompletedOn;

  /// Heading of the graph
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get khatmWeek;

  /// Screen reader text for one bar
  ///
  /// In en, this message translates to:
  /// **'{date}: {pages}'**
  String khatmAmountOnDate(String date, String pages);

  /// Recent readings
  ///
  /// In en, this message translates to:
  /// **'Recent readings'**
  String get khatmRecent;

  /// See all
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get khatmSeeAll;

  /// Reading history
  ///
  /// In en, this message translates to:
  /// **'Reading history'**
  String get khatmHistory;

  /// No reading recorded yet.
  ///
  /// In en, this message translates to:
  /// **'No reading recorded yet.'**
  String get khatmHistoryEmpty;

  /// From one place to another
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String khatmRange(String from, String to);

  /// Khatm journeys
  ///
  /// In en, this message translates to:
  /// **'Khatm journeys'**
  String get khatmJourneys;

  /// Current
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get khatmCurrent;

  /// Completed
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get khatmCompletedList;

  /// {percent} read
  ///
  /// In en, this message translates to:
  /// **'{percent} read'**
  String khatmPercentRead(String percent);

  /// Button on the home screen widget, read by screen readers
  ///
  /// In en, this message translates to:
  /// **'Count once'**
  String get homeWidgetCount;

  /// Home screen widget without any dhikr
  ///
  /// In en, this message translates to:
  /// **'Add a dhikr in Tasbih first.'**
  String get homeWidgetEmpty;

  /// Home screen widget whose dhikr no longer exists
  ///
  /// In en, this message translates to:
  /// **'This dhikr was deleted. Choose another one.'**
  String get homeWidgetMissing;

  /// Leaving a form with unsaved changes
  ///
  /// In en, this message translates to:
  /// **'Discard your changes?'**
  String get discardTitle;

  /// Leaving a form with unsaved changes
  ///
  /// In en, this message translates to:
  /// **'What you changed here has not been saved.'**
  String get discardMessage;

  /// Confirms leaving without saving
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// Reader button and sheet title
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get quranTextSize;

  /// Reader text size
  ///
  /// In en, this message translates to:
  /// **'Smaller text'**
  String get quranTextSmaller;

  /// Reader text size
  ///
  /// In en, this message translates to:
  /// **'Larger text'**
  String get quranTextLarger;

  /// Message with an undo button
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed.'**
  String get quranBookmarkRemoved;

  /// Heading above the dates of a journey
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get khatmPlan;

  /// Introduction page about counting
  ///
  /// In en, this message translates to:
  /// **'Count your dhikr in the style you like: tap, swipe the beads, or let Auto mode count. Every count is saved, and your list is easy to manage.'**
  String get introCountMessage;

  /// Introduction page about goals
  ///
  /// In en, this message translates to:
  /// **'Set goals, analyse your progress'**
  String get introGoalsTitle;

  /// Introduction page about goals
  ///
  /// In en, this message translates to:
  /// **'Set a daily goal for any dhikr, then see today, 7 days and 30 days at a glance in Analytics.'**
  String get introGoalsMessage;

  /// Introduction page about the Quran
  ///
  /// In en, this message translates to:
  /// **'Read Quran every day and feel the blessings of Allah'**
  String get introQuranTitle;

  /// Introduction page about the Quran
  ///
  /// In en, this message translates to:
  /// **'Read Quran anytime, offline, at a text size that suits you, and plan a Khatm al-Quran with a finish date.'**
  String get introQuranMessage;

  /// Introduction page about widgets and offline use
  ///
  /// In en, this message translates to:
  /// **'Always within reach'**
  String get introWidgetTitle;

  /// Introduction page about widgets and offline use
  ///
  /// In en, this message translates to:
  /// **'Count from a widget on your home screen. Tasbih needs no account and works without internet.'**
  String get introWidgetMessage;

  /// Next introduction page
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get introNext;

  /// Leaves the introduction
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get introSkip;

  /// Closes the last introduction page
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get introStart;

  /// Read aloud for the page dots
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String introPage(String page, String total);

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get settingsHelp;

  /// Opens the introduction again
  ///
  /// In en, this message translates to:
  /// **'What Tasbih offers'**
  String get showIntroduction;

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// Name of the app with what it is
  ///
  /// In en, this message translates to:
  /// **'Tasbih : A misbaha to your Dhikr and Quran'**
  String get aboutTitle;

  /// The installed version, such as 1.0.0
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// Asks the app store for a newer version
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkForUpdates;

  /// While the app store is asked
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get updateChecking;

  /// No newer version in the app store
  ///
  /// In en, this message translates to:
  /// **'You have the latest version'**
  String get updateLatest;

  /// The app store could not be asked
  ///
  /// In en, this message translates to:
  /// **'Could not check. Tap to try again.'**
  String get updateCheckFailed;

  /// Title of the update message
  ///
  /// In en, this message translates to:
  /// **'A new version is available'**
  String get updateAvailable;

  /// Text of the update message
  ///
  /// In en, this message translates to:
  /// **'Update Tasbih to get the latest features and fixes. Your dhikr, counts and Quran progress are kept.'**
  String get updateMessage;

  /// Starts the update
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// Closes the update message
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// The update could not be started
  ///
  /// In en, this message translates to:
  /// **'Could not open the app store'**
  String get updateFailed;

  /// Opens an email to the developer
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get sendFeedback;

  /// Below the feedback entry
  ///
  /// In en, this message translates to:
  /// **'Tell us what to improve'**
  String get sendFeedbackHint;

  /// Subject of the feedback email
  ///
  /// In en, this message translates to:
  /// **'Tasbih {version} feedback'**
  String feedbackSubject(String version);

  /// The email could not be opened
  ///
  /// In en, this message translates to:
  /// **'No email app found. Write to {email}'**
  String feedbackFailed(String email);

  /// Settings section
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// Settings entry that erases everything
  ///
  /// In en, this message translates to:
  /// **'Delete my data'**
  String get deleteMyData;

  /// Below the entry
  ///
  /// In en, this message translates to:
  /// **'Erases everything and starts again'**
  String get deleteMyDataHint;

  /// Question before erasing
  ///
  /// In en, this message translates to:
  /// **'Delete all your data?'**
  String get deleteMyDataTitle;

  /// Text of the question
  ///
  /// In en, this message translates to:
  /// **'Your name, dhikr, counts, history, Quran bookmarks, khatm journeys and settings will be deleted from this device. This cannot be undone.'**
  String get deleteMyDataMessage;

  /// Confirms erasing
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get deleteMyDataAction;

  /// After erasing
  ///
  /// In en, this message translates to:
  /// **'All your data was deleted'**
  String get deleteMyDataDone;

  /// Erasing failed
  ///
  /// In en, this message translates to:
  /// **'Could not delete your data. Please try again.'**
  String get deleteMyDataFailed;

  /// Page title and settings entry
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// Start of the privacy policy
  ///
  /// In en, this message translates to:
  /// **'Tasbih works without an account. What you count and read stays on your device, and we do not receive it.'**
  String get privacyIntro;

  /// Date of the policy
  ///
  /// In en, this message translates to:
  /// **'Effective from 31 December 2026'**
  String get privacyDate;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'What is stored on your device'**
  String get privacyDeviceTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'Your name, your dhikr with their counts, goals and history, your last Quran position, bookmarks and khatm journeys, and your settings. The app uses them only to work for you. If you add a home screen widget, it shows some of them on your home screen.'**
  String get privacyDevice;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'No ads and no tracking'**
  String get privacyNoTrackingTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'The app has no ads and no analytics or tracking services. It does not ask for your location, contacts, photos or microphone. We do not sell or share personal data. Google Play and the App Store may show us general statistics, such as installs and crashes, that do not name you.'**
  String get privacyNoTracking;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'When the internet is used'**
  String get privacyInternetTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'The app asks the store whether a new version is available. On Android, Google Play does this. On iPhone, the app sends its own identifier and the region of your device to Apple, which also sees your IP address, as with any connection. Links you tap open in other apps or websites, which have their own privacy policies.'**
  String get privacyInternet;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get privacyBackupTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'If backups are turned on in your device settings, Google or Apple may keep a copy of the app data in your own account. We cannot see it. You can turn this off in your device settings.'**
  String get privacyBackup;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get privacyFeedbackTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'If you email us, we receive your email address and what you write. We use them only to answer you and to improve the app. Ask us at any time to delete your messages.'**
  String get privacyFeedback;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'Deleting your data'**
  String get privacyDeleteTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'Settings > Privacy > Delete my data deletes everything the app stored on your device, at once. Removing the app does this too. A backup made earlier by Google or Apple can remain until it is replaced or you delete it.'**
  String get privacyDelete;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get privacyChildrenTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'The app is suitable for all ages and does not send us personal data of anyone, including children.'**
  String get privacyChildren;

  /// Policy heading
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get privacyChangesTitle;

  /// Policy text
  ///
  /// In en, this message translates to:
  /// **'If this policy changes, the new version appears here with a new date.'**
  String get privacyChanges;

  /// Email entry below the policy
  ///
  /// In en, this message translates to:
  /// **'Questions about your privacy'**
  String get privacyContact;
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
