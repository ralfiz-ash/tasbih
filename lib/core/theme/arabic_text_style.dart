import 'package:flutter/painting.dart';

/// [style] for vocalized Arabic text, with room for the vowel marks.
///
/// The Arabic font that Flutter picks on iOS misplaces the marks of "اللَّه".
/// Damascus comes with iOS and places them correctly. Android does not have it
/// and falls back to its own Arabic font.
TextStyle? arabicTextStyle(TextStyle? style) =>
    style?.copyWith(fontFamily: 'Damascus', height: 1.8, letterSpacing: 0);
