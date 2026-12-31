/// How large the Quran text is in the reader, before the text size of the device is
/// applied.
enum QuranTextSize {
  small(22),
  medium(26),
  large(30),
  extraLarge(36),
  huge(42);

  const QuranTextSize(this.fontSize);

  final double fontSize;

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
