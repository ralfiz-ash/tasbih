import 'package:drift/drift.dart';

@DataClassName('ReminderSettingRow')
@TableIndex(
  name: 'idx_reminder_settings_type_entity',
  columns: {#reminderType, #relatedEntityId},
)
class ReminderSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get reminderType => text()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();

  /// Minutes after local midnight.
  IntColumn get reminderTime => integer()();

  /// Bit 0 is Monday and bit 6 is Sunday; 0 means the reminder is one-time.
  IntColumn get repeatDays => integer()();

  /// Refers to a different table for each reminder type, so it cannot be a
  /// foreign key. Repositories delete reminders together with their entity.
  IntColumn get relatedEntityId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<String> get customConstraints => [
    'CHECK (reminder_time BETWEEN 0 AND 1439)',
    'CHECK (repeat_days BETWEEN 0 AND 127)',
  ];
}

@DataClassName('AppPreferenceRow')
class AppPreferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}
