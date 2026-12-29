import '../../../core/text/text_normalizer.dart';
import 'dhikr_counter.dart';
import 'dhikr_repositories.dart';

/// The values entered in the counter form.
class DhikrCounterDraft {
  const DhikrCounterDraft({
    required this.name,
    this.arabicText = '',
    this.transliteration = '',
    this.meaning = '',
    this.dailyLimitEnabled = false,
    this.dailyLimit,
    this.targetLimitEnabled = false,
    this.targetLimit,
  });

  final String name;
  final String arabicText;
  final String transliteration;
  final String meaning;
  final bool dailyLimitEnabled;
  final int? dailyLimit;
  final bool targetLimitEnabled;
  final int? targetLimit;
}

enum DhikrCounterIssue {
  nameTooLong,
  nameTaken,
  dailyLimitInvalid,
  targetLimitInvalid,
}

/// Validates and saves a new or edited counter. The name is optional.
class SaveDhikrCounter {
  const SaveDhikrCounter(this._counters);

  static const maxNameLength = 200;
  static const maxLimit = 999999999;

  final DhikrCounterRepository _counters;

  /// Creates a counter, or updates [existing] and keeps its count and history.
  ///
  /// Returns the problems found; when there are none, the counter was saved.
  Future<Set<DhikrCounterIssue>> call(
    DhikrCounterDraft draft, {
    DhikrCounter? existing,
  }) async {
    final name = draft.name.trim();
    final issues = {
      if (name.length > maxNameLength) DhikrCounterIssue.nameTooLong,
      if (draft.dailyLimitEnabled && !_isValidLimit(draft.dailyLimit))
        DhikrCounterIssue.dailyLimitInvalid,
      if (draft.targetLimitEnabled && !_isValidLimit(draft.targetLimit))
        DhikrCounterIssue.targetLimitInvalid,
      if (name.isNotEmpty && await _isTaken(name, existing?.id))
        DhikrCounterIssue.nameTaken,
    };
    if (issues.isNotEmpty) return issues;

    final arabicText = _textOrNull(draft.arabicText);
    final transliteration = _textOrNull(draft.transliteration);
    final meaning = _textOrNull(draft.meaning);
    // A disabled limit keeps a usable value and drops an unusable one.
    final dailyLimit = _isValidLimit(draft.dailyLimit)
        ? draft.dailyLimit
        : null;
    final targetLimit = _isValidLimit(draft.targetLimit)
        ? draft.targetLimit
        : null;

    if (existing == null) {
      await _counters.create(
        name: name,
        arabicText: arabicText,
        transliteration: transliteration,
        meaning: meaning,
        dailyLimitEnabled: draft.dailyLimitEnabled,
        dailyLimit: dailyLimit,
        targetLimitEnabled: draft.targetLimitEnabled,
        targetLimit: targetLimit,
      );
    } else {
      await _counters.update(
        existing.copyWith(
          name: name,
          arabicText: () => arabicText,
          transliteration: () => transliteration,
          meaning: () => meaning,
          dailyLimitEnabled: draft.dailyLimitEnabled,
          dailyLimit: () => dailyLimit,
          targetLimitEnabled: draft.targetLimitEnabled,
          targetLimit: () => targetLimit,
        ),
      );
    }
    return const {};
  }

  Future<bool> _isTaken(String name, int? ownId) async {
    final counters = await _counters.watchAll().first;
    final key = normalizeForSearch(name);
    return counters.any(
      (c) =>
          c.id != ownId &&
          (c.name.toLowerCase() == name.toLowerCase() ||
              key.isNotEmpty && normalizeForSearch(c.name) == key),
    );
  }

  static bool _isValidLimit(int? limit) =>
      limit != null && limit > 0 && limit <= maxLimit;

  static String? _textOrNull(String text) {
    final trimmed = text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
