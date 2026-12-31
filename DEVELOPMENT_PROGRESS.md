# Development progress

Each phase starts only after the previous one is approved.

| Phase | Scope | Status |
| --- | --- | --- |
| 0 | Project foundation | Done |
| 1 | Database, core infrastructure and Hijri calendar | Done |
| 2 | Dhikr module and app design | Approved 2026-12-29 |
| 3 | Dhikr history, daily summary and analytics | Approved 2026-12-30 |
| 4 | Quran reader and Khatm al-Quran journeys | Approved 2026-12-30 |
| 5 to 7 | Reminders, detailed analytics, announcements | Skipped for now |
| 8 | Android and iOS home screen widgets | Approved 2026-12-30 |
| 9 | UI/UX refinement | Built 2026-12-30, waiting for review |

Later phases are agreed one at a time. Modules still to build:
reminders, announcements and detailed analytics.

## Phase 0: foundation (2026-12-24)

Done:

- Existing Flutter template renamed to Tasbih, `com.ashiq.tasbih`
- Feature-first structure, Riverpod 3, go_router, Drift and code generation
- Light, dark and system themes; English and Arabic with right-to-left layout
- App shell with four placeholder tabs
- Documentation and tests

Checks:

| Check | Result |
| --- | --- |
| `dart format .` | Clean |
| `flutter analyze` | No issues |
| `flutter test` | 8 passed |
| Android debug build | Succeeded |
| iOS simulator debug build | Succeeded, without CocoaPods |
| Run on a device or simulator | Not done |

## Phase 1: database and Hijri calendar (2026-12-28)

Done:

- Eight Drift tables with constraints, foreign keys and indexes
- Domain entities, repository interfaces and Drift implementations
- Riverpod providers for the database, repositories and calendar
- Schema version 1 snapshot and migration checks
- Six predefined dhikr, seeded without duplicates
- Hijri calendar service, two methods, day adjustment, saved preferences and a
  current Hijri date provider

Checks:

| Check | Result |
| --- | --- |
| `dart run build_runner build` | Succeeded |
| `dart format .` | Clean |
| `flutter analyze` | No issues |
| `flutter test` | 62 passed |
| Date tests in three other time zones | Passed |
| Android debug build | Succeeded |
| iOS simulator debug build | Succeeded, without CocoaPods |
| Database opened on a device or simulator | Not done; no screen uses it yet |

Decisions for Phase 2 (details in ARCHITECTURE.md, "Counting rules"):

- Reset clears the overall total and keeps all daily history.
- Reaching the daily limit or the overall target shows a completion message;
  counting continues, and the exceeded count is shown separately.
- The Hijri date adjustment stays available to the user.

## Phase 2: dhikr module (2026-12-28)

Done:

- Welcome screen, home screen, dhikr form, counting screen, analytics card and
  settings, following the supplied designs
- Five counting styles, chosen from the options of the counting screen and used for
  every dhikr
- Counting session logic: one count per gesture, undo, reset, goal messages
- Saved name, appearance, language and counting style
- No change to the database schema

Changed after the first review (2026-12-29):

- Smaller home header, settings button, navigation bar, back and options buttons
- Archiving replaced by deleting, with a confirmation
- New Dhikr starts an un named dhikr at once; it is named from the edit form
- New design of the dhikr list
- New swipe style; misbaha beads on a curved cord with a gap after the counted ones

Changed after the second review (2026-12-29):

- Edit icon beside the title of an un named dhikr on the counting screen
- Home date starts as Gregorian (DD MM YYYY) and flips to Hijri; no date on the
  counting screen
- Misbaha beads count when pulled up as well as down
- Automatic counting, set up by three taps or in seconds (1 to 60)

Checks:

| Check | Result |
| --- | --- |
| `dart run build_runner build` | Succeeded |
| `dart format .` | Clean |
| `flutter analyze` | No issues |
| `flutter test` | 112 passed |
| Screens rendered in light, dark, English, Arabic, landscape, and on a small phone with double text size | Reviewed, problems fixed |
| Android debug build | Succeeded |
| iOS simulator debug build | Succeeded |
| Run on a device or simulator | iPhone 16e simulator (iOS 18.3): first start, adding a preset, counting, undo, reset and restart, then the changes after the review. Android and iOS confirmed by the project owner before those changes |

Limitations:

- Undo covers the counts made since the counting screen was opened, and not those
  before a reset.
- The counting style applies to all dhikr. A style per dhikr would need a database
  migration.
