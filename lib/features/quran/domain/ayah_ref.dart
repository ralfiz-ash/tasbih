/// The place of one ayah: surah number and ayah number, both from 1.
class AyahRef {
  const AyahRef(this.surah, this.ayah);

  /// Parses `2:255`; null for anything else.
  static AyahRef? tryParse(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) return null;
    return AyahRef(int.parse(match[1]!), int.parse(match[2]!));
  }

  static final _pattern = RegExp(r'^(\d{1,3}):(\d{1,3})$');

  final int surah;
  final int ayah;

  @override
  bool operator ==(Object other) =>
      other is AyahRef && other.surah == surah && other.ayah == ayah;

  @override
  int get hashCode => Object.hash(surah, ayah);

  /// Such as `2:255`.
  @override
  String toString() => '$surah:$ayah';
}
