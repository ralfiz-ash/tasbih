import '../../../core/time/local_date.dart';

/// How often one counter was counted on one local calendar day.
///
/// The Hijri date is derived from [localDate] with HijriCalendarService.
class DhikrDailyRecord {
  const DhikrDailyRecord({
    required this.id,
    required this.counterId,
    required this.localDate,
    required this.count,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int counterId;
  final LocalDate localDate;
  final int count;
  final DateTime createdAt;
  final DateTime updatedAt;

  Object get _fields => (id, counterId, localDate, count, createdAt, updatedAt);

  @override
  bool operator ==(Object other) =>
      other is DhikrDailyRecord && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
