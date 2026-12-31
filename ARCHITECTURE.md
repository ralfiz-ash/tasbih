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
    settings/           Name, appearance, language, introduction seen
    text/               Search normalization, number parsing
    theme/              Colours, dimensions, themes
    time/               LocalDate, LocalTime, clock, current date
    widgets/            Shared widgets
  features/             dhikr, quran, khatm, analytics, announcements, settings,
                        introduction
    <feature>/
      data/             Drift, Firebase or preference access; repositories
      domain/           Entities, repository interfaces, use cases
      presentation/     Screens, widgets, Riverpod controllers
      <feature>_providers.dart   Connects repository interfaces to data/
  l10n/                 ARB files and generated localizations
```

## Rules

1. Imports go one way: `app` → `features` → `core`. A feature may use another
   feature's domain and the files directly in its root folder (providers, and shared
   parts such as `khatm_card.dart` and `ayah_label.dart`), but not its data or
   screens: analytics reads dhikr repositories, and khatm reads the Quran content.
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
is saved, the router redirects every route to `/introduction`, and once that was read or
skipped to `/welcome`. The settings can open `/introduction` again. Its pictures are drawn
in `introduction_hero.dart` with one shared frame; a new page only adds a subject.

### Database

Drift with one database for the whole app; see
[DATABASE_SCHEMA.md](DATABASE_SCHEMA.md). `appDatabaseProvider` owns the only
instance and closes it when the provider container is disposed. SQLite runs on a
background isolate, so queries do not block the interface.

Code outside the app's main isolate, such as a future notification action, must not
open a second instance without first enabling `shareAcrossIsolates`. Home screen widgets
never open the database; see [Home screen widgets](#home-screen-widgets).

**Totals are added up by SQLite**, not in widgets or providers. Nobody loads the whole
history:

| Read | Query | Index used |
| --- | --- | --- |
| Analytics: total per dhikr in a range | `SUM … GROUP BY counter_id` | `idx_dhikr_daily_records_local_date` |
| History: first and last counted day | One row from each end | `idx_dhikr_daily_records_local_date` |
| History: one day | That day and the three before it | `idx_dhikr_daily_records_local_date` |
| Home: last counted dhikr first | One lookup for each dhikr | Unique key (counter, date) |
| Widgets: every dhikr with today's count | One left join | Unique key (counter, date) |

A test checks these plans with `EXPLAIN QUERY PLAN`, so no index was added. Drift streams
rerun a query only when its tables change, and Riverpod keeps the result while a screen
shows it, so there is no separate cache that could become outdated. Saving a preference
that has not changed writes nothing. Khatm readings are still read completely: there is
one short row for each confirmed reading, and the plan needs all of them.

### Repositories

| Repository | Responsibility |
| --- | --- |
| DhikrCounterRepository | Counters, limits, counting, undo, reset, deleting |
| DhikrDailyRecordRepository | Reads daily history |
| DhikrPresetRepository | Lists and hides predefined dhikr |
| KhatmJourneyRepository | Khatm journeys |
| KhatmReadingRecordRepository | Adds readings, undoes the latest, and moves the journey |
| QuranContentRepository | Loads the bundled Quran text and metadata |
| QuranBookmarkRepository | Bookmarked ayahs |
| ReadingPositionRepository | Last-read ayah, stored in AppPreferences |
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

### Quran content

| | |
| --- | --- |
| Text | Tanzil Quran Text, Uthmani, version 1.1 (Hafs), from <https://tanzil.net>. CC BY 3.0; verbatim copies only |
| Metadata | Tanzil Quran Metadata, version 1.0: surah names, juz and page starts. CC BY |
| Font | Amiri Quran, SIL Open Font License 1.1 |
| Extent | 114 surahs, 6,236 ayahs, 30 juz, 604 pages (Madinah Mushaf) |

**Licence.** Tanzil allows use in any application when the source is indicated with a
link to tanzil.net, its notice is included and the text is not changed. The app does this
on the "About the Quran text" page (information button on the Quran tab), which names the edition
and shows the notice. The notices of the text and the font are also in the licence list.
`url_launcher` was added only to open that link.

**Unchanged text.** The two XML files are bundled exactly as downloaded. Tests compare
their SHA-256 checksums and count every surah and ayah. The reader shows the text of each
ayah as it is; the ayah number after it is drawn by the app. `.gitattributes` stops Git
from changing line endings.

**Offline.** The files are assets of the app, and nothing is downloaded. They are read once,
on a background isolate, and kept in memory. A damaged file gives an error with a retry
button and never a partial text. The text is not copied into the database.

**Packages considered** (December 2026). Both have MIT code, but say nothing about the
rights to the fonts, page images and text they include. A licence for code does not cover
those, so neither is used.

| Package | Findings |
| --- | --- |
| `qcf_quran_plus` 0.1.1 | Active. About 67 MB of page fonts |
| `imad_flutter` 1.1.1 | Active. About 112 MB with page images; brings Realm, Hive and audio packages that the app does not need |

**Another edition** needs a new `QuranContentRepository` and an updated source page.
Bookmarks and khatm positions are stored as surah and ayah, so they stay valid with any
edition that numbers ayahs in the same way.

### Quran reader

- One page of the mushaf at a time, turned from left to right as in a printed Quran. A
  page has the same ayahs as in the Madinah Mushaf, but its lines are filled to the width of
  the screen, so line breaks differ from print. Long pages scroll.
- The last position is saved when the reader opens, a page is turned or an ayah is
  tapped. It is separate from the khatm: **reading in the app never changes a journey.**
- The Arabic line height is large because pause marks stand high above the letters.

### Khatm progress

Calculated by `KhatmPlan` from the position reached and the page starts of the edition.
Nothing calculated is stored.

| Value | Calculation |
| --- | --- |
| Pages read | Finished pages, plus the share of the ayahs read on the current page |
| Percentage | Pages read / 604, rounded down; 100 only after the last ayah |
| Daily requirement | Pages left at the start of today / days left including today, rounded up. After the target date everything left is due today |
| Read up to | The last ayah finished once today's requirement is read |
| Ahead | More was read than an even distribution requires by tonight |
| Behind | Less was read than it required by last night |
| On track | Anything between |
| At your pace | Days needed for the rest at the average of the days before today. Today counts too when that gives an earlier date; on the first day only once its requirement is read |

Pages are used, not ayahs, because ayahs differ too much in length for a fair daily
portion. The share of a partly read page is an approximation: a long and a short ayah on
the same page count equally.

Rules:

- Only a confirmed reading changes progress. The user names the last ayah finished;
  the reading starts after the previous one.
- A reading must move forward. The repository compares the previous position in the same
  transaction, so a double tap cannot record a reading twice.
- A reading belongs to today. After travelling west it belongs to the latest reading date,
  so the history stays in order.
- At most one journey is active. Another can start or resume when it is paused or
  completed. Pausing keeps the target date, so the daily requirement grows.
- The last ayah completes the journey. "Complete" records everything left, after a
  confirmation.
- Pausing and completing never delete readings. Only "Undo last reading" removes one,
  after a confirmation, to correct a mistake. Completed journeys cannot be changed.

`activeKhatmProvider` gives the target date, daily requirement and today's progress. A
later reminder phase can use it; no notifications exist yet.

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

### Home screen widgets

```text
Drift ──> snapshot (JSON) ──> native store ──> widget
  ^                               │
  └── recordCount <── waiting counts <── tap on +
