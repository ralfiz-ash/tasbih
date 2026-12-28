import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_guard.dart';
import '../../../core/error/storage_exception.dart';
import '../../../core/reminders/reminder_type.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_time.dart';
import '../domain/reminder_setting.dart';
import '../domain/reminder_settings_repository.dart';
import '../domain/repeat_days.dart';

class DriftReminderSettingsRepository implements ReminderSettingsRepository {
  const DriftReminderSettingsRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  @override
  Stream<List<ReminderSetting>> watchAll() {
    final query = _db.select(_db.reminderSettings)
      ..orderBy([
        (r) => OrderingTerm.asc(r.reminderTime),
        (r) => OrderingTerm.asc(r.id),
      ]);
    return query.watch().map((rows) => rows.map(_toEntity).toList()).guarded();
  }

  @override
  Future<ReminderSetting?> getById(int id) => guardDatabase(() async {
    final query = _db.select(_db.reminderSettings)
      ..where((r) => r.id.equals(id));
    final row = await query.getSingleOrNull();
    return row == null ? null : _toEntity(row);
  });

  @override
  Future<ReminderSetting> create({
    required ReminderType type,
    required LocalTime time,
    required RepeatDays repeatDays,
    int? relatedEntityId,
    bool isEnabled = true,
  }) => guardDatabase(() async {
    final now = databaseTimestamp(_clock);
    final row = await _db
        .into(_db.reminderSettings)
        .insertReturning(
          ReminderSettingsCompanion.insert(
            reminderType: type.name,
            isEnabled: Value(isEnabled),
            reminderTime: time.minutesAfterMidnight,
            repeatDays: repeatDays.mask,
            relatedEntityId: Value(relatedEntityId),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return _toEntity(row);
  });

  @override
  Future<ReminderSetting> update(ReminderSetting reminder) =>
      guardDatabase(() async {
        final statement = _db.update(_db.reminderSettings)
          ..where((r) => r.id.equals(reminder.id));
        final rows = await statement.writeReturning(
          ReminderSettingsCompanion(
            isEnabled: Value(reminder.isEnabled),
            reminderTime: Value(reminder.time.minutesAfterMidnight),
            repeatDays: Value(reminder.repeatDays.mask),
            updatedAt: Value(databaseTimestamp(_clock)),
          ),
        );
        if (rows.isEmpty) throw _notFound(reminder.id);
        return _toEntity(rows.single);
      });

  @override
  Future<void> delete(int id) => guardDatabase(() async {
    final statement = _db.delete(_db.reminderSettings)
      ..where((r) => r.id.equals(id));
    if (await statement.go() == 0) throw _notFound(id);
  });

  ReminderSetting _toEntity(ReminderSettingRow row) => ReminderSetting(
    id: row.id,
    type: ReminderType.values.byName(row.reminderType),
    isEnabled: row.isEnabled,
    time: LocalTime.fromMinutes(row.reminderTime),
    repeatDays: RepeatDays.fromMask(row.repeatDays),
    relatedEntityId: row.relatedEntityId,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static RecordNotFoundException _notFound(int id) =>
      RecordNotFoundException('Reminder $id does not exist');
}
