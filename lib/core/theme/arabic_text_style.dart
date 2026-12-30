import 'package:flutter/painting.dart';

/// [style] for vocalized Arabic text, with room for the vowel marks.
///
/// The Arabic font that Flutter picks on iOS misplaces the marks of "اللَّه".
/// Damascus comes with iOS and places them correctly. Android does not have it
/// and falls back to its own Arabic font.
TextStyle? arabicTextStyle(TextStyle? style) =>
    style?.copyWith(fontFamily: 'Damascus', height: 1.8, letterSpacing: 0);

/// For Quran text and surah names. Amiri Quran has every sign of the Uthmani
/// text and is part of the app, so the text looks the same on all devices.
const quranTextStyle = TextStyle(
  fontFamily: 'AmiriQuran',
  fontSize: 26,
  // Pause marks stand high above the line. With less height they would seem to
  // belong to the line before.
  height: 2.75,
  letterSpacing: 0,
  wordSpacing: 0,
);
