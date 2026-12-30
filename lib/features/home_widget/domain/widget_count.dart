import '../../../core/time/local_date.dart';

/// Repetitions of one dhikr made on a home screen widget on one day, which are
/// not in the database yet.
class WidgetCount {
  const WidgetCount({
    required this.id,
    required this.counterId,
    required this.date,
    required this.count,
  });

  /// Unique. The platform no longer adds to a count after handing it over, so
  /// the same id always means the same repetitions.
  final String id;

  final int counterId;

  /// The day shown on the phone when they were made.
  final LocalDate date;
  final int count;
}
