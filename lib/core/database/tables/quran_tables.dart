import 'package:drift/drift.dart';

/// Ayahs are identified by surah and ayah number, not by a page, so bookmarks
/// stay correct with any edition that numbers ayahs the same way.
@DataClassName('QuranBookmarkRow')
class QuranBookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surah => integer()();
  IntColumn get ayah => integer()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {surah, ayah},
  ];

  @override
  List<String> get customConstraints => [
    'CHECK (surah BETWEEN 1 AND 114)',
    'CHECK (ayah BETWEEN 1 AND 286)',
  ];
}
