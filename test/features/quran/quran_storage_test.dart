import 'package:flutter_test/flutter_test.dart';
import 'package:tasbih/core/error/storage_exception.dart';
import 'package:tasbih/features/quran/domain/ayah_ref.dart';
import 'package:tasbih/features/quran/quran_providers.dart';

import '../../helpers/pump_app.dart';
import '../../helpers/test_database.dart';

void main() {
  test('bookmarks are added once, listed newest first and removed', () async {
    final bookmarks = createContainer().read(quranBookmarkRepositoryProvider);
    const first = AyahRef(2, 255);
    const second = AyahRef(18, 10);

    await bookmarks.setBookmarked(first, bookmarked: true);
    await bookmarks.setBookmarked(second, bookmarked: true);
    await bookmarks.setBookmarked(first, bookmarked: true);
    expect(await bookmarks.watchAll().first, [second, first]);

    await bookmarks.setBookmarked(second, bookmarked: false);
    await bookmarks.setBookmarked(second, bookmarked: false);
    expect(await bookmarks.watchAll().first, [first]);

    await expectLater(
      bookmarks.setBookmarked(const AyahRef(115, 1), bookmarked: true),
      throwsA(isA<InvalidRecordException>()),
    );
  });

  test('the reading position and bookmarks survive a restart', () async {
    final database = openTestDatabase();
    final before = createContainer(database: database);
    final position = before.read(readingPositionRepositoryProvider);
    expect(await position.watch().first, isNull);
    await position.save(const AyahRef(2, 5));
    await position.save(const AyahRef(3, 7));
    await before
        .read(quranBookmarkRepositoryProvider)
        .setBookmarked(const AyahRef(2, 255), bookmarked: true);

    final after = createContainer(database: database);
    expect(
      await after.read(readingPositionRepositoryProvider).watch().first,
      const AyahRef(3, 7),
    );
    expect(await after.read(quranBookmarkRepositoryProvider).watchAll().first, [
      const AyahRef(2, 255),
    ]);
  });
}
