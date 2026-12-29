# Changelog

## Unreleased

### Added

- Feature-first project structure with Riverpod 3 and code generation.
- App shell with Dhikr, Quran and Analytics tabs in a floating navigation bar.
- Light, dark and system themes.
- English and Arabic localization with right-to-left layout.
- SQLite database with eight tables, foreign keys, indexes and a saved schema for
  migration tests.
- Domain entities and repositories for dhikr, khatm, reminders and preferences.
- Six predefined dhikr.
- Offline Hijri calendar with Umm al-Qura and civil methods, day adjustment, and
  English and Arabic formatting.
- Welcome screen that asks for the user's name once, and a greeting on the home
  screen.
- Dhikr list with search, today's count in a progress ring, and suggestions for new
  users.
- New Dhikr starts counting at once without a name. Name, texts and goals can be
  added later.
- Deleting a dhikr with its history, after a confirmation.
- Automatic counting at a pace set by three taps or in seconds.
- Edit icon beside the name of an unnamed dhikr.
- The date on the home screen is Gregorian and flips to Hijri when tapped.
- Form to edit a dhikr, with an optional daily goal and overall target.
- Counting screen with five counting styles (ring button, swipe, slide, misbaha
  beads on a curved cord, large tap area), undo, reset with confirmation and a message when a goal is
  reached.
- Analytics card with today's goals and the counts of today, 7 days and 30 days.
- Settings for name, appearance, language and the Hijri calendar, all saved on the
  device.
- Reserved Firebase integration folder, without Firebase packages.
- Widget and database tests, and project documentation.

### Changed

- Settings moved from a tab to a button in the home header.
- Theme and language choices are now saved.
- Failed reads are no longer retried automatically; screens show an error with a
  retry button at once.
- App name from Thasbih to Tasbih, and package identifier to
  `com.ashiq.tasbih`.
