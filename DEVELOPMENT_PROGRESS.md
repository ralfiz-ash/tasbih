# Development progress

Each phase starts only after the previous one is approved.

| Phase | Scope | Status |
| --- | --- | --- |
| 0 | Project foundation | Done |
| 1 | Database, core infrastructure and Hijri calendar | Done |
| 2 | Dhikr module and app design | Approved 2026-12-29 |

Later phases are agreed one at a time. Modules still to build: Quran, Khatm,
detailed analytics, announcements, reminders and home screen widgets.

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
- New Dhikr starts an unnamed dhikr at once; it is named from the edit form
- New design of the dhikr list
- New swipe style; misbaha beads on a curved cord with a gap after the counted ones

Changed after the second review (2026-12-29):

- Edit icon beside the title of an unnamed dhikr on the counting screen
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

## Open items

- The app icon and launch screen are still Flutter's defaults.
- Android release builds use the debug signing key. Set up release signing before
  publishing.
- CocoaPods is not installed on the development Mac. Phase 0 does not need it,
  but a future plugin without Swift Package Manager support would.
- The `web/` folder from the original template remains, but web is not a target.
- Arabic text needs review by a fluent speaker, including the interface, the predefined dhikr,
  their transliterations and the Hijri month names.
