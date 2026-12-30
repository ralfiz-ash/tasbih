import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// A half circle of rounded segments that fill up to [fraction].
///
/// Fills from the start when it appears, and moves to a changed [fraction]. Give
/// it a new key to fill it from the start again.
class SegmentedGauge extends StatelessWidget {
  const SegmentedGauge({
    required this.fraction,
    required this.child,
    super.key,
  });

  static const _segments = 21;

  /// From 0 to 1.
  final double fraction;

  /// Shown inside the arc.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    // Any progress fills a segment, and only a reached goal fills them all.
    final filledSegments = fraction <= 0
        ? 0
        : fraction >= 1
        ? _segments
        : (fraction * _segments).round().clamp(1, _segments - 1);

    return AspectRatio(
      aspectRatio: 1.9,
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: filledSegments.toDouble()),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) => CustomPaint(
          painter: _GaugePainter(
            filledSegments: value,
            filled: colors.gauge,
            track: colors.track,
            mirrored: Directionality.of(context) == TextDirection.rtl,
          ),
          child: child,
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
    required this.filledSegments,
    required this.filled,
    required this.track,
    required this.mirrored,
  });

  static const _segments = SegmentedGauge._segments;

  /// The fraction of the last segment is painted as a lighter color.
  final double filledSegments;
  final Color filled;
  final Color track;
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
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
        ..drawRRect(
          bar,
          Paint()
            ..color = Color.lerp(
              track,
              filled,
              (filledSegments - i).clamp(0, 1),
            )!,
        )
        ..restore();
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GaugePainter old) =>
      old.filledSegments != filledSegments ||
      old.filled != filled ||
      old.track != track ||
      old.mirrored != mirrored;
}
