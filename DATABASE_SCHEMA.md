# Database schema

Local storage is SQLite through Drift, in
`lib/core/database/app_database.dart`.

**Current state:** schema version 1, no tables. Nothing in the app opens the
database yet, so no database file exists on devices.

## Settings already fixed

- Foreign keys are enabled on every connection.
- Dates are stored as ISO-8601 text (`store_date_time_values_as_text` in
  `build.yaml`). Changing this after release needs a data migration.

## Requirements for the first tables

The design is proposed and approved in Phase 1. It must meet these needs:

- Several independent dhikr counters, predefined and custom, each with its own
  settings, daily limit and overall target.
- Resetting a counter never deletes its history.
- Undo.
- Daily totals grouped by the user's local calendar day, which must stay correct
  when the time zone changes.
- Each count and its related totals saved in one transaction.

## Migrations

1. Until the first release, tables can be changed within version 1.
2. After release, every schema change increases `schemaVersion` and adds a
   tested migration.
3. `dart run drift_dev make-migrations` saves schema snapshots and creates
   migration tests. The database is already registered in `build.yaml`.
