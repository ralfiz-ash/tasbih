import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';

/// What stands in the arch of an introduction picture.
enum IntroductionSubject { misbaha, goals, quran, widget }

/// The dark top of the introduction pages with their picture.
///
/// All pictures share one frame and one set of colours, and differ only in
/// their [subject].
class IntroductionHero extends StatelessWidget {
  const IntroductionHero({
    required this.subject,
    required this.height,
    super.key,
  });

  final IntroductionSubject subject;

  /// Without the status bar.
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    const curve = BorderRadius.vertical(
      bottom: Radius.circular(AppDimensions.radiusHero),
    );

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: BoxDecoration(color: colors.heroEdge, borderRadius: curve),
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 3),
          decoration: BoxDecoration(color: colors.hero, borderRadius: curve),
          child: SafeArea(
            bottom: false,
            child: Container(
              height: height,
              padding: const EdgeInsets.symmetric(
                vertical: AppDimensions.spaceM,
              ),
              child: FittedBox(
                child: CustomPaint(
                  size: _PicturePainter.size,
                  painter: _PicturePainter(subject, colors),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PicturePainter extends CustomPainter {
  _PicturePainter(this.subject, this.colors);

  static const size = Size(300, 260);

  final IntroductionSubject subject;
  final AppColors colors;

  late final _gold = Paint()
    ..shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [colors.progressStart, colors.progressEnd],
    ).createShader(Offset.zero & size);
  late final _white = Paint()..color = colors.onHero;
  late final _sky = Paint()..color = colors.gauge;
  late final _violet = Paint()..color = colors.heroEdge;
  late final _faint = Paint()..color = colors.onHero.withValues(alpha: 0.28);

  /// The same paint for lines instead of areas.
  static Paint _line(Paint paint, double width) => Paint.from(paint)
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = width;

  @override
  void paint(Canvas canvas, Size _) {
    _paintFrame(canvas);
    switch (subject) {
      case IntroductionSubject.misbaha:
        _paintMisbaha(canvas);
      case IntroductionSubject.goals:
        _paintGoals(canvas);
      case IntroductionSubject.quran:
        _paintQuran(canvas);
      case IntroductionSubject.widget:
        _paintWidget(canvas);
    }
  }

  /// The arch, sky and step, which are the same in every picture.
  void _paintFrame(Canvas canvas) {
    for (final (x, y, r) in const [
      (30.0, 128.0, 5.0),
      (52.0, 44.0, 4.0),
      (98.0, 26.0, 3.0),
      (212.0, 24.0, 4.0),
      (274.0, 122.0, 4.0),
      (256.0, 176.0, 3.0),
      (44.0, 188.0, 3.0),
    ]) {
      canvas.drawPath(_star(Offset(x, y), r), _faint);
    }
    // The crescent.
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()
          ..addOval(Rect.fromCircle(center: const Offset(256, 66), radius: 15)),
        Path()
          ..addOval(Rect.fromCircle(center: const Offset(263, 61), radius: 13)),
      ),
      _gold,
    );

    final arch = _arch(tip: 10, side: 86);
    canvas
      ..drawPath(
        arch,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colors.heroEdge.withValues(alpha: 0.5),
              colors.heroEdge.withValues(alpha: 0.12),
            ],
          ).createShader(Offset.zero & size),
      )
      ..drawPath(_arch(tip: 25, side: 77), _line(_faint, 1.5))
      ..drawPath(arch, _line(_gold, 4))
      ..drawRRect(
        RRect.fromLTRBR(46, 236, 254, 247, const Radius.circular(5.5)),
        _gold,
      );
  }

  static Path _arch({required double tip, required double side}) {
    const middle = 150.0;
    const bottom = 236.0;
    return Path()
      ..moveTo(middle - side, bottom)
      ..lineTo(middle - side, tip + 106)
      ..cubicTo(
        middle - side,
        tip + 82,
        middle - side * 0.85,
        tip + 70,
        middle - side * 0.55,
        tip + 54,
      )
      ..cubicTo(
        middle - side * 0.3,
        tip + 40,
        middle - 7,
        tip + 26,
        middle,
        tip,
      )
      ..cubicTo(
        middle + 7,
        tip + 26,
        middle + side * 0.3,
        tip + 40,
        middle + side * 0.55,
        tip + 54,
      )
      ..cubicTo(
        middle + side * 0.85,
        tip + 70,
        middle + side,
        tip + 82,
        middle + side,
        tip + 106,
      )
      ..lineTo(middle + side, bottom);
  }

  /// A star with four points.
  static Path _star(Offset at, double radius) {
    final path = Path()..moveTo(at.dx, at.dy - radius);
    for (var i = 1; i <= 4; i++) {
      final end = at + Offset.fromDirection(-pi / 2 + i * pi / 2, radius);
      path.quadraticBezierTo(at.dx, at.dy, end.dx, end.dy);
    }
    return path..close();
  }

  /// Prayer beads, partly counted.
  void _paintMisbaha(Canvas canvas) {
    const center = Offset(150, 126);
    const radius = 46.0;
    const beads = 17;
    canvas.drawCircle(center, radius, _line(_faint, 2));
    for (var i = 1; i <= beads; i++) {
      final at =
          center +
          Offset.fromDirection(pi / 2 + i * 2 * pi / (beads + 1), radius);
      canvas
        ..drawCircle(at, 7, i <= 11 ? _gold : _sky)
        ..drawCircle(at - const Offset(2, 2.4), 1.8, _white);
    }
    canvas.drawRRect(
      RRect.fromLTRBR(144, 164, 156, 188, const Radius.circular(6)),
      _gold,
    );
    for (final dx in const [-11.0, -4.0, 4.0, 11.0]) {
      canvas.drawLine(
        const Offset(150, 190),
        Offset(150 + dx, 220),
        _line(_gold, 3.2),
      );
    }
  }

  /// A reached goal above the days that led to it.
  void _paintGoals(Canvas canvas) {
    const center = Offset(150, 118);
    const radius = 40.0;
    canvas
      ..drawCircle(center, radius, _line(_faint, 11))
      ..drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        1.6 * pi,
        false,
        _line(_gold, 11),
      )
      ..drawPath(
        Path()
          ..moveTo(134, 119)
          ..lineTo(146, 131)
          ..lineTo(167, 107),
        _line(_white, 7),
      );
    for (final (i, height) in const [14.0, 24.0, 19.0, 32.0, 42.0].indexed) {
      final left = 98.0 + i * 22.5;
      canvas.drawRRect(
        RRect.fromLTRBR(
          left,
          228 - height,
          left + 14,
          228,
          const Radius.circular(5),
        ),
        i == 4 ? _gold : _sky,
      );
    }
  }

  /// An open Quran on its stand.
  void _paintQuran(Canvas canvas) {
    canvas.drawPath(_star(const Offset(150, 86), 15), _gold);
    for (final side in const [-1.0, 1.0]) {
      canvas
        ..save()
        ..translate(150, 0)
        ..scale(side, 1)
        // The stand.
        ..drawLine(
          const Offset(-26, 184),
          const Offset(46, 226),
          _line(_gold, 8),
        )
        // The cover and the page.
        ..drawPath(_bookHalf(width: 68, top: 122, bottom: 188), _violet)
        ..drawPath(_bookHalf(width: 62, top: 116, bottom: 180), _white);
      for (var i = 0; i < 4; i++) {
        final y = 130.0 + i * 11;
        canvas.drawLine(
          Offset(12, y + 3),
          Offset(i == 3 ? 36 : 51, y - 1),
          _line(_sky, 3.5),
        );
      }
      canvas.restore();
    }
    // The ribbon.
    canvas.drawLine(
      const Offset(150, 126),
      const Offset(150, 198),
      _line(_gold, 4),
    );
  }

  static Path _bookHalf({
    required double width,
    required double top,
    required double bottom,
  }) => Path()
    ..moveTo(0, top + 9)
    ..cubicTo(width * 0.3, top - 4, width * 0.7, top - 3, width, top)
    ..lineTo(width, bottom)
    ..cubicTo(width * 0.7, bottom - 3, width * 0.3, bottom - 4, 0, bottom + 9)
    ..close();

  /// A phone with a widget on its home screen.
  void _paintWidget(Canvas canvas) {
    final phone = RRect.fromLTRBR(104, 72, 196, 228, const Radius.circular(16));
    canvas
      ..drawRRect(phone, Paint()..color = colors.hero)
      ..drawRRect(phone, _line(_white, 5))
      ..drawLine(const Offset(142, 82), const Offset(158, 82), _line(_white, 3))
      ..drawRRect(
        RRect.fromLTRBR(114, 92, 186, 156, const Radius.circular(12)),
        _violet,
      )
      ..drawCircle(const Offset(136, 116), 13, _line(_faint, 5))
      ..drawArc(
        Rect.fromCircle(center: const Offset(136, 116), radius: 13),
        -pi / 2,
        1.4 * pi,
        false,
        _line(_gold, 5),
      )
      ..drawLine(
        const Offset(160, 110),
        const Offset(176, 110),
        _line(_white, 4),
      )
      ..drawLine(const Offset(160, 121), const Offset(171, 121), _line(_sky, 4))
      ..drawRRect(
        RRect.fromLTRBR(122, 138, 178, 149, const Radius.circular(5.5)),
        _gold,
      );
    for (var i = 0; i < 6; i++) {
      final left = 116.0 + i % 3 * 25;
      final top = 168.0 + i ~/ 3 * 25;
      canvas.drawRRect(
        RRect.fromLTRBR(
          left,
          top,
          left + 18,
          top + 18,
          const Radius.circular(5),
        ),
        i == 1 ? _sky : _faint,
      );
    }
  }

  @override
  bool shouldRepaint(_PicturePainter oldDelegate) =>
      subject != oldDelegate.subject || colors != oldDelegate.colors;
}
