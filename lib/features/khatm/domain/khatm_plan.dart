import 'dart:math';

import '../../../core/time/local_date.dart';
import '../../quran/domain/quran_content.dart';

/// Number of days from [start] to [target], counting both.
int daysInclusive(LocalDate start, LocalDate target) =>
    target.epochDay - start.epochDay + 1;

/// Whole pages to read on each of [days] days to finish [pages] pages.
int pagesPerDay(double pages, int days) =>
    // Without the small deduction, rounding errors could add a page.
    max(0, (pages / max(1, days) - 1e-6).ceil());

/// Whether a journey keeps up with an even distribution over its days.
enum KhatmPace { notStarted, ahead, onTrack, behind, overdue }

/// What is read and what remains of a journey on one day.
///
/// Progress is measured in pages of the edition's mushaf, because ayahs differ too
/// much in length to be a fair daily portion. It is calculated from the exact ayah,
/// so a partly read page counts by its share. See "Khatm progress" in
/// ARCHITECTURE.md.
class KhatmPlan {
  const KhatmPlan._({
    required this.ayahsRead,
    required this.totalAyahs,
    required this.pagesRead,
    required this.totalPages,
    required this.pagesReadToday,
    required this.daysLeft,
    required this.dailyPages,
    required this.goalAyahs,
    required this.pace,
    required this.expectedFinish,
  });

  /// [ayahsBeforeToday] is the progress at the start of today, so the daily portion
  /// does not change while it is being read.
  factory KhatmPlan.on(
    LocalDate today, {
    required LocalDate startDate,
    required LocalDate targetDate,
    required int ayahsBeforeToday,
    required int ayahsRead,
    required QuranContent content,
  }) {
    final total = content.pageCount.toDouble();
    final before = content.pagesCompletedBy(ayahsBeforeToday);
    final read = content.pagesCompletedBy(ayahsRead);
    final from = today < startDate ? startDate : today;
    // After the target date, everything left is due today.
    final daysLeft = max(1, daysInclusive(from, targetDate));
    final daily = pagesPerDay(total - before, daysLeft);

    final elapsed = today.epochDay - startDate.epochDay;

    return KhatmPlan._(
      ayahsRead: ayahsRead,
      totalAyahs: content.ayahCount,
      pagesRead: read,
      totalPages: content.pageCount,
      pagesReadToday: read - before,
      daysLeft: daysLeft,
      dailyPages: daily,
      goalAyahs: content.ayahsForPages(before + daily),
      pace: _pace(
        read / total,
        elapsed: elapsed,
        days: daysInclusive(startDate, targetDate),
      ),
      expectedFinish: _expectedFinish(today, elapsed + 1, read, total),
    );
  }

  /// Longer estimates say nothing useful.
  static const _maxEstimateDays = 3650;

  final int ayahsRead;
  final int totalAyahs;
  final double pagesRead;
  final int totalPages;
  final double pagesReadToday;

  /// Including today, at least 1.
  final int daysLeft;

  /// The portion for each remaining day.
  final int dailyPages;

  /// Number of ayahs that are read when today's portion is done.
  final int goalAyahs;

  final KhatmPace pace;

  /// The day the journey ends at the average pace since its start. Null until
  /// something was read.
  final LocalDate? expectedFinish;

  int get ayahsLeft => totalAyahs - ayahsRead;
  double get pagesLeft => totalPages - pagesRead;
  bool get isFinished => ayahsRead >= totalAyahs;
  bool get isTodayDone => ayahsRead >= goalAyahs;

  double get fraction => pagesRead / totalPages;

  /// Rounded down, so 100 means that everything was read.
  int get percent => isFinished ? 100 : (fraction * 100 + 1e-6).floor();

  /// [elapsed] is the number of days before today.
  static KhatmPace _pace(
    double fraction, {
    required int elapsed,
    required int days,
  }) {
    if (elapsed < 0) return KhatmPace.notStarted;
    if (elapsed >= days) return KhatmPace.overdue;
    // More than is due by tonight, or less than was due last night.
    if (fraction > (elapsed + 1) / days + 1e-9) return KhatmPace.ahead;
    if (fraction < elapsed / days - 1e-9) return KhatmPace.behind;
    return KhatmPace.onTrack;
  }

  static LocalDate? _expectedFinish(
    LocalDate today,
    int daysSoFar,
    double read,
    double total,
  ) {
    if (daysSoFar < 1 || read <= 0) return null;
    final days = ((total - read) * daysSoFar / read - 1e-6).ceil();
    return days > _maxEstimateDays ? null : today.addDays(max(0, days));
  }
}
