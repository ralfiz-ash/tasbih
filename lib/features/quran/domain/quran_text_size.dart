/// How large the Quran text is in the reader, before the text size of the device is
/// applied. Saved by name, so existing names must stay.
enum QuranTextSize {
  small(22),
  medium(26),
  large(30),
  extraLarge(36),
  huge(42),
  giant(50),
  maximum(60);

  const QuranTextSize(this.fontSize);

  final double fontSize;

  /// Compared with the size at the start.
  int get percent => (fontSize / medium.fontSize * 100).round();

  /// Null at the ends of the scale.
  QuranTextSize? get smaller => index == 0 ? null : values[index - 1];
  QuranTextSize? get larger =>
      index == values.length - 1 ? null : values[index + 1];
}

/// Reports failures as StorageException.
abstract interface class QuranTextSizeRepository {
  Stream<QuranTextSize> watch();

  Future<void> save(QuranTextSize size);
}
