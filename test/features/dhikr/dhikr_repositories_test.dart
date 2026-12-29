import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/database/app_database.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/reminders/reminder_type.dart';
import 'package:tasbih/core/time/local_date.dart';
import 'package:tasbih/core/time/local_time.dart';
import 'package:tasbih/features/dhikr/data/drift_dhikr_counter_repository.dart';
import 'package:tasbih/features/dhikr/data/drift_dhikr_daily_record_repository.dart';
import 'package:tasbih/features/dhikr/data/drift_dhikr_preset_repository.dart';
import 'package:tasbih/features/dhikr/data/drift_dhikr_session_repository.dart';
import 'package:tasbih/features/dhikr/domain/dhikr_preset.dart';
import 'package:tasbih/features/settings/data/drift_reminder_settings_repository.dart';
import 'package:tasbih/features/settings/domain/repeat_days.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late TestClock clock;
  late DriftDhikrCounterRepository counters;
  late DriftDhikrDailyRecordRepository daily;
  late DriftDhikrSessionRepository sessions;

  final today = LocalDate(2026, 12, 28);
  final yesterday = today.addDays(-1);

  setUp(() {
    db = openTestDatabase();
    clock = TestClock();
    counters = DriftDhikrCounterRepository(db, clock.call);
    daily = DriftDhikrDailyRecordRepository(db);
    sessions = DriftDhikrSessionRepository(db, clock.call);
  });

  group('counters', () {
    test('are created and retrieved', () async {
      final created = await counters.create(
        name: '  SubhanAllah ',
        arabicText: 'سبحان الله',
        dailyLimitEnabled: true,
        dailyLimit: 33,
      );
      expect(created.name, 'SubhanAllah');
      expect(created.totalCount, 0);
      expect(created.createdAt, clock.now);
      expect(await counters.getById(created.id), created);
      expect(await counters.getById(99), isNull);
    });

    test('are updated without touching the total', () async {
      final created = await counters.create(name: 'Old', meaning: 'Meaning');
      await counters.recordCount(counterId: created.id, date: today, amount: 5);
      clock.advance(const Duration(minutes: 1));

      // `created` still holds a total of 0, like a form opened earlier.
      final updated = await counters.update(
        created.copyWith(name: 'New', meaning: () => null),
      );
      expect(updated.name, 'New');
      expect(updated.meaning, isNull);
      expect(updated.totalCount, 5);
      expect(updated.updatedAt, clock.now);
      expect(updated.createdAt, created.createdAt);
    });

    test('reject invalid values', () async {
      await expectLater(
        counters.create(name: 'x' * 201),
        throwsA(isA<InvalidRecordException>()),
      );
      await expectLater(
        counters.create(name: 'Test', targetLimit: 0),
        throwsA(isA<InvalidRecordException>()),
      );
      await expectLater(
        counters.resetTotal(99),
        throwsA(isA<RecordNotFoundException>()),
      );
    });

    test('can be created without a name', () async {
      final counter = await counters.create(name: '  ');
      expect(counter.isUnnamed, isTrue);
      expect(counter.isUntouched, isTrue);

      clock.advance(const Duration(seconds: 1));
      await counters.recordCount(counterId: counter.id, date: today);
      final reset = await counters.resetTotal(counter.id);
      expect(reset.isUntouched, isFalse);
    });

    test('are deleted with their history and reminders only', () async {
      final reminders = DriftReminderSettingsRepository(db, clock.call);
      final deleted = await counters.create(name: 'Deleted');
      final kept = await counters.create(name: 'Kept');
      for (final counter in [deleted, kept]) {
        final session = await sessions.start(counter.id);
        await counters.recordCount(
          counterId: counter.id,
          date: today,
          sessionId: session.id,
        );
      }
      for (final (type, id) in [
        (ReminderType.dhikr, deleted.id),
        (ReminderType.dhikr, kept.id),
        // Same number, but it refers to a khatm journey.
        (ReminderType.khatm, deleted.id),
      ]) {
        await reminders.create(
          type: type,
          time: LocalTime(6, 0),
          repeatDays: RepeatDays.daily,
          relatedEntityId: id,
        );
      }

      await counters.delete(deleted.id);

      expect((await counters.watchAll().first).single.id, kept.id);
      expect(
        (await daily.watchRange(today, today).first).single.counterId,
        kept.id,
      );
      expect(await sessions.watchForCounter(deleted.id).first, isEmpty);
      expect(await sessions.watchForCounter(kept.id).first, hasLength(1));
      expect((await reminders.watchAll().first).map((r) => r.type), [
        ReminderType.dhikr,
        ReminderType.khatm,
      ]);
      await expectLater(
        counters.delete(deleted.id),
        throwsA(isA<RecordNotFoundException>()),
      );
    });
  });

  group('counting', () {
    test('updates the total, daily record and session together', () async {
      final counter = await counters.create(name: 'Test');
      final session = await sessions.start(counter.id);
      for (var i = 0; i < 3; i++) {
        await counters.recordCount(
          counterId: counter.id,
          date: today,
          sessionId: session.id,
        );
      }
      await counters.recordCount(counterId: counter.id, date: yesterday);

      expect((await counters.getById(counter.id))?.totalCount, 4);
      final records = await daily.watchRange(yesterday, today).first;
      expect(records.map((r) => (r.localDate, r.count)), [
        (yesterday, 1),
        (today, 3),
      ]);
      expect((await sessions.getOpen(counter.id))?.count, 3);
    });

    test('keeps every count made at the same time', () async {
      final counter = await counters.create(name: 'Test');
      await Future.wait([
        for (var i = 0; i < 50; i++)
          counters.recordCount(counterId: counter.id, date: today),
      ]);
      expect((await counters.getById(counter.id))?.totalCount, 50);
      expect((await daily.getForDate(counter.id, today))?.count, 50);
    });

    test('can be undone but not below zero', () async {
      final counter = await counters.create(name: 'Test');
      await counters.recordCount(counterId: counter.id, date: yesterday);
      await counters.recordCount(counterId: counter.id, date: today);
      await counters.recordCount(
        counterId: counter.id,
        date: today,
        amount: -1,
      );

      // The total is 1, but it was counted yesterday.
      await expectLater(
        counters.recordCount(counterId: counter.id, date: today, amount: -1),
        throwsA(isA<InvalidRecordException>()),
      );
      expect((await counters.getById(counter.id))?.totalCount, 1);
      expect((await daily.getForDate(counter.id, today))?.count, 0);
    });

    test('changes nothing when the session is unknown', () async {
      final counter = await counters.create(name: 'Test');
      await expectLater(
        counters.recordCount(counterId: counter.id, date: today, sessionId: 99),
        throwsA(isA<RecordNotFoundException>()),
      );
      expect((await counters.getById(counter.id))?.totalCount, 0);
      expect(await daily.getForDate(counter.id, today), isNull);
    });

    test('continues after the daily and target limits are reached', () async {
      final counter = await counters.create(
        name: 'Test',
        dailyLimitEnabled: true,
        dailyLimit: 100,
        targetLimitEnabled: true,
        targetLimit: 100,
      );
      await counters.recordCount(
        counterId: counter.id,
        date: today,
        amount: 100,
      );
      await counters.recordCount(counterId: counter.id, date: today);

      expect((await daily.getForDate(counter.id, today))?.count, 101);
      expect((await counters.getById(counter.id))?.totalCount, 101);
    });

    test('keeps history when the total is reset', () async {
      final counter = await counters.create(name: 'Test');
      final session = await sessions.start(counter.id);
      await counters.recordCount(
        counterId: counter.id,
        date: today,
        amount: 33,
        sessionId: session.id,
      );
      expect((await counters.resetTotal(counter.id)).totalCount, 0);

      expect((await daily.getForDate(counter.id, today))?.count, 33);
      expect((await sessions.getOpen(counter.id))?.count, 33);
    });

    test('notifies listeners', () async {
      final counter = await counters.create(name: 'Test');
      final totals = counters.watchById(counter.id).map((c) => c?.totalCount);
      final expectation = expectLater(totals, emitsInOrder([0, 1]));
      await pumpEventQueue();
      await counters.recordCount(counterId: counter.id, date: today);
      await expectation;
    });
  });

  test('sessions start, end once and are listed newest first', () async {
    final counter = await counters.create(name: 'Test');
    final first = await sessions.start(counter.id);
    expect(first.endedAt, isNull);

    clock.advance(const Duration(minutes: 5));
    final ended = await sessions.end(first.id);
    expect(ended.endedAt, clock.now);
    clock.advance(const Duration(minutes: 5));
    expect(await sessions.end(first.id), ended);
    expect(await sessions.getOpen(counter.id), isNull);

    final second = await sessions.start(counter.id);
    expect(
      (await sessions.watchForCounter(counter.id).first).map((s) => s.id),
      [second.id, first.id],
    );
    await expectLater(
      sessions.start(99),
      throwsA(isA<RecordNotFoundException>()),
    );
  });

  test('presets map every seeded category and can be hidden', () async {
    final presets = DriftDhikrPresetRepository(db);
    final all = await presets.watchActive().first;
    expect(all.map((p) => p.category).toSet(), DhikrCategory.values.toSet());

    await presets.setActive(all.first.id, active: false);
    expect(await presets.watchActive().first, all.skip(1));
    expect((await presets.getById(all.first.id))?.isActive, isFalse);
  });
}
