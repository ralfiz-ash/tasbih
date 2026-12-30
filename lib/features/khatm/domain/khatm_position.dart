/// How far a Quran reading has progressed.
class KhatmPosition {
  const KhatmPosition({
    required this.currentSurah,
    required this.completedAyah,
    required this.completedJuz,
    required this.completedPages,
  });

  static const start = KhatmPosition(
    currentSurah: 1,
    completedAyah: 0,
    completedJuz: 0,
    completedPages: 0,
  );

  /// Surah number, 1 to 114.
  final int currentSurah;

  /// The last ayah completed within [currentSurah]; 0 when none.
  final int completedAyah;

  /// Number of juz completed in total, 0 to 30.
  final int completedJuz;

  /// Number of whole pages completed in total, in the page layout of the app's
  /// Quran edition.
  final int completedPages;

  Object get _fields =>
      (currentSurah, completedAyah, completedJuz, completedPages);

  @override
  bool operator ==(Object other) =>
      other is KhatmPosition && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
