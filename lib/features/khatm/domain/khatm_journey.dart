import '../../../core/time/local_date.dart';
import 'khatm_position.dart';

/// Stored by name: never rename a value without a data migration.
enum KhatmStatus { active, paused, completed }

/// One reading of the whole Quran.
class KhatmJourney {
  const KhatmJourney({
    required this.id,
    required this.title,
    required this.startDate,
    required this.targetDate,
    required this.position,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final LocalDate startDate;
  final LocalDate targetDate;

  /// The position of the latest reading record.
  final KhatmPosition position;

  final KhatmStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  KhatmJourney copyWith({
    String? title,
    LocalDate? startDate,
    LocalDate? targetDate,
    KhatmStatus? status,
  }) {
    return KhatmJourney(
      id: id,
      title: title ?? this.title,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
      position: position,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Object get _fields => (
    id,
    title,
    startDate,
    targetDate,
    position,
    status,
    createdAt,
    updatedAt,
  );

  @override
  bool operator ==(Object other) =>
      other is KhatmJourney && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
