import 'ayah_ref.dart';
import 'quran_content.dart';

/// Supplies the Quran text. Replace the implementation to use another edition.
abstract interface class QuranContentRepository {
  /// Works offline. Throws FormatException when the content is damaged.
  Future<QuranContent> load();
}

/// Reports failures as StorageException.
abstract interface class QuranBookmarkRepository {
  /// Newest first.
  Stream<List<AyahRef>> watchAll();

  /// Adds or removes the bookmark of [ref]. Repeating a call changes nothing.
  Future<void> setBookmarked(AyahRef ref, {required bool bookmarked});
}

/// Where the user stopped reading. Never changes the progress of a khatm.
abstract interface class ReadingPositionRepository {
  /// Null before the first reading.
  Stream<AyahRef?> watch();

  Future<void> save(AyahRef ref);
}
