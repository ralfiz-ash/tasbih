import '../../../core/reminders/reminder_type.dart';
import '../../../core/time/local_time.dart';
import 'reminder_setting.dart';
import 'repeat_days.dart';

/// Stores reminders. Scheduling notifications is a separate concern.
///
/// Failures are reported as StorageException.
abstract interface class ReminderSettingsRepository {
  /// Ordered by time of day.
  Stream<List<ReminderSetting>> watchAll();

  Future<ReminderSetting?> getById(int id);

  Future<ReminderSetting> create({
    required ReminderType type,
    required LocalTime time,
    required RepeatDays repeatDays,
    int? relatedEntityId,
    bool isEnabled = true,
  });

  /// Saves the time, repeat days and enabled state of [reminder].
  Future<ReminderSetting> update(ReminderSetting reminder);

  Future<void> delete(int id);
}
