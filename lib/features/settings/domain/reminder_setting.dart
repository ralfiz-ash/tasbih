import '../../../core/reminders/reminder_type.dart';
import '../../../core/time/local_time.dart';
import 'repeat_days.dart';

class ReminderSetting {
  const ReminderSetting({
    required this.id,
    required this.type,
    required this.isEnabled,
    required this.time,
    required this.repeatDays,
    required this.createdAt,
    required this.updatedAt,
    this.relatedEntityId,
  });

  final int id;
  final ReminderType type;
  final bool isEnabled;

  /// Local wall-clock time; it stays the same when the time zone changes.
  final LocalTime time;

  final RepeatDays repeatDays;

  /// The counter or khatm journey this reminder is for, depending on [type].
  /// Null for a general reminder.
  final int? relatedEntityId;

  final DateTime createdAt;
  final DateTime updatedAt;

  ReminderSetting copyWith({
    bool? isEnabled,
    LocalTime? time,
    RepeatDays? repeatDays,
  }) {
    return ReminderSetting(
      id: id,
      type: type,
      isEnabled: isEnabled ?? this.isEnabled,
      time: time ?? this.time,
      repeatDays: repeatDays ?? this.repeatDays,
      relatedEntityId: relatedEntityId,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Object get _fields => (
    id,
    type,
    isEnabled,
    time,
    repeatDays,
    relatedEntityId,
    createdAt,
    updatedAt,
  );

  @override
  bool operator ==(Object other) =>
      other is ReminderSetting && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
