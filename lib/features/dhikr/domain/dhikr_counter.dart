import 'goal_progress.dart';

class DhikrCounter {
  const DhikrCounter({
    required this.id,
    required this.name,
    required this.totalCount,
    required this.dailyLimitEnabled,
    required this.targetLimitEnabled,
    required this.createdAt,
    required this.updatedAt,
    this.arabicText,
    this.transliteration,
    this.meaning,
    this.dailyLimit,
    this.targetLimit,
  });

  final int id;

  /// Empty until the user names the counter.
  final String name;
  final String? arabicText;
  final String? transliteration;
  final String? meaning;

  /// Count since the last reset. History is kept in the daily records.
  final int totalCount;

  final bool dailyLimitEnabled;

  /// A daily goal: counting continues after it is reached.
  ///
  /// Kept while the limit is disabled, so enabling it restores the value.
  final int? dailyLimit;

  final bool targetLimitEnabled;

  /// A goal for [totalCount]: counting continues after it is reached.
  ///
  /// Kept while the limit is disabled, so enabling it restores the value.
  final int? targetLimit;

  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isUnnamed => name.isEmpty;

  /// Whether this counter was started without a name and never used or edited,
  /// since every change also changes [updatedAt].
  bool get isUntouched =>
      isUnnamed && totalCount == 0 && updatedAt == createdAt;

  /// Progress of [count] towards the daily goal; null while it is disabled.
  GoalProgress? dailyProgressFor(int count) {
    final limit = dailyLimit;
    if (!dailyLimitEnabled || limit == null) return null;
    return GoalProgress(count: count, goal: limit);
  }

  /// Nullable fields take a function, so that `() => null` clears them.
  DhikrCounter copyWith({
    String? name,
    String? Function()? arabicText,
    String? Function()? transliteration,
    String? Function()? meaning,
    bool? dailyLimitEnabled,
    int? Function()? dailyLimit,
    bool? targetLimitEnabled,
    int? Function()? targetLimit,
  }) {
    return DhikrCounter(
      id: id,
      name: name ?? this.name,
      arabicText: arabicText == null ? this.arabicText : arabicText(),
      transliteration: transliteration == null
          ? this.transliteration
          : transliteration(),
      meaning: meaning == null ? this.meaning : meaning(),
      totalCount: totalCount,
      dailyLimitEnabled: dailyLimitEnabled ?? this.dailyLimitEnabled,
      dailyLimit: dailyLimit == null ? this.dailyLimit : dailyLimit(),
      targetLimitEnabled: targetLimitEnabled ?? this.targetLimitEnabled,
      targetLimit: targetLimit == null ? this.targetLimit : targetLimit(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Object get _fields => (
    id,
    name,
    arabicText,
    transliteration,
    meaning,
    totalCount,
    dailyLimitEnabled,
    dailyLimit,
    targetLimitEnabled,
    targetLimit,
    createdAt,
    updatedAt,
  );

  @override
  bool operator ==(Object other) =>
      other is DhikrCounter && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
