import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// A half circle of rounded segments, filled up to [fraction].
class SegmentedGauge extends StatelessWidget {
  const SegmentedGauge({
    required this.fraction,
    required this.child,
    super.key,
  });

  /// From 0 to 1.
  final double fraction;

  /// Shown inside the arc.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AspectRatio(
      aspectRatio: 1.9,
      child: CustomPaint(
        painter: _GaugePainter(
          fraction: fraction,
          filled: colors.gauge,
          track: colors.track,
          mirrored: Directionality.of(context) == TextDirection.rtl,
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: FractionallySizedBox(
            widthFactor: 0.56,
            heightFactor: 0.58,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.bottomCenter,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  const _GaugePainter({
    required this.fraction,
    required this.filled,
    required this.track,
    required this.mirrored,
  });

  static const _segments = 21;

  final double fraction;
  final Color filled;
  final Color track;
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
    // Any progress fills a segment, and only a reached goal fills them all.
    final count = fraction <= 0
        ? 0
        : fraction >= 1
        ? _segments
        : (fraction * _segments).round().clamp(1, _segments - 1);

    final length = size.width * 0.15;
    final thickness = size.width * 0.05;
    final outer = min(size.width / 2, size.height - thickness / 2);
    final bar = RRect.fromRectAndRadius(
      Rect.fromLTWH(-outer, -thickness / 2, length, thickness),
      Radius.circular(thickness * 0.45),
    );

    canvas
      ..save()
      ..translate(size.width / 2, size.height - thickness / 2);
    if (mirrored) canvas.scale(-1, 1);
    for (var i = 0; i < _segments; i++) {
      canvas
        ..save()
        ..rotate(pi * i / (_segments - 1))
        ..drawRRect(bar, Paint()..color = i < count ? filled : track)
        ..restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GaugePainter old) =>
      old.fraction != fraction ||
      old.filled != filled ||
      old.track != track ||
      old.mirrored != mirrored;
}
