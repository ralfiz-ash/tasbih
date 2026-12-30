import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

/// A small smooth line through [values], oldest first, measured from zero.
///
/// A dashed line when [values] is null, because there is nothing to compare.
class TrendLine extends StatelessWidget {
  const TrendLine({required this.values, super.key});

  final List<int>? values;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: CustomPaint(
        painter: _TrendPainter(
          values: values,
          color: Theme.of(context).colorScheme.primary,
          emptyColor: AppColors.of(context).track,
          mirrored: Directionality.of(context) == TextDirection.rtl,
        ),
      ),
    );
  }
}

class _TrendPainter extends CustomPainter {
  const _TrendPainter({
    required this.values,
    required this.color,
    required this.emptyColor,
    required this.mirrored,
  });

  static const _stroke = 3.0;

  final List<int>? values;
  final Color color;
  final Color emptyColor;
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
    final values = this.values;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;
    // The rounded ends stay inside.
    final area = (Offset.zero & size).deflate(_stroke / 2);

    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    if (values == null) {
      paint.color = emptyColor;
      const dash = 6.0;
      for (var x = area.left; x + dash <= area.right; x += 2.2 * dash) {
        canvas.drawLine(
          Offset(x, area.bottom),
          Offset(x + dash, area.bottom),
          paint,
        );
      }
      return;
    }

    final highest = values.reduce(max);
    final points = [
      for (final (i, value) in values.indexed)
        Offset(
          area.left + area.width * i / (values.length - 1),
          area.bottom - (highest == 0 ? 0 : area.height * value / highest),
        ),
    ];
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final (from, to) = (points[i - 1], points[i]);
      final middle = (from.dx + to.dx) / 2;
      // Level at every point, so the curve never rises above a real value.
      path.cubicTo(middle, from.dy, middle, to.dy, to.dx, to.dy);
    }
    paint.shader = LinearGradient(
      colors: [color.withValues(alpha: 0.15), color],
      stops: const [0, 0.8],
    ).createShader(Offset.zero & size);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TrendPainter old) =>
      old.values != values ||
      old.color != color ||
      old.emptyColor != emptyColor ||
      old.mirrored != mirrored;
}
