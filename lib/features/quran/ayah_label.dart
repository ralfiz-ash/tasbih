import 'package:flutter/widgets.dart';

import '../../core/localization/number_format.dart';
import '../../core/widgets/ayah_picker.dart';
import '../../l10n/generated/app_localizations.dart';
import 'domain/ayah_ref.dart';
import 'domain/quran_content.dart';

/// The name of [surah] in the app's language.
String surahName(BuildContext context, Surah surah) =>
    surah.nameIn(Localizations.localeOf(context).languageCode);

/// Such as `Al-Baqara 255`.
String ayahLabel(BuildContext context, QuranContent content, AyahRef ref) =>
    AppLocalizations.of(context).quranPlace(
      surahName(context, content.surah(ref.surah)),
      formatCount(context, ref.ayah),
    );

/// The surahs as an [AyahPicker] needs them.
List<({String name, int ayahCount})> surahChoices(
  BuildContext context,
  QuranContent content,
) => [
  for (final surah in content.surahs)
    (name: surahName(context, surah), ayahCount: surah.ayahCount),
];
