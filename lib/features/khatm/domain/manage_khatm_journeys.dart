import '../../../core/time/local_date.dart';
import 'khatm_journey.dart';
import 'khatm_repositories.dart';

enum KhatmJourneyIssue {
  titleMissing,
  titleTooLong,
  targetBeforeStart,
  targetInPast,

  /// Another journey is active. Two at once would make it unclear which one a
  /// reading belongs to.
  anotherActive,
}

/// Starts, changes, pauses and resumes journeys. Reading records always stay.
///
/// Each method returns the problem found; null means that it was saved.
class ManageKhatmJourneys {
  const ManageKhatmJourneys(this._journeys);

  static const maxTitleLength = 200;

  final KhatmJourneyRepository _journeys;

  static KhatmJourneyIssue? validate({
    required String title,
    required LocalDate startDate,
    required LocalDate targetDate,
    required LocalDate today,
  }) {
    final name = title.trim();
    if (name.isEmpty) return KhatmJourneyIssue.titleMissing;
    if (name.length > maxTitleLength) return KhatmJourneyIssue.titleTooLong;
    if (targetDate < startDate) return KhatmJourneyIssue.targetBeforeStart;
    if (targetDate < today) return KhatmJourneyIssue.targetInPast;
    return null;
  }

  Future<KhatmJourneyIssue?> start({
    required String title,
    required LocalDate startDate,
    required LocalDate targetDate,
    required LocalDate today,
  }) async {
    final issue =
        validate(
          title: title,
          startDate: startDate,
          targetDate: targetDate,
          today: today,
        ) ??
        await _findActive();
    if (issue != null) return issue;
    await _journeys.create(
      title: title,
      startDate: startDate,
      targetDate: targetDate,
    );
    return null;
  }

  /// Changes the title and dates of [journey]. Its progress stays.
  Future<KhatmJourneyIssue?> edit(
    KhatmJourney journey, {
    required String title,
    required LocalDate startDate,
    required LocalDate targetDate,
    required LocalDate today,
  }) async {
    final issue = validate(
      title: title,
      startDate: startDate,
      targetDate: targetDate,
      today: today,
    );
    if (issue != null) return issue;
    await _journeys.update(
      journey.copyWith(
        title: title,
        startDate: startDate,
        targetDate: targetDate,
      ),
    );
    return null;
  }

  Future<void> pause(KhatmJourney journey) =>
      _journeys.update(journey.copyWith(status: KhatmStatus.paused));

  Future<KhatmJourneyIssue?> resume(KhatmJourney journey) async {
    final issue = await _findActive();
    if (issue != null) return issue;
    await _journeys.update(journey.copyWith(status: KhatmStatus.active));
    return null;
  }

  Future<KhatmJourneyIssue?> _findActive() async {
    final active = await _journeys.watchAll(status: KhatmStatus.active).first;
    return active.isEmpty ? null : KhatmJourneyIssue.anotherActive;
  }
}
