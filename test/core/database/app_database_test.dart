import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/database/app_database.dart';
import 'package:tasbih/core/database/database_guard.dart';
import 'package:tasbih/core/database/seed/dhikr_preset_seed.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/time/local_date.dart';

import '../../helpers/test_database.dart';
import 'generated/schema.dart';

void main() {
  final now = DateTime.utc(2026, 12, 28);

  Future<int> insertCounter(AppDatabase db) => db
      .into(db.dhikrCounters)
      .insert(
        DhikrCountersCompanion.insert(
          name: 'Test',
          createdAt: now,
          updatedAt: now,
        ),
      );

  Future<int> insertDaily(AppDatabase db, int counterId) => db
      .into(db.dhikrDailyRecords)
      .insert(
        DhikrDailyRecordsCompanion.insert(
          counterId: counterId,
          localDate: LocalDate(2026, 12, 28),
          count: 1,
          createdAt: now,
          updatedAt: now,
        ),
      );

  Matcher failsWith(String text) => throwsA(
    isA<SqliteException>().having((e) => e.message, 'message', contains(text)),
  );

  test('creates every table and index with foreign keys enabled', () async {
    final db = openTestDatabase();
    Future<Set<String>> names(String type) async {
      final rows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = '$type' "
            "AND name NOT LIKE 'sqlite_%'",
          )
          .get();
      return {for (final row in rows) row.read<String>('name')};
    }

    expect(await names('table'), {
      'dhikr_counters',
      'dhikr_daily_records',
      'dhikr_presets',
      'khatm_journeys',
      'khatm_reading_records',
      'quran_bookmarks',
      'reminder_settings',
      'app_preferences',
    });
    expect(await names('index'), {
      'idx_dhikr_daily_records_local_date',
      'idx_khatm_reading_records_journey_date',
      'idx_reminder_settings_type_entity',
    });
    final pragma = await db.customSelect('PRAGMA foreign_keys').getSingle();
    expect(pragma.read<int>('foreign_keys'), 1);
  });

  test('the provider reuses one instance and closes it', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWith((ref) {
          ref.onDispose(db.close);
          return db;
        }),
      ],
    );
    final first = container.read(appDatabaseProvider);
    expect(container.read(appDatabaseProvider), same(first));
    await first.customSelect('SELECT 1').get();

    container.dispose();
    await pumpEventQueue();
    await expectLater(first.customSelect('SELECT 1').get(), throwsStateError);
  });

  group('constraints', () {
    test('allow one daily record per counter and date', () async {
      final db = openTestDatabase();
      final first = await insertCounter(db);
      final second = await insertCounter(db);
      await insertDaily(db, first);
      await insertDaily(db, second);

      await expectLater(insertDaily(db, first), failsWith('UNIQUE'));
    });

    test('reject children without a parent', () async {
      final db = openTestDatabase();
      await expectLater(insertDaily(db, 99), failsWith('FOREIGN KEY'));
      await expectLater(
        db
            .into(db.khatmReadingRecords)
            .insert(
              KhatmReadingRecordsCompanion.insert(
                journeyId: 99,
                currentSurah: 1,
                completedAyah: 1,
                completedJuz: 0,
                completedPages: 0,
                readingDate: LocalDate(2026, 12, 28),
                createdAt: now,
              ),
            ),
        failsWith('FOREIGN KEY'),
      );
    });

    test('keep history when a counter delete is attempted', () async {
      final db = openTestDatabase();
      final id = await insertCounter(db);
      await insertDaily(db, id);

      await expectLater(
        db.delete(db.dhikrCounters).go(),
        failsWith('FOREIGN KEY'),
      );
      expect(await db.select(db.dhikrDailyRecords).get(), hasLength(1));
    });

    test('reject an enabled limit without a value', () async {
      final db = openTestDatabase();
      await expectLater(
        db
            .into(db.dhikrCounters)
            .insert(
              DhikrCountersCompanion.insert(
                name: 'Test',
                dailyLimitEnabled: const Value(true),
                createdAt: now,
                updatedAt: now,
              ),
            ),
        failsWith('CHECK'),
      );
    });
  });

  test('failures on the background isolate are translated', () async {
    // The app runs SQLite on a background isolate, which wraps its errors.
    final directory = Directory.systemTemp.createTempSync('tasbih_test');
    addTearDown(() => directory.deleteSync(recursive: true));
    final db = AppDatabase(
      NativeDatabase.createInBackground(File('${directory.path}/t.sqlite')),
    );
    addTearDown(db.close);
    final id = await insertCounter(db);
    await insertDaily(db, id);

    await expectLater(
      guardDatabase(() => insertDaily(db, id)),
      throwsA(isA<DuplicateRecordException>()),
    );
    await expectLater(
      guardDatabase(() => db.delete(db.dhikrCounters).go()),
      throwsA(isA<RecordInUseException>()),
    );
  });

  group('seed data', () {
    test('contains the predefined dhikr', () async {
      final db = openTestDatabase();
      final presets = await db.select(db.dhikrPresets).get();
      expect(presets.map((p) => p.name), [
        'SubhanAllah',
        'Alhamdulillah',
        'Allahu Akbar',
        'Astaghfirullah',
        'La ilaha illallah',
        'Sallallahu Ala Muhammad, Sallallahu Alayhi Wasallam',
      ]);
      for (final p in presets) {
        expect(p.arabicText, matches(RegExp(r'[\u0600-\u06FF]')));
        expect(p.transliteration, isNotEmpty);
        expect(p.meaning, isNotEmpty);
        expect(p.category, isNotEmpty);
      }
    });

    test('replaces the old Salawat and keeps the dhikr of the user', () async {
      final directory = Directory.systemTemp.createTempSync('tasbih_test');
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/test.sqlite');
      const oldName = 'Allahumma Salli Ala Muhammad';
      const oldMeaning = 'O Allah, send blessings upon Muhammad';

      final first = AppDatabase(NativeDatabase(file));
      // As left by earlier versions: all presets, the new one with wrong texts.
      for (final name in retiredDhikrPresets) {
        await first
            .into(first.dhikrPresets)
            .insert(
              DhikrPresetsCompanion.insert(
                name: name,
                arabicText: 'اللَّهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ',
                transliteration: 'Allāhumma ṣalli ʿalā Muḥammad',
                meaning: oldMeaning,
                category: 'salawat',
                sortOrder: 6,
              ),
            );
      }
      await (first.update(
        first.dhikrPresets,
      )..where((p) => p.name.like('Sallallahu%'))).write(
        const DhikrPresetsCompanion(
          transliteration: Value(''),
          meaning: Value(oldMeaning),
        ),
      );
      final now = DateTime.utc(2026);
      await first
          .into(first.dhikrCounters)
          .insert(
            DhikrCountersCompanion.insert(
              name: oldName,
              meaning: const Value(oldMeaning),
              totalCount: const Value(99),
              createdAt: now,
              updatedAt: now,
            ),
          );
      final counter = await first.select(first.dhikrCounters).getSingle();
      await first.close();

      final second = AppDatabase(NativeDatabase(file));
      addTearDown(second.close);
      final salawat = await (second.select(
        second.dhikrPresets,
      )..where((p) => p.category.equals('salawat'))).getSingle();
      expect(salawat.name, startsWith('Sallallahu'));
      expect(salawat.transliteration, isNotEmpty);
      expect(salawat.meaning, startsWith('May Allah send blessings'));
      expect(await second.select(second.dhikrCounters).getSingle(), counter);
    });

    test('is not duplicated or shown again after a restart', () async {
      final directory = Directory.systemTemp.createTempSync('tasbih_test');
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/test.sqlite');

      final first = AppDatabase(NativeDatabase(file));
      await (first.update(first.dhikrPresets)..where((p) => p.id.equals(1)))
          .write(const DhikrPresetsCompanion(isActive: Value(false)));
      await first.close();

      final second = AppDatabase(NativeDatabase(file));
      addTearDown(second.close);
      final presets = await second.select(second.dhikrPresets).get();
      expect(presets, hasLength(6));
      expect(presets.first.isActive, isFalse);
    });
  });

  group('migrations', () {
    test('every saved version upgrades to the current tables', () async {
      final verifier = SchemaVerifier(GeneratedHelper());
      for (final version in GeneratedHelper.versions) {
        final db = AppDatabase(await verifier.startAt(version));
        // Also fails when a table changes without a new schema version.
        await verifier.migrateAndValidate(db, GeneratedHelper.versions.last);
        expect(db.schemaVersion, GeneratedHelper.versions.last);
        await db.close();
      }
    });

    test('version 2 drops the sessions and keeps everything else', () async {
      final verifier = SchemaVerifier(GeneratedHelper());
      final schema = await verifier.schemaAt(1);
      const time = '2026-12-28T09:00:00.000Z';
      schema.rawDatabase.execute('''
        INSERT INTO dhikr_counters (id, name, total_count, daily_limit_enabled,
            daily_limit, created_at, updated_at)
          VALUES (7, 'Istighfar', 45, 1, 33, '$time', '$time');
        INSERT INTO dhikr_daily_records
            (counter_id, local_date, count, created_at, updated_at)
          VALUES (7, '2026-12-27', 5, '$time', '$time'),
                 (7, '2026-12-28', 40, '$time', '$time');
        INSERT INTO dhikr_sessions (counter_id, started_at, count, created_at)
          VALUES (7, '$time', 40, '$time');
        INSERT INTO app_preferences (key, value, updated_at)
          VALUES ('user.name', 'Ashiq', '$time');
      ''');
      final db = AppDatabase(schema.newConnection());
      addTearDown(db.close);

      final counter = await db.select(db.dhikrCounters).getSingle();
      expect(
        (counter.name, counter.totalCount, counter.dailyLimit),
        ('Istighfar', 45, 33),
      );
      final records = await db.select(db.dhikrDailyRecords).get();
      expect(records.map((r) => (r.localDate, r.count)), [
        (LocalDate(2026, 12, 27), 5),
        (LocalDate(2026, 12, 28), 40),
      ]);
      final name = await db.select(db.appPreferences).getSingle();
      expect(name.value, 'Ashiq');
      final sessions = await db
          .customSelect(
            "SELECT 1 FROM sqlite_master WHERE name LIKE '%session%'",
          )
          .get();
      expect(sessions, isEmpty);
    });

    test('version 3 adds bookmarks and keeps khatm journeys', () async {
      final verifier = SchemaVerifier(GeneratedHelper());
      final schema = await verifier.schemaAt(2);
      const time = '2026-12-28T09:00:00.000Z';
      schema.rawDatabase.execute('''
        INSERT INTO khatm_journeys (id, title, start_date, target_date,
            current_surah, completed_ayah, completed_juz, completed_pages,
            status, created_at, updated_at)
          VALUES (4, 'Ramadan', '2026-12-01', '2026-12-30', 2, 141, 1, 21,
                  'paused', '$time', '$time');
        INSERT INTO khatm_reading_records (journey_id, current_surah,
            completed_ayah, completed_juz, completed_pages, reading_date,
            created_at)
          VALUES (4, 1, 7, 0, 1, '2026-12-01', '$time'),
                 (4, 2, 141, 1, 21, '2026-12-02', '$time');
        INSERT INTO dhikr_counters (id, name, total_count, created_at,
            updated_at)
          VALUES (7, 'Istighfar', 45, '$time', '$time');
      ''');
      final db = AppDatabase(schema.newConnection());
      addTearDown(db.close);

      final journey = await db.select(db.khatmJourneys).getSingle();
      expect(
        (journey.id, journey.title, journey.status, journey.completedAyah),
        (4, 'Ramadan', 'paused', 141),
      );
      final readings = await db.select(db.khatmReadingRecords).get();
      expect(readings.map((r) => (r.readingDate, r.completedAyah)), [
        (LocalDate(2026, 12, 1), 7),
        (LocalDate(2026, 12, 2), 141),
      ]);
      expect((await db.select(db.dhikrCounters).getSingle()).totalCount, 45);
      expect(await db.select(db.quranBookmarks).get(), isEmpty);
    });

    test('an unknown version fails without changing data', () async {
      final directory = Directory.systemTemp.createTempSync('tasbih_test');
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/test.sqlite');

      final original = AppDatabase(NativeDatabase(file));
      await insertCounter(original);
      await original.customStatement('PRAGMA user_version = 99');
      await original.close();

      final outdated = AppDatabase(NativeDatabase(file));
      await expectLater(
        outdated.select(outdated.dhikrCounters).get(),
        throwsStateError,
      );
      await outdated.close();

      final restored = AppDatabase(
        NativeDatabase(
          file,
          setup: (raw) => raw.execute('PRAGMA user_version = 3'),
        ),
      );
      addTearDown(restored.close);
      expect(await restored.select(restored.dhikrCounters).get(), hasLength(1));
    });
  });
}
