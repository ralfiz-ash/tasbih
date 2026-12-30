# Architecture

Tasbih uses feature-first Clean Architecture and works offline first.

## Structure

```text
lib/
  main.dart             Entry point and ProviderScope
  app/                  Puts the app together
    app.dart            MaterialApp: theme, locale, router
    router/             go_router configuration, not-found page
    shell/              Bottom navigation shell
  core/                 Shared code that knows nothing about features
    calendar/           Hijri calendar service, methods and preferences
    database/           Drift database, tables, seed data, error translation
    error/              StorageException types
    firebase/           Reserved for Firebase (README only)
    localization/       Number formatting
    preferences/        Key-value preferences
    reminders/          Reminder types, shared by several features
    router/             Route paths
    settings/           Name, appearance and language
    text/               Search normalization, number parsing
    theme/              Colours, dimensions, themes
    time/               LocalDate, LocalTime, clock, current date
    widgets/            Shared widgets
  features/             dhikr, quran, khatm, analytics, announcements, settings
    <feature>/
      data/             Drift, Firebase or preference access; repositories
      domain/           Entities, repository interfaces, use cases
      presentation/     Screens, widgets, Riverpod controllers
      <feature>_providers.dart   Connects repository interfaces to data/
  l10n/                 ARB files and generated localizations
```

## Rules

1. Imports go one way: `app` → `features` → `core`. A feature may use another
   feature's domain and providers, but not its data or screens: analytics reads
   dhikr repositories.
2. Within a feature, `presentation` and `data` depend on `domain`. `domain`
   imports no Flutter UI, Drift or Firebase code.
3. Presentation never reads the database or an external service. It goes
   through a use case or a repository interface.
4. Add a use case only when it holds business logic, not to forward a call.
5. State is immutable. Asynchronous state uses `AsyncValue`, so loading, error
   and empty cases are handled explicitly.
6. Dhikr counting and analytics never depend on the network.

## Decisions

### `material_ui` instead of `flutter/material.dart`

Flutter now ships Material as the separate `material_ui` package, and the SDK
copy is deprecated. Always import `package:material_ui/material_ui.dart`. The
two libraries define separate classes, so mixing them breaks theme and
localization lookups.

For the same reason, `app.dart` does not use the generated
`AppLocalizations.localizationsDelegates`, which contains the deprecated SDK
delegates. A test checks that Material widgets are in Arabic. If a package still
uses the SDK library, wrap the app in `MaterialUiCompatibilityBridge`.

### Riverpod

Providers are generated with `@riverpod`. Providers that must outlive a screen
(router, database, settings) use `keepAlive: true`.

Automatic retries are off (`neverRetry`). Reads are local, so a failure is shown
immediately with a retry button instead of a long loading state.

### Navigation

`StatefulShellRoute.indexedStack` gives each tab its own navigation stack, which
survives switching tabs. Other pages open above the tabs. The branch order in `app_router.dart` must match the
destinations in `app_shell.dart`.

`app.dart` waits for the saved settings before it builds the router. While no name
is saved, the router redirects every route to `/welcome`.

### Database

Drift with one database for the whole app; see
[DATABASE_SCHEMA.md](DATABASE_SCHEMA.md). `appDatabaseProvider` owns the only
instance and closes it when the provider container is disposed. SQLite runs on a
background isolate, so queries do not block the interface.

Code outside the app's main isolate, such as a future notification action or
home screen widget, must not open a second instance without first enabling
`shareAcrossIsolates`.

### Repositories

| Repository | Responsibility |
| --- | --- |
| DhikrCounterRepository | Counters, limits, counting, undo, reset, deleting |
| DhikrDailyRecordRepository | Reads daily history |
| DhikrPresetRepository | Lists and hides predefined dhikr |
| KhatmJourneyRepository | Khatm journeys |
| KhatmReadingRecordRepository | Adds readings and moves the journey |
| ReminderSettingsRepository | Reminder settings, not scheduling |
| AppPreferencesRepository | Key-value preferences |
| CalendarPreferencesRepository | Typed calendar preferences, stored in AppPreferences |
| AppSettingsRepository | Name, appearance, language and default daily goal, stored in AppPreferences |
| CountingStyleRepository | Counting style, stored in AppPreferences |

