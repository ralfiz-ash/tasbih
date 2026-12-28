/// Stored by name: never rename a value without a data migration.
enum DhikrCategory { glorification, praise, forgiveness, tawhid, salawat }

/// A predefined dhikr from which the user can create a counter.
class DhikrPreset {
  const DhikrPreset({
    required this.id,
    required this.name,
    required this.arabicText,
    required this.transliteration,
    required this.meaning,
    required this.category,
    required this.sortOrder,
    required this.isActive,
  });

  final int id;
  final String name;
  final String arabicText;
  final String transliteration;
  final String meaning;
  final DhikrCategory category;
  final int sortOrder;
  final bool isActive;

  Object get _fields => (
    id,
    name,
    arabicText,
    transliteration,
    meaning,
    category,
    sortOrder,
    isActive,
  );

  @override
  bool operator ==(Object other) =>
      other is DhikrPreset && other._fields == _fields;

  @override
  int get hashCode => _fields.hashCode;
}
