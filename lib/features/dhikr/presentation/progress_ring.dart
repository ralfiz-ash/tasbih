import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Paints a ring around [child], filled up to [fraction] in a shade from yellow to
/// deep orange.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    required this.fraction,
    required this.width,
    required this.child,
    super.key,
  });

  /// From 0 to 1.
  final double fraction;
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return CustomPaint(
      painter: _RingPainter(
        fraction: fraction,
        width: width,
        start: colors.progressStart,
        end: colors.progressEnd,
        track: colors.track,
        clockwise: Directionality.of(context) == TextDirection.ltr,
      ),
      child: Padding(padding: EdgeInsets.all(width), child: child),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.fraction,
    required this.width,
    required this.start,
    required this.end,
    required this.track,
    required this.clockwise,
  });

  /// The shade at the tip, deeper than the brand orange.
  static const _tip = Color(0xFFE2641B);

  final double fraction;
  final double width;
  final Color start;
  final Color end;
  final Color track;
  final bool clockwise;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawOval(
      bounds.deflate(width / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = track,
    );
    if (fraction <= 0) return;
    canvas.save();
    if (!clockwise) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    // Starts at the top, where the colours of a full ring meet.
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..rotate(-pi / 2)
      ..translate(-size.width / 2, -size.height / 2);

    final full = fraction >= 1;
    final sweep = 2 * pi * min(fraction, 1);
    final line = bounds.deflate(width / 2);
    canvas.drawArc(
      line,
      0,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        // The whole shade covers the filled part, however short it is. A full
        // ring returns to the first colour, so that no seam is visible.
        ..shader = SweepGradient(
          endAngle: sweep,
          colors: full ? [start, end, _tip, end, start] : [start, end, _tip],
        ).createShader(bounds),
    );
    if (!full) {
      // A rounded tip, while the start stays straight.
      final tip = line.center + Offset.fromDirection(sweep, line.width / 2);
      canvas.drawArc(
        Rect.fromCircle(center: tip, radius: width / 2),
        // Slightly more than a half, to leave no hairline before it.
        sweep - 0.08,
        pi + 0.16,
        false,
        Paint()..color = _tip,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction ||
      old.start != start ||
      old.end != end ||
      old.track != track ||
      old.clockwise != clockwise;
}
