import '../app_database.dart';

/// The predefined dhikr shipped with the app.
///
/// A preset's name identifies it, so renaming one here adds a second preset
/// instead of changing the first. Rename through a migration.
final dhikrPresetSeed = [
  DhikrPresetsCompanion.insert(
    name: 'SubhanAllah',
    arabicText: 'سُبْحَانَ اللَّهِ',
    transliteration: 'Subḥān Allāh',
    meaning: 'Glory be to Allah',
    category: 'glorification',
    sortOrder: 1,
  ),
  DhikrPresetsCompanion.insert(
    name: 'Alhamdulillah',
    arabicText: 'الْحَمْدُ لِلَّهِ',
    transliteration: 'Al-ḥamdu lillāh',
    meaning: 'All praise is due to Allah',
    category: 'praise',
    sortOrder: 2,
  ),
  DhikrPresetsCompanion.insert(
    name: 'Allahu Akbar',
    arabicText: 'اللَّهُ أَكْبَرُ',
    transliteration: 'Allāhu akbar',
    meaning: 'Allah is the Greatest',
    category: 'glorification',
    sortOrder: 3,
  ),
  DhikrPresetsCompanion.insert(
    name: 'Astaghfirullah',
    arabicText: 'أَسْتَغْفِرُ اللَّهَ',
    transliteration: 'Astaghfiru llāh',
    meaning: 'I seek forgiveness from Allah',
    category: 'forgiveness',
    sortOrder: 4,
  ),
  DhikrPresetsCompanion.insert(
    name: 'La ilaha illallah',
    arabicText: 'لَا إِلَٰهَ إِلَّا اللَّهُ',
    transliteration: 'Lā ilāha illā llāh',
    meaning: 'There is no god but Allah',
    category: 'tawhid',
    sortOrder: 5,
  ),
  DhikrPresetsCompanion.insert(
    name: 'Swallallahu Ala muhammed Swallallahu Alayhivasallam',
    arabicText: 'صَلَّى اللَّهُ عَلَى مُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ',
    transliteration: 'Sāllāllāhu ālā Muhammad, sāllāllāhu ālāyhi wā sāllām',
    meaning: 'O Allah, send blessings upon Muhammad',
    category: 'salawat',
    sortOrder: 6,
  ),
];
