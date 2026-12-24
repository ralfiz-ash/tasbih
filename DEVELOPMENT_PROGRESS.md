# Development progress

Each phase starts only after the previous one is approved.

| Phase | Scope | Status |
| --- | --- | --- |
| 0 | Project foundation | Built, awaiting approval |
| 1 | Dhikr data model and database (proposed) | Not started |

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

## Open items

- Language and theme choices are not saved and have no controls yet; both belong
  to the Settings phase.
- The app icon and launch screen are still Flutter's defaults.
- Android release builds use the debug signing key. Set up release signing before
  publishing.
- CocoaPods is not installed on the development Mac. Phase 0 does not need it,
  but a future plugin without Swift Package Manager support would.
- The `web/` folder from the original template remains, but web is not a target.
- Arabic text needs review by a fluent speaker.
