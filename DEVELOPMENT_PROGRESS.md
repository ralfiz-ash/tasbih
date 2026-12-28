# Development progress

Each phase starts only after the previous one is approved.

| Phase | Scope | Status |
| --- | --- | --- |
| 0 | Project foundation | Done |
| 1 | Database, core infrastructure and Hijri calendar | Built, awaiting approval |
| 2 | Dhikr counting (proposed) | Not started |

Later phases are agreed one at a time. Modules still to build: Dhikr screens,
Quran, Khatm, Analytics, Announcements, Settings, reminders and home screen
widgets.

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

## Open items

- Language and theme choices are not saved and have no controls yet; both belong
  to the Settings phase.
- The app icon and launch screen are still Flutter's defaults.
- Android release builds use the debug signing key. Set up release signing before
  publishing.
- CocoaPods is not installed on the development Mac. Phase 0 does not need it,
  but a future plugin without Swift Package Manager support would.
- The `web/` folder from the original template remains, but web is not a target.
- Arabic text needs review by a fluent speaker, including the predefined dhikr,
  their transliterations and the Hijri month names.
- Calendar preferences are saved but have no controls yet; they belong to the
  Settings phase.