```

**Drift is the only source of truth.** The widgets cannot open the database: they run
without Flutter, on iOS even in another process. They read a copy, the *snapshot*, which
`HomeWidgetHost` writes after changes. The snapshot also holds the translated texts, so
the widgets use the language of the app. It does not contain the user's name.

**A tap on + is not a second counting system.** It is stored as a *waiting count* (id,
dhikr, day, number). The widget shows snapshot plus waiting counts. The app records them
with `recordCount`, the same call as a tap in the app, when it starts, resumes, or is
still running in the background (Android).

**Nothing is counted twice or lost:**

1. `takeCounts` seals the waiting counts. Later taps start a new entry, so an id always
   means the same repetitions.
2. `WidgetCountRepository.apply` records them and saves their ids in one transaction.
   Known ids are skipped.
3. `publish` writes the new snapshot and removes the recorded counts in one step, so the
   number shown never jumps.

If the app stops between two steps, the next run repeats them without effect. Counts of a
deleted dhikr are dropped. A count belongs to the day of the tap, not the day of recording.

| | Android | iOS |
| --- | --- | --- |
| Interface | `RemoteViews`, no extra library | WidgetKit, target `TasbihWidgets` |
| Store | SharedPreferences, written before the tap returns | File in the App Group `group.com.ashiq.tasbih`, with a file lock between the two processes |
| Count | Broadcast to a receiver that is not exported | `CountDhikrIntent` (App Intents), iOS 17 and later |
| Choose a dhikr | `DhikrWidgetConfigActivity` | "Edit Widget", iOS 17 and later |
| New day | One alarm at midnight that does not wake the phone | Second timeline entry at midnight |
| Code | `android/.../widget/` | `ios/TasbihWidgets/`, `ios/Runner/HomeWidgetChannel.swift` |

DataStore and Jetpack Glance were not used: the first is asynchronous and brings nothing
for two values, and the second adds Compose to the app.

**Refreshing.** While the app is open the widgets are hidden, so changes are collected
for 2 seconds and written at once when the app is left. An unchanged snapshot does not
refresh the widgets. Nothing polls.

**Opening.** A widget passes `dhikr/<id>`, `quran` or `app`. Dart accepts only these, and
opens the page above its tab. The Quran widget never changes the reading progress.

**Limitations:**

- Counts made on a widget appear in the history and analytics once the app has run again.
  Until then the widget shows them.
- iOS 15 and 16 have no buttons in widgets and no App Intents configuration. The widget
  shows the dhikr used last, with an arrow instead of +, and a tap opens it.
- The systems decide when widgets are redrawn. The new day can appear up to about ten
  minutes late on Android, or when the phone next wakes.
- There is no undo and no goal message on a widget. The bar shows a reached goal.
- After "Force stop" Android runs no widget code until the app is opened.

### App updates

`features/app_update` asks the store of the device for a newer version, so there is no server
to run. The app asks when it starts, and when it is opened again after a day. Each version is
offered once, only above the main pages, never while counting or reading. Settings > About
always shows the state and can start the update.

- **Android:** Google Play's in-app update (`in_app_update`) downloads and installs it. If
  that is not possible, the store page opens. Play does the networking, so the release build
  has no internet permission. It only works for an app installed from Google Play.
- **iOS:** Apple has no in-app update. The app reads the version from Apple's public lookup
  service, for the region of the device, and opens the App Store page. Only the bundle
  identifier and the region are sent. Versions that need a newer iOS are not offered.
- Without a connection nothing is shown, and everything else works as usual.
- Updates are never forced.

### Privacy and deleting data

There are no accounts, so "Delete my data" takes the place of deleting one. It empties every
table except the presets, in one transaction, and then cleans the database file. A table
added later is included automatically. Without a name the router shows the first start again,
and the home screen widgets are emptied by their next update.

The privacy policy is in the ARB files (`privacy…`). `docs/privacy-policy.html` has the same
text for the store listings, and a test compares them. **Change both, and the date, whenever
the app starts to store, send or share something new**, for example with Firebase.

### Shared page elements

Use these from `core/widgets/` instead of building new ones: `StatusMessage` (empty or
nothing found), `LoadError`, `NotFound`, `confirmAction` (questions; `destructive` for
deleting), `SearchField`, `ProgressLine`, `ProgressRing`, and `WholeWordsText` for names that
users enter. Shapes of dialogs, sheets, menus and buttons belong in `AppTheme`.

### Theme

Both themes come from one builder in `app_theme.dart`. Standard roles use
`ColorScheme`; brand colours without a role are in `AppColors`, a theme
extension. Values are estimated from the design reference images.

The dark theme uses neutral greys in clear steps (page, card, raised part). Violet and
gold are accents, and only the header, hero cards and navigation bar have a violet
background.

### Right-to-left

Use directional APIs (`EdgeInsetsDirectional`, `AlignmentDirectional`,
`start`/`end`) instead of left and right.