- Interfaces are in `domain/`, and Drift implementations in `data/`. The
  preference, calendar and settings repositories are in `core`, because every
  feature may need them.
- `DhikrCounterRepository.recordCount` is the only way to change counts. It
  updates the counter and daily record in one transaction. A negative
  amount is an undo.
- `update` methods ignore counts and positions, so saving a form that was opened
  earlier cannot overwrite newer progress.
- Repositories never block a count because of a limit. Progress, the
  exceeded count and the completion message are business logic and belong in the
  domain layer; see [Counting rules](#counting-rules).
- All failures are `StorageException`s: record not found, invalid record, record
  in use, duplicate record, or storage failure.

### Counting rules

Decided on 2026-12-28.

**Reset is not deletion.** Resetting a counter sets its overall total to zero.
Daily records stay, so history, statistics and today's daily progress
do not change. The interface must say this when asking for confirmation, and must
not describe a reset as deleting anything.

**Automatic counting.** `AutoCounter` calls the same `CountingController.count()` as
a tap, so goals, undo and history work alike. Like manual counting it continues past
a goal. It stops when the user leaves the screen, edits, resets or deletes, when a
count cannot be saved, and when the app is hidden, so nothing is counted unseen.
While it runs the screen stays on through a small platform channel
(`core/device/screen_awake.dart`, `MainActivity.kt`, `AppDelegate.swift`); a package
would have added ten more for one line of native code per platform.

**Deleting removes everything.** Decided on 2026-12-29, replacing the archive.
Deleting a counter permanently removes its daily records and reminders in
one transaction, so its counts also leave the analytics. The interface always asks
first.

**Names are optional.** An unnamed counter stores an empty name, and the interface
shows a translated placeholder. A counter that was started but never used or edited
is not listed, and `StartDhikrCounter` reuses it.

**Limits are goals, not caps.** The daily limit and the overall target behave the
same way. The daily limit is compared with today's record, and the overall target
with the counter's total since its last reset. With a limit of 100:

| Count | Progress | Exceeded | Behaviour |
| --- | --- | --- | --- |
| 99 | 99% | 0 | |
| 100 | 100% | 0 | Show the completion message |
| 101 | 100% | 1 | Counting continues and is recorded |

The stored count is always the real one (101). Progress and the exceeded count are
calculated from it and never stored.

### Counting flow

```text
CountInput (gesture) → CountingController → CountingSession
                                              → recordCount (one transaction)
Drift streams → dhikrOverviewsProvider → list and counting screen
```

- Screens show only what the database streams report, so the interface never
  displays a count that was not saved.
- `CountingSession` (domain) runs operations one after another. Fast taps are
  neither lost nor mixed with an undo or reset.
- It remembers the day of each count, so an undo after midnight corrects the right day.
  A reset clears what can be undone and changes no daily record.
- Start and end times are not stored. Decided on 2026-12-29: the daily counts are enough,
  and sessions would only make the database grow.
- A goal is reported only by the count that equals it, so it is announced once, and
  again only if the goal is raised and reached again.
- `SaveDhikrCounter` (domain) validates the form and rejects duplicate names.

Every counting style is a widget with one `onCount` callback. To add one, extend
`CountingStyle`, `CountInput` and the options sheet.

### History

```text
daily records + counters → DhikrDaySummary → daySummaryProvider
```

- Totals always come from the daily records, which a reset does not change, and not
  from the counter's overall total.
- A dhikr whose counts were all undone is left out.
- Past days are compared with the current daily goals, because earlier goals are not
  stored. The page says so. A dhikr created later does not count as a missed goal.

- One page shows the selected day. Its tiles compare each dhikr with the average of the
  three days before; days without counts are 0. When all three are 0 there is no
  percentage, and a dashed line replaces the graph.

### Analytics

`summarizeRange` compares today, the last 7 days and the last 30 days with a goal:

- The goal is the sum of all enabled daily goals, times the days of the range.
- Only dhikr with a daily goal count towards it, each up to its own goal for the whole
  range. More on one day makes up for less on another, but one dhikr never makes up
  for another.
- While no dhikr has a daily goal, all counts are compared with the default daily goal
  from the settings (500 at first).
- Overall targets are not used, because they do not belong to a number of days.

### Days and time zones

- A count belongs to the calendar day shown on the phone at that moment, stored as
  `YYYY-MM-DD`. It never moves to another day, whatever happens to the time zone later.
- One record per counter and day is guaranteed by a unique key and by adding counts in
  a transaction.
- `currentDateProvider` notices a new day by one timer for the next local midnight and
  when the app resumes. Everything that shows today watches it. It does not poll.
- Travelling west across midnight makes the earlier day current again. Its record
  continues, and the later day stays in the history. When that day begins again, its
  record continues too.

### Providers

```text
clockProvider ─────────────┐
appDatabaseProvider ───────┴─> repository providers
                                 └─> appPreferencesRepositoryProvider
                                       └─> calendarPreferencesRepositoryProvider
                                             └─> calendarPreferencesProvider
                                                   └─> hijriCalendarServiceProvider ┐
currentDateProvider ────────────────────────────────────────────────────────────────┴─> currentHijriDateProvider
```

Providers return the interface type, so tests can override any of them.
`currentDateProvider` refreshes when the app resumes and once at the next local
midnight, only while something listens to it. It does not poll.

### Hijri calendar

`HijriCalendarService` converts dates in both directions, offline, using the
user's method and adjustment. `HijriCalendarFormatter` formats them.

| Method | Source | Range |
| --- | --- | --- |
| Umm al-Qura (default) | `hijri` package 3.0.1 with two corrections | 1356–1500 AH (March 1937 – November 2077) |
| Civil (tabular) | Own arithmetic, 30-year cycle | 1–2000 AH |

The user can always adjust the date, whichever method is selected. An adjustment
of up to 5 days in either direction is added to the calculated date
and removed again when converting back.

**Why `hijri`.** It is the most used Hijri package, is maintained, has no
dependencies and works offline. `hijri_core` had slightly better data but almost
no users. Only the conversions of `hijri` are used, behind
`HijriCalendarEngine`, so it can be replaced without affecting other code.

**How it was checked** (December 2026):

- Apple's and Java's Umm al-Qura calendars match each other on every day from 1924
  to 2079. From April 2000 to July 2029, `hijri` differed from them only in Jumada
  al-Akhirah of 1427 and 1446. `UmmAlQuraEngine` corrects both.
- From August 2029, Apple and Java start about a third of the months a day later
  than `hijri`. A calculation of the published rule (new moon before sunset in
  Makkah, and moonset after sunset) agreed with `hijri` in about 99% of these
  months. The package is therefore not corrected there.
- The civil calendar matches Apple's on every day from 1924 to 2079.

**Limitations.**

- Calculated calendars do not predict local moon sighting. The methods can differ
  from each other, and from announcements, by a day or sometimes two. For example,
  7 July 2024 is 1 Muharram 1446 in Umm al-Qura and 30 Dhu al-Hijjah 1445 in the
  civil calendar. This is what the adjustment is for.
- The adjustment applies to every date, past ones included. It cannot correct a
  single month.
- Days change at midnight, not at sunset (Maghrib).
- Umm al-Qura dates before April 2000 can be a day off.
- Dates outside a method's range throw `HijriDateOutOfRangeException`.

**Adding a method:** implement `HijriCalendarEngine`, add a value to
`HijriCalendarType` and extend `HijriCalendarEngine.of`.

### Theme

Both themes come from one builder in `app_theme.dart`. Standard roles use
`ColorScheme`; brand colours without a role are in `AppColors`, a theme
extension. Values are estimated from the design reference images.

### Right-to-left

Use directional APIs (`EdgeInsetsDirectional`, `AlignmentDirectional`,
`start`/`end`) instead of left and right.
