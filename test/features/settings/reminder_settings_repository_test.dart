import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/reminders/reminder_type.dart';
import 'package:tasbih/core/time/local_time.dart';
import 'package:tasbih/features/settings/data/drift_reminder_settings_repository.dart';
import 'package:tasbih/features/settings/domain/repeat_days.dart';

import '../../helpers/test_database.dart';

void main() {
  test('reminders are saved, updated, ordered and deleted', () async {
    final reminders = DriftReminderSettingsRepository(
      openTestDatabase(),
      TestClock().call,
    );
    final evening = await reminders.create(
      type: ReminderType.dhikr,
      time: LocalTime(18, 30),
      repeatDays: RepeatDays([DateTime.monday, DateTime.friday]),
      relatedEntityId: 3,
    );
    final morning = await reminders.create(
      type: ReminderType.quran,
      time: LocalTime(5, 0),
      repeatDays: RepeatDays.daily,
    );
    expect(await reminders.getById(evening.id), evening);
    expect(await reminders.watchAll().first, [morning, evening]);

    final updated = await reminders.update(
      evening.copyWith(isEnabled: false, repeatDays: RepeatDays.once),
    );
    expect(updated.isEnabled, isFalse);
    expect(updated.repeatDays, RepeatDays.once);
    expect(updated.relatedEntityId, 3);

    await reminders.delete(evening.id);
    await expectLater(
      reminders.delete(evening.id),
      throwsA(isA<RecordNotFoundException>()),
    );
    expect(await reminders.watchAll().first, [morning]);
  });

  test('repeat days use DateTime weekday numbers', () {
    final days = RepeatDays([DateTime.monday, DateTime.sunday]);
    expect(days.mask, 65);
    expect(
      [
        for (var d = 1; d <= 7; d++)
          if (days.contains(d)) d,
      ],
      [DateTime.monday, DateTime.sunday],
    );
    expect(() => RepeatDays([0]), throwsArgumentError);
  });
}
