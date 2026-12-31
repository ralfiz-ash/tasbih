# Database schema

Local storage is SQLite through Drift. The database is defined in
`lib/core/database/app_database.dart` and its tables in
`lib/core/database/tables/`.

**Current version:** 3. The file is `tasbih.sqlite` in the app's documents
directory, opened on a background isolate.

## Conventions

| Concept | Stored as | Reason |
| --- | --- | --- |
| Moment (`createdAt`, `updatedAt`) | UTC ISO-8601 text, milliseconds | Unambiguous |
| Calendar day (`localDate`, `readingDate`) | `YYYY-MM-DD` text | UTC conversion can never move it to another day; sorts chronologically |
| Time of day (`reminderTime`) | Minutes after midnight | Stays the same when travelling |
| Boolean | 0 or 1 | SQLite has no boolean type |
| Enum (`status`, `category`, `reminderType`) | Name as text | Readable; order can change. Renaming a value needs a data migration |

In Dart these are `DateTime`, `LocalDate`, `LocalTime`, `bool` and enums. SQL
column names are the snake_case form of the names below. Every `id` is an
auto-incrementing integer primary key.

## Tables

### DhikrCounters

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| name | text | Up to 200 characters (checked in Dart); empty while unnamed |
| arabicText, transliteration, meaning | text, nullable | |
| totalCount | integer | Count since the last reset; 0 or more |
| dailyLimitEnabled, targetLimitEnabled | boolean | Default false |
| dailyLimit, targetLimit | integer, nullable | Above 0; required while enabled, kept while disabled. Both are goals and never block counting |
| isArchived | boolean | Default false. No longer used; kept to avoid a migration |
| createdAt, updatedAt | moment | |

### DhikrDailyRecords

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| counterId | integer | → DhikrCounters |
| localDate | calendar day | Unique together with counterId |
| count | integer | 0 or more |
| createdAt, updatedAt | moment | |

