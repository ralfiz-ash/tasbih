import '../../../core/time/local_date.dart';
import 'khatm_position.dart';

/// The position reached at the end of one reading.
class KhatmReadingRecord {
  const KhatmReadingRecord({
    required this.id,
    required this.journeyId,
    required this.position,
    required this.readingDate,
    required this.createdAt,
  });

  final int id;
  final int journeyId;
  final KhatmPosition position;
  final LocalDate readingDate;
  final DateTime createdAt;

  Object get _fields => (id, journeyId, position, readingDate, createdAt);

  @override
  bool operator ==(Object other) =>
      other is KhatmReadingRecord && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
