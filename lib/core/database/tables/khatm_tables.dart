import 'package:drift/drift.dart';

import '../converters.dart';

const _positionChecks = [
  'CHECK (current_surah BETWEEN 1 AND 114)',
  'CHECK (completed_ayah BETWEEN 0 AND 286)',
  'CHECK (completed_juz BETWEEN 0 AND 30)',
  // No upper bound: the page count depends on the mushaf edition.
  'CHECK (completed_pages >= 0)',
];

@DataClassName('KhatmJourneyRow')
class KhatmJourneys extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  TextColumn get startDate => text().map(const LocalDateConverter())();
  TextColumn get targetDate => text().map(const LocalDateConverter())();
  IntColumn get currentSurah => integer().withDefault(const Constant(1))();
  IntColumn get completedJuz => integer().withDefault(const Constant(0))();
  IntColumn get completedPages => integer().withDefault(const Constant(0))();
  IntColumn get completedAyah => integer().withDefault(const Constant(0))();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<String> get customConstraints => [
    ..._positionChecks,
    'CHECK (target_date >= start_date)',
  ];
}

/// Holds the position reached after each reading.
@DataClassName('KhatmReadingRecordRow')
@TableIndex(
  name: 'idx_khatm_reading_records_journey_date',
  columns: {#journeyId, #readingDate},
)
class KhatmReadingRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get journeyId =>
      integer().references(KhatmJourneys, #id, onDelete: KeyAction.restrict)();
  IntColumn get currentSurah => integer()();
  IntColumn get completedAyah => integer()();
  IntColumn get completedJuz => integer()();
  IntColumn get completedPages => integer()();
  TextColumn get readingDate => text().map(const LocalDateConverter())();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<String> get customConstraints => _positionChecks;
}
