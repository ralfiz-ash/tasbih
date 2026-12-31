import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Text that wraps between words only. When a single word is wider than the space,
/// the text shrinks until the word fits, instead of breaking it in the middle.
class WholeWordsText extends StatelessWidget {
  const WholeWordsText(this.text, {this.style, this.textAlign, super.key});

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  /// Below this size, breaking a word is easier to read than shrinking it.
  static const _minFontSize = 12.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Text(
      text,
      style: style,
      textAlign: textAlign,
      textScaler: _scaler(context, constraints.maxWidth),
    ),
  );

  TextScaler _scaler(BuildContext context, double maxWidth) {
    final scaler = MediaQuery.textScalerOf(context);
    final merged = DefaultTextStyle.of(context).style.merge(style);
    final fontSize = merged.fontSize;
    if (fontSize == null || !maxWidth.isFinite) return scaler;

    var widest = 0.0;
    for (final word in text.split(RegExp(r'\s+'))) {
      final painter = TextPainter(
        text: TextSpan(text: word, style: merged),
        textDirection: Directionality.of(context),
        textScaler: scaler,
      )..layout();
      widest = max(widest, painter.width);
      painter.dispose();
    }
    if (widest <= maxWidth) return scaler;
    // Slightly less than the exact ratio, because letter spacing does not shrink.
    final scaled = scaler.scale(fontSize);
    final fitting = scaled * maxWidth / widest * 0.97;
    return TextScaler.linear(
      max(fitting, min(scaled, _minFontSize)) / fontSize,
    );
  }
}
