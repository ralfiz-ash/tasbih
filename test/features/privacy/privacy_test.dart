import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/app/router/app_router.dart';
import 'package:tasbih/core/database/app_database.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/core/router/app_routes.dart';
import 'package:tasbih/features/dhikr/dhikr_providers.dart';
import 'package:tasbih/features/introduction/presentation/introduction_screen.dart';
import 'package:tasbih/features/khatm/domain/khatm_position.dart';
import 'package:tasbih/features/khatm/khatm_providers.dart';
import 'package:tasbih/features/privacy/domain/user_data_repository.dart';
import 'package:tasbih/features/privacy/feedback.dart';
import 'package:tasbih/features/privacy/presentation/privacy_policy_screen.dart';
import 'package:tasbih/features/privacy/privacy_providers.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/quran_providers.dart';
import 'package:tasbih/features/settings/presentation/settings_screen.dart';
import 'package:tasbih/l10n/generated/app_localizations.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

class _FailingRepository implements UserDataRepository {
  @override
  Future<void> deleteAll() async =>
      throw const StorageFailureException('test', null);
}

/// Opens the settings and scrolls to the entry named [text].
Future<void> _openSettings(
  WidgetTester tester,
  ProviderContainer container,
  String text,
) async {
  unawaited(container.read(appRouterProvider).push(AppRoutes.settings));
  await tester.pumpAndSettle();
  await tester.scrollUntilVisible(
    find.text(text),
    200,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.ensureVisible(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  test('deleting all data empties every table except the presets', () async {
    final db = openTestDatabase();
    final container = createContainer(database: db);
    final id = await addCounter(container, total: 33);
    final journey = await container
        .read(khatmJourneyRepositoryProvider)
        .create(
          title: 'Ramadan',
          startDate: testToday,
          targetDate: testToday.addDays(29),
        );
    await container
        .read(khatmReadingRecordRepositoryProvider)
        .add(
          journeyId: journey.id,
          position: const KhatmPosition(
            currentSurah: 2,
            completedAyah: 10,
            completedJuz: 0,
            completedPages: 3,
          ),
          readingDate: testToday,
        );
    await container
        .read(quranBookmarkRepositoryProvider)
        .setBookmarked(const AyahRef(2, 255), bookmarked: true);
    await container
        .read(readingPositionRepositoryProvider)
        .save(const AyahRef(2, 255));
    final now = DateTime.utc(2026);
    await db
        .into(db.reminderSettings)
        .insert(
          ReminderSettingsCompanion.insert(
            reminderType: 'test',
            reminderTime: 60,
            repeatDays: 1,
            relatedEntityId: Value(id),
            createdAt: now,
            updatedAt: now,
          ),
        );

    Future<Map<String, int>> rows() async => {
      for (final table in db.allTables)
        table.actualTableName: (await db.select(table).get()).length,
    };
    final before = await rows();
    // A new table must be filled above, so that this test covers it.
    expect(before.values, everyElement(greaterThan(0)));

    await container.read(userDataRepositoryProvider).deleteAll();

    final presets = db.dhikrPresets.actualTableName;
    expect(await rows(), {
      for (final name in before.keys) name: name == presets ? before[name] : 0,
    });
    // A widget that still points to the deleted dhikr must not find another.
    expect(await addCounter(container), greaterThan(id));
  });

  testWidgets('data is deleted only after a confirmation', (tester) async {
    late int id;
    final container = await pumpApp(
      tester,
      prepare: (container) async => id = await addCounter(container, total: 33),
    );
    await _openSettings(tester, container, 'Delete my data');

    await tester.tap(find.text('Delete my data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await finishDatabaseWork(tester);
    final counters = container.read(dhikrCounterRepositoryProvider);
    expect(await tester.runAsync(() => counters.getById(id)), isNotNull);

    await tester.tap(find.text('Delete my data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete everything'));
    await finishDatabaseWork(tester);
    expect(await tester.runAsync(() => counters.getById(id)), isNull);
    expect(find.byType(IntroductionScreen), findsOneWidget);
    expect(find.byType(SettingsScreen), findsNothing);
    expect(find.text('All your data was deleted'), findsOneWidget);
  });

  testWidgets('a failed deletion is reported', (tester) async {
    final container = await pumpApp(
      tester,
      overrides: [
        userDataRepositoryProvider.overrideWithValue(_FailingRepository()),
      ],
    );
    await _openSettings(tester, container, 'Delete my data');
    await tester.tap(find.text('Delete my data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete everything'));
    await tester.pumpAndSettle();
    expect(
      find.text('Could not delete your data. Please try again.'),
      findsOneWidget,
    );
    expect(find.byType(SettingsScreen), findsOneWidget);
  });

  testWidgets('feedback opens an email, or shows the address', (tester) async {
    final opened = <Uri>[];
    var hasEmailApp = true;
    final container = await pumpApp(
      tester,
      overrides: [
        openLinkProvider.overrideWithValue((link) async {
          opened.add(link);
          return hasEmailApp;
        }),
      ],
    );
    await _openSettings(tester, container, 'Send feedback');
    await tester.tap(find.text('Send feedback'));
    await tester.pumpAndSettle();
    expect(
      '${opened.single}',
      'mailto:ashiqpp78@gmail.com?subject=Tasbih%201.0.0%20feedback',
    );
    expect(find.textContaining('No email app'), findsNothing);

    hasEmailApp = false;
    await tester.tap(find.text('Send feedback'));
    await tester.pumpAndSettle();
    expect(
      find.text('No email app found. Write to $feedbackEmail'),
      findsOneWidget,
    );
  });

  testWidgets('the privacy policy opens from the settings', (tester) async {
    final container = await pumpApp(tester);
    await _openSettings(tester, container, 'Privacy policy');
    await tester.tap(find.text('Privacy policy'));
    await tester.pumpAndSettle();
    expect(find.byType(PrivacyPolicyScreen), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text(feedbackEmail),
      300,
      scrollable: find.byType(Scrollable).last,
    );
  });

  test('the page for the stores has the same text as the app', () {
    final page = File('docs/privacy-policy.html')
        .readAsStringSync()
        .replaceAll('&gt;', '>')
        .replaceAll('&amp;', '&');
    expect(page, contains(feedbackEmail));
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      expect(page, contains(l10n.privacyIntro));
      expect(page, contains(l10n.privacyDate));
      for (final (:title, :text) in privacyPolicy(l10n)) {
        expect(page, contains('<h2>$title</h2>\n<p>$text</p>'));
      }
    }
  });
}
