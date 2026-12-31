# Changelog

## Unreleased

### Added

- Delete my data in the settings: erases everything on the device after a confirmation.
- Privacy policy in the app, and the same text as a page for the stores.
- Send feedback in the settings, by email.
- Launch screen with the Tasbih icon on Android and iOS.
- Android release signing with a private upload key.

### Fixed

- The Salawat suggestion has the meaning of its new text, and replaces the old one for
  existing users. Dhikr they already added stay as they are.
- The expected finish of a khatm no longer counts today as a day without reading, which
  showed a late date to users who were on track.
- "Unnamed dhikr" and the name of the Salawat suggestion are spelled correctly.

### Removed

- The unused `cupertino_icons` package, an unused text and the web template.

## 1.0.0 (build 1), not published yet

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
- App icon for Android and iOS, and the images for the stores.
- Message when a newer version is in the store, with Google Play's in-app update on Android
  and the App Store page on iOS.
- About section in the settings with the app name, the version and the update check.
- Four introduction pages on the first start, also in the settings.
- Welcome screen that asks for the user's name once, and a greeting on the home
  screen.
- Dhikr list with search, today's count (in a progress ring when it has a daily goal), and suggestions for new
  users.
- Large counts are always shown in full in the list, on a row of their own if needed.
- New Dhikr starts counting at once without a name. Name, texts and goals can be
  added later.
- Deleting a dhikr with its history, after a confirmation.
- Automatic counting at a pace set by three taps or in seconds.
- History of any day, opened from Analytics, with a tile for each dhikr that compares it
  with the three days before.
- Default daily goal in the settings, used by Analytics while no dhikr has a goal.
- Edit icon beside the name of an unnamed dhikr.
- The date on the home screen is Hijri and flips to Gregorian (30 Dec 2025) when tapped.
- Form to edit a dhikr, with an optional daily goal and overall target.
- Counting screen with five counting styles (ring button, swipe, slide, misbaha
  beads on a curved cord, large tap area), undo, reset with confirmation and a message when a goal is
  reached.
- Analytics gauge for today, 7 days or 30 days, which redraws for each range and flips
  from the percentage to the count.
- Settings for name, appearance, language and the Hijri calendar, all saved on the
  device.
- Quran reader that works offline, with the Uthmani text of the Tanzil Project: surah and
  juz lists, surah search, going to any ayah, bookmarks and the last position.
- Page with the source, edition and licence of the Quran text.
- Khatm al-Quran journeys with a target date, daily requirement, progress and expected
  finish. Readings are recorded only when confirmed. Journeys can be paused, resumed,
  completed and edited, and the last reading can be undone.
- Reading history of all journeys.
- A mihrab in the middle of the Analytics gauge.
- Seven text sizes for the Quran, up to 231 %, in the reader and in the settings.
- Question before unsaved changes to a dhikr are lost, and undo for a removed bookmark.
- Home screen widgets for Android and iOS: a dhikr with its counts, daily goal and a count
  button (iOS 17 and later), and the last Quran position with the khatm progress.
- Reserved Firebase integration folder, without Firebase packages.
- Widget and database tests, and project documentation.

### Changed

- Counting sessions are no longer stored. Upgrading removes them and keeps all counts
  (database version 2).
- The database is at version 3, with a table for Quran bookmarks.
- The home screen lists the last counted dhikr first.
- Refined pages: Save stays in reach when editing a dhikr, khatm journeys start with
  today's reading, and empty and error states, dialogs and search look the same everywhere.
- Long names shrink instead of breaking inside a word.
- History and analytics totals are calculated by the database instead of loading all records.
- New dark theme: neutral dark greys with violet and gold accents.
- The New Dhikr button is dark aubergine (`#1A1128`).
- Settings moved from a tab to a button in the home header.
- Theme and language choices are now saved.
- Failed reads are no longer retried automatically; screens show an error with a
  retry button at once.
- App name from Thasbih to Tasbih, and package identifier to
  `com.ashiq.tasbih`.