- Automatic counting stops when the counting screen or the app is left. Its pace is
  remembered only while the counting screen is open.
- Deleting a dhikr also removes its counts from the analytics.
- Dhikr archived in an earlier build appear in the list again.
- The Quran tab is a placeholder.
- Vocalized Arabic uses the Damascus font on iOS, because the default misplaces
  vowel marks.

## Phase 3: history, daily tracking and analytics (2026-12-29)

Done:

- History page, opened from Analytics: any day by arrows or date picker, its total,
  dhikr used and goals reached, and a tile for each dhikr with its count and a small
  graph of the three days before
- Analytics gauge for today, 7 days or 30 days, animated, as a percentage or a count
- Default daily goal in the settings (500 at first)
- Daily rollover checked for midnight, resuming and time zone changes

Changed after the first review: counting sessions are no longer stored, and the
separate pages for a day and for one dhikr are gone. The database is at version 2, with
a tested migration.

Changed after the second review:

- The home date starts as Hijri and flips to Gregorian, as in 30 Dec 2025
- New Dhikr, Undo and Reset are restyled, and the progress ring is a gradient
- Only a dhikr with a daily goal has a progress ring in the list; others show today's
  count on a plain tile
- On the counting screen only the dhikr scrolls, with a scrollbar when it is long.
  Today's and the overall count always stay visible
- Counts in the list are never shortened, cut off or split. Totals that do not fit
  beside the options button get a row of their own. Tested from 999 to 99,999,999, at
  320 to 800 wide and up to three times the text size

Checks:

| Check | Result |
| --- | --- |
| `dart run build_runner build` | Succeeded |
| `dart format .` | Clean |
| `flutter analyze` | No issues |
| `flutter test` | 142 passed |
| All tests in the time zones Asia/Kolkata, Pacific/Kiritimati and Pacific/Pago_Pago | Passed |
| Screens rendered in light, dark, English, Arabic, and on a small phone with double text size | Reviewed |
| Android debug build | Succeeded |
| iOS simulator debug build | Succeeded |
| iPhone 16e simulator | Upgraded an existing database without losing a count; checked the gauge, the flip and History. Android not run |

Limitations:

- Past days are compared with the current daily goals. Storing the goal of each day
  would need a database migration.
- The 7 and 30 day goals always cover the full range, so new users start low.
- A phone that changes its time zone while the app stays open shows the new day when
  the app is resumed or at the next midnight. Counts always use the right day.

## Phase 4: Quran reader and Khatm (2026-12-30)

Done:

- Quran tab: continue reading, khatm summary, surahs, juz, bookmarks and surah search
- Reader by mushaf page, with going to any ayah, bookmarks and the last position
- Khatm journeys: create, edit, pause, resume, complete, record and undo a reading
- Khatm dashboard, list of journeys and reading history
- Tanzil text and metadata bundled unchanged; source and licence shown in the app
- Database version 3 (Quran bookmarks), with a tested migration

Content source, licences and calculations are in [ARCHITECTURE.md](ARCHITECTURE.md).

Checks:

| Check | Result |
| --- | --- |
| `dart run build_runner build` | Succeeded |
| `dart format .` | Clean |
| `flutter analyze` | No issues |
| `flutter test` | 225 passed |
| Quran files | Checksums, 114 surahs and 6,236 ayahs match the source |
| Screens rendered in light, dark, landscape, and on a small phone with double text size | Reviewed, problems fixed |
| Android debug build | Succeeded |
| iOS simulator debug build | Succeeded |
| Run on a device or simulator | Not done; left to the project owner |

Limitations:

- Line breaks differ from the printed mushaf.
- No translation, transliteration, tafsir or audio.
- The text size follows the phone's setting; the reader has no control of its own.
- Readings are always recorded for today and in order. A missed day cannot be added
  later.
- One active journey at a time.
- No reminders yet.

## Phase 8: home screen widgets (2026-12-30)

Done:

- Dhikr widget: name, Arabic text, overall count, today's count, daily goal, count button,
  opening the dhikr. Several widgets with different dhikr; two layouts by size
- Quran widget: last position and active khatm, opening the reader
- Android with `RemoteViews`; iOS with WidgetKit, App Intents and an App Group
- Counts from widgets recorded exactly once with the existing counting rules
- History and analytics totals calculated by the database instead of in memory
- No change to the database schema and no new package in the app

Checks:

