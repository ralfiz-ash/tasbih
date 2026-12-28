import '../reminders/reminder_type.dart';
import 'app_database.dart';

/// Deletes the reminders of an entity that is being deleted, since SQLite
/// cannot enforce ReminderSettings.relatedEntityId. Call it inside the
/// transaction that deletes the entity.
Future<void> deleteRemindersFor(
  AppDatabase database, {
  required ReminderType type,
  required int entityId,
}) async {
  final statement = database.delete(database.reminderSettings)
    ..where((r) => r.reminderType.equals(type.name))
    ..where((r) => r.relatedEntityId.equals(entityId));
  await statement.go();
}
