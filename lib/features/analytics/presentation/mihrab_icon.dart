import 'package:material_ui/material_ui.dart';

/// The arch of a mihrab, which the Material icons do not have.
class MihrabIcon extends StatelessWidget {
  const MihrabIcon({required this.size, required this.color, super.key});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _MihrabPainter(color));
}

class _MihrabPainter extends CustomPainter {
  const _MihrabPainter(this.color);

  final Color color;

  static const _bottom = 23.0;

  @override
  void paint(Canvas canvas, Size size) {
    // Drawn on a grid of 24, like the Material icons, from the middle.
    canvas
      ..scale(size.width / 24)
      ..translate(12, 0);

    // Each shape lies inside the one before it, and every second one is a gap.
    final arch = Path()..fillType = PathFillType.evenOdd;
    for (final half in [
      _outerHalf(tip: 0.6, side: 7.4),
      _outerHalf(tip: 2.5, side: 6.6),
      _outerHalf(tip: 3.3, side: 6.05),
      _innerHalf(tip: 6.6, bulge: 4.75, notch: 3.95, side: 4.9),
      _innerHalf(tip: 7.4, bulge: 4.25, notch: 3.4, side: 4.4),
      _innerHalf(tip: 8.7, bulge: 3.4, notch: 2.4, side: 3.5),
    ]) {
      arch
        ..addPath(half, Offset.zero)
        ..addPath(half.transform(_mirror), Offset.zero);
    }
    canvas.drawPath(arch, Paint()..color = color);
  }

  static final _mirror = Matrix4.diagonal3Values(-1, 1, 1).storage;

  /// The right half of a pointed arch.
  static Path _outerHalf({required double tip, required double side}) => Path()
    ..moveTo(0, tip)
    ..cubicTo(0.6, tip + 2.4, side * 0.3, tip + 3.6, side * 0.55, tip + 4.9)
    ..cubicTo(side * 0.85, tip + 6.4, side, tip + 7.4, side, tip + 9.6)
    ..lineTo(side, _bottom)
    ..lineTo(0, _bottom)
    ..close();

  /// The right half of the opening, which narrows to a notch below its dome.
  static Path _innerHalf({
    required double tip,
    required double bulge,
    required double notch,
    required double side,
  }) => Path()
    ..moveTo(0, tip)
    ..cubicTo(0.9, tip + 1.6, bulge, tip + 1.6, bulge, 11.7)
    ..cubicTo(bulge, 12.8, notch + 0.6, 13.7, notch, 14.3)
    ..quadraticBezierTo(notch + 0.4, 15, side, 15.5)
    ..lineTo(side, _bottom)
    ..lineTo(0, _bottom)
    ..close();

  @override
  bool shouldRepaint(_MihrabPainter oldDelegate) => color != oldDelegate.color;
}