There is no Hijri column; see [Hijri dates](#hijri-dates).

### DhikrPresets

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| name | text | Unique; identifies the preset when seeding |
| arabicText, transliteration, meaning | text | |
| category | enum | glorification, praise, forgiveness, tawhid, salawat |
| sortOrder | integer | |
| isActive | boolean | Default true |

### KhatmJourneys

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| title | text | 1 to 200 characters (checked in Dart) |
| startDate, targetDate | calendar day | The target is not before the start |
| currentSurah | integer | 1 to 114 |
| completedAyah | integer | Last ayah completed within currentSurah, 0 to 286 |
| completedJuz | integer | 0 to 30 |
| completedPages | integer | 0 or more; whole pages of the app's edition (604). No maximum, because it depends on the mushaf |
| status | enum | active, paused, completed |
| createdAt, updatedAt | moment | |

### KhatmReadingRecords

The four position fields hold the position **reached** after the reading, not the
amount read. The amount is the difference from the previous record.

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| journeyId | integer | → KhatmJourneys |
| currentSurah, completedAyah, completedJuz, completedPages | integer | Same rules as KhatmJourneys |
| readingDate | calendar day | |
| createdAt | moment | |

The app shows progress from `currentSurah` and `completedAyah`; juz and pages are stored
as a summary. The first ayah of a reading follows from the previous record.

### QuranBookmarks

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| surah | integer | 1 to 114 |
| ayah | integer | 1 to 286; unique together with surah |
| createdAt | moment | |

The Quran text is not in the database; see "Quran content" in
[ARCHITECTURE.md](ARCHITECTURE.md).

### ReminderSettings

| Field | Type | Notes |
| --- | --- | --- |
| id | integer | Primary key |
| reminderType | enum | dhikr, quran, khatm |
| isEnabled | boolean | Default true |
| reminderTime | time of day | 0 to 1439 |
| repeatDays | integer | 7 bits, Monday = 1 to Sunday = 64; 0 means one-time |
| relatedEntityId | integer, nullable | Counter or journey, depending on reminderType |
| createdAt, updatedAt | moment | |

### AppPreferences

| Field | Type | Notes |
| --- | --- | --- |
| key | text | Primary key |
| value | text | |
| updatedAt | moment | |

Keys in use: `calendar.type`, `calendar.adjustment_days`,
`calendar.arabic_month_names`, `user.name`, `app.introduction_seen`, `app.update_offered`, `app.appearance`, `app.language`,
`dhikr.counting_style`, `dhikr.default_daily_goal`, `quran.last_read` (surah and ayah), `quran.text_size` and
`home_widget.applied_counts` (ids of the widget counts recorded last).

## Relationships and deletion

| Child | Parent | On delete |
| --- | --- | --- |
| DhikrDailyRecords.counterId | DhikrCounters.id | Restrict |
| KhatmReadingRecords.journeyId | KhatmJourneys.id | Restrict |

- Nothing cascades. SQLite refuses to delete a counter or journey that has
  history, and refuses children without a parent.
- Deleting a counter first deletes its daily records, in the same transaction. Resetting never changes them.
- `relatedEntityId` cannot be a foreign key, because it refers to different
  tables. The repositories delete an entity's reminders in the same transaction.
- Foreign keys are enabled each time the database is opened.

## Indexes

| Index | Used for |
| --- | --- |
| Unique (counterId, localDate) on DhikrDailyRecords | One record per day; a counter's history |
| (localDate) on DhikrDailyRecords | Totals of a range, first and last counted day |
| (journeyId, readingDate) on KhatmReadingRecords | A journey's readings by date |
| Unique (surah, ayah) on QuranBookmarks | One bookmark per ayah |
| (reminderType, relatedEntityId) on ReminderSettings | An entity's reminders |

## Hijri dates

Gregorian dates are the only stored dates. Hijri dates are calculated when they
are displayed, using `HijriCalendarService`.

When the user changes the calendar method or adjustment, all Hijri dates in
history change with it, immediately and without a data migration. Counts and
Gregorian dates are not affected. The result is always consistent, but the app
cannot show which Hijri date was displayed on the day itself. If that is ever
needed, for example to keep a Ramadan total fixed, add a snapshot column then.

## Seed data

`lib/core/database/seed/dhikr_preset_seed.dart` holds six presets. On every start,
missing ones are added, the texts of existing ones are updated, and the names in
`retiredDhikrPresets` are removed. App updates therefore change presets without a
migration. `is_active` is kept. A user's dhikr is a copy of its preset and never changes.
To rename a preset, change its name and add the old one to `retiredDhikrPresets`.

## Migrations

| Version | Change |
| --- | --- |
| 1 | First schema |
| 2 | Removed DhikrSessions with its index. Its counts are also in DhikrDailyRecords, so no count is lost |
| 3 | Added QuranBookmarks. No existing table changes |

- `onCreate` creates the current version. `onUpgrade` runs one step per version,
  using the generated `app_database.steps.dart`.
- An older app opening a newer database fails and leaves the data untouched. Never
  drop and recreate tables.
- `drift_schemas/app_database/` holds the saved schema of each version. Tests upgrade
  from each of them, and fail when the tables no longer match the latest one.

For every change:

1. Change the tables. New columns must be nullable or have a default.
2. Increase `schemaVersion`.
3. Run:

   ```bash
   dart run build_runner build
   ```

   ```bash
   dart run drift_dev make-migrations
   ```

   This saves the new schema and generates step-by-step migration code and tests.
4. Add the new step to `stepByStep` in `app_database.dart`, so users can upgrade from
   any earlier version.
5. Use `Migrator.alterTable` to change or remove columns; it copies existing rows.
   Turn foreign keys off during such a change, then run
   `PRAGMA foreign_key_check`.
6. Prove in `test/core/database/app_database_test.dart` that existing rows survive, and
   delete the tests generated in `test/drift/`.
7. Refresh the schemas used by the tests:

   ```bash
   dart run drift_dev schema generate drift_schemas/app_database/ test/core/database/generated/
   ```
