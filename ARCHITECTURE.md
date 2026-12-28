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
    localization/       Selected language
    preferences/        Key-value preferences
    reminders/          Reminder types, shared by several features
    router/             Route paths
    theme/              Colours, dimensions, themes, selected theme mode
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

1. Imports go one way: `app` → `features` → `core`.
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
(router, database, theme, language) use `keepAlive: true`.

### Navigation

`StatefulShellRoute.indexedStack` gives each tab its own navigation stack, which
survives switching tabs. The branch order in `app_router.dart` must match the
destinations in `app_shell.dart`.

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
| DhikrCounterRepository | Counters, limits, archiving, counting, undo, reset |
| DhikrDailyRecordRepository | Reads daily history |
| DhikrSessionRepository | Starts, ends and lists sessions |
| DhikrPresetRepository | Lists and hides predefined dhikr |
| KhatmJourneyRepository | Khatm journeys |
| KhatmReadingRecordRepository | Adds readings and moves the journey |
| ReminderSettingsRepository | Reminder settings, not scheduling |
| AppPreferencesRepository | Key-value preferences |
| CalendarPreferencesRepository | Typed calendar preferences, stored in AppPreferences |

- Interfaces are in `domain/`, and Drift implementations in `data/`. The last two
  are in `core`, because every feature may need them.
- `DhikrCounterRepository.recordCount` is the only way to change counts. It
  updates the counter, daily record and session in one transaction. A negative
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
Daily records and sessions stay, so history, statistics and today's daily progress
do not change. The interface must say this when asking for confirmation, and must
not describe a reset as deleting anything. There is no action that deletes history.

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