| Check | Result |
| --- | --- |
| `dart format .` | Clean |
| `flutter analyze` | No issues |
| `flutter test` | 242 passed |
| Android unit tests (`./gradlew :app:testDebugUnitTest`) | 9 passed |
| iOS unit tests (`RunnerTests`) | 6 passed, with 100 taps at the same time |
| Android debug and release build | Succeeded |
| iOS simulator debug build | Succeeded |
| Android emulator (API 37) | Preview, adding, choosing, resizing, counting with the app closed, recording, opening the dhikr |
| iOS widgets on a simulator or device | Not done; left to the project owner |
| iOS 15 and 16 | Compiled only; no such simulator is installed |

Open:

- On the emulator, 10 injected taps 26 ms apart counted 9, and 4 counted 3. The cause is not
  known. Check normal and fast tapping on a phone.
- The App Group needs a development team in Xcode before the app runs on an iPhone.

## Phase 9: UI/UX refinement (2026-12-30)

Every main page was rendered in light, dark, Arabic, and on a 320 x 568 screen with double
text size, before and after the changes.

Done:

- Shared widgets for empty, error and not-found states, confirmations, search and thin
  progress bars; one theme definition for dialogs, sheets, menus, chips and buttons
- Edit Dhikr: Save always in reach, fields start at the top, scrolls to a wrong value, asks
  before unsaved changes are lost
- Home lists the last counted dhikr first; editing or resetting does not move a dhikr
- Names are no longer broken in the middle of a word with large text
- Quran reader: seven text sizes, remembered, also in the settings with a preview. Words are
  never split; a page uses a smaller size if a word would not fit. The text is unchanged
- Bookmarks: juz and Arabic name, and undo after removing one
- Khatm: today's reading with a bar comes before the dates
- Touch areas of New Dhikr, the date and the ayah label are at least 48 pixels high
- Quran lists build only the rows on screen

Checks: `flutter analyze` without issues, 254 tests passed, Android release and iOS
simulator builds succeeded. `test/app/polish_test.dart` checks touch areas, labels and
contrast of eight pages in both themes. Not tried on a device.

## Introduction pages (2026-12-31, branch `feature/on_boarding_pages`)

- Four pages before the name question on the first start: counting styles, Quran and
  Khatm, goals and progress, widgets and offline use. They can be skipped, swiped and gone back
- Shown once; people who already have a name do not get them. Settings > Help opens them again
- Pictures drawn in code with one shared frame and the app's colours, so no image files
- The name question has the same picture style

Checks: `flutter analyze` without issues, 265 tests passed, Android release build succeeded.
Rendered in light, dark, Arabic, landscape and on a small screen with double text size. Not
tried on a device.

## App icon (2026-12-31)

- Made from `store/logo_original.png`: all iOS sizes, Android launcher icons with adaptive and
  themed layers, and the store images `store/play_store_icon_512.png` and
  `store/app_store_icon_1024.png`
- Android and iOS simulator builds succeeded. Not seen on a device yet

## Version 1.0.0 and updates (2026-12-31, branch `feature/version_control`)

- Version 1.0.0, build 1, on Android and iOS. The README explains how to release a version
- A message when the store has a newer version, once for each version
- Settings > About with the app name, the version and the update check

Checks: `flutter analyze` without issues, 274 tests passed, Android release and iOS simulator
builds succeeded. The update itself can only be tried with an app installed from a store, for
example with Google Play's internal testing.

## Privacy, deleting data and feedback (2026-12-31)

- Settings > Privacy > Delete my data erases everything and shows the first start again. The
  app has no accounts, so there is none to delete
- Privacy policy in English and Arabic, in the app and as `docs/privacy-policy.html`
- Settings > Help > Send feedback opens an email

Checks: `flutter analyze` without issues, 280 tests passed, Android release and iOS simulator
builds succeeded. Rendered in light, dark, Arabic, landscape and on a small screen with double
text size. Not tried on a device.

## Launch screen (2026-12-31)

- The Tasbih icon on the app's dark purple, the same in light and dark mode
- Android 12 and later draw it from `values-v31/styles.xml`, older versions from
  `drawable/launch_background.xml`; iOS uses `LaunchScreen.storyboard`

Checks: 281 tests passed, Android release and iOS simulator builds succeeded.

## Open items

- The launch screen has not been seen on a device yet.
- Android release builds use the debug signing key. Set up release signing before
  publishing.
- CocoaPods is not installed on the development Mac. Phase 0 does not need it,
  but a future plugin without Swift Package Manager support would.
- The `web/` folder from the original template remains, but web is not a target.
- Arabic text needs review by a fluent speaker, including the interface, the predefined dhikr,
  their transliterations and the Hijri month names.
