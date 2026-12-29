import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';

/// A misbaha on a curved cord. Counted beads gather below a gap, and the others
/// wait above it. A tap, or a pull up or down, moves one across the gap.
class BeadInput extends StatefulWidget {
  const BeadInput({
    required this.count,
    required this.onCount,
    required this.child,
    super.key,
  });

  final int count;
  final VoidCallback onCount;

  /// Shown inside the curve.
  final Widget child;

  @override
  State<BeadInput> createState() => _BeadInputState();
}

class _BeadInputState extends State<BeadInput>
    with SingleTickerProviderStateMixin {
  static const _maxWidth = 360.0;

  /// The finger movement that carries a bead across the gap.
  static const _pullDistance = 70.0;

  /// A larger change, such as a reset, is not animated bead by bead.
  static const _maxAnimatedSteps = 10;

  /// How many beads have crossed the gap. A fraction is a bead on its way.
  late final _crossed = AnimationController.unbounded(
    vsync: this,
    value: widget.count.toDouble(),
  );

  /// Prevents one pull from counting more than once.
  bool _counted = false;

  /// How far the finger has moved in this pull; negative is up.
  double _pulled = 0;
  double _pullStart = 0;

  @override
  void didUpdateWidget(BeadInput old) {
    super.didUpdateWidget(old);
    if (old.count != widget.count) _settle();
  }

  @override
  void dispose() {
    _crossed.dispose();
    super.dispose();
  }

  /// Moves the beads to where the saved count says they belong.
  void _settle() {
    final target = widget.count.toDouble();
    if ((target - _crossed.value).abs() > _maxAnimatedSteps) {
      _crossed.value = target;
    } else {
      _crossed.animateTo(
        target,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  void _startPull() {
    _counted = false;
    _pulled = 0;
    _pullStart = _crossed.value;
  }

  void _pull(double distance) {
    if (_counted) return;
    _pulled += distance;
    // Beads only cross downwards, so an upward pull moves one when it counts.
    _crossed.value = _pullStart + max(0, _pulled / _pullDistance);
    if (_pulled.abs() < _pullDistance / 2) return;
    _counted = true;
    widget.onCount();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final radius = (constraints.maxHeight * 0.068).clamp(11.0, 22.0);

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onCount,
              onVerticalDragStart: (_) => _startPull(),
              onVerticalDragUpdate: (details) => _pull(details.delta.dy),
              onVerticalDragEnd: (_) => _settle(),
              onVerticalDragCancel: _settle,
              child: ClipRect(
                child: CustomPaint(
                  painter: _BeadPainter(
                    crossed: _crossed,
                    radius: radius,
                    start: colors.progressStart,
                    end: colors.progressEnd,
                    marker: colors.heroEdge,
                    cord: Theme.of(context).colorScheme.outlineVariant,
                    shadow: colors.shadow,
                    mirrored: Directionality.of(context) == TextDirection.rtl,
                  ),
                  child: Padding(
                    // Keeps the text clear of the beads where they curve inwards.
                    padding: EdgeInsetsDirectional.only(
                      end: radius * 2 + 14 + constraints.maxHeight * 0.11,
                      top: constraints.maxHeight * 0.15,
                      bottom: constraints.maxHeight * 0.15,
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: widget.child,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BeadPainter extends CustomPainter {
  _BeadPainter({
    required this.crossed,
    required this.radius,
    required this.start,
    required this.end,
    required this.marker,
    required this.cord,
    required this.shadow,
    required this.mirrored,
  }) : super(repaint: crossed);

  /// A misbaha marks every 33 beads.
  static const _section = 33;

  final Animation<double> crossed;
  final double radius;
  final Color start;
  final Color end;
  final Color marker;
  final Color cord;
  final Color shadow;
  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    // The cord is an arc that bulges towards the end side.
    final curve = size.height * 0.62;
    final center = Offset(size.width - radius - 6 - curve, size.height / 2);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: curve),
      -pi / 2,
      pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = cord,
    );

    final value = crossed.value;
    final visible = (size.height / radius).ceil();
    final first = max(1, value.floor() - visible);
    for (var bead = first; bead <= value.ceil() + visible; bead++) {
      final angle = _distance(bead - value) / curve;
      // Beyond this the arc is outside the visible area.
      if (angle.abs() > pi / 2) continue;
      final position = center + Offset(cos(angle) * curve, -sin(angle) * curve);
      _paintBead(canvas, position, isMarker: bead % _section == 0);
    }
  }

  /// The place of a bead along the cord, from the middle of the gap; counted
  /// beads are at zero or less from the last crossing.
  double _distance(double beadsAhead) {
    final spacing = radius * 2 + 1;
    final halfGap = radius * 2.4;
    if (beadsAhead >= 1) return halfGap + (beadsAhead - 1) * spacing;
    if (beadsAhead <= 0) return -halfGap + beadsAhead * spacing;
    return halfGap * (2 * beadsAhead - 1);
  }

  void _paintBead(Canvas canvas, Offset center, {required bool isMarker}) {
    final bounds = Rect.fromCircle(center: center, radius: radius);
    canvas
      ..drawCircle(
        center + const Offset(1, 3),
        radius,
        Paint()
          ..color = shadow
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      )
      ..drawCircle(
        center,
        radius,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-0.4, -0.5),
            radius: 0.95,
            colors: isMarker
                ? [Color.lerp(marker, const Color(0xFFFFFFFF), 0.45)!, marker]
                : [start, end],
          ).createShader(bounds),
      )
      ..drawCircle(
        center + Offset(-radius * 0.35, -radius * 0.4),
        radius * 0.18,
        Paint()..color = const Color(0xB3FFFFFF),
      );
  }

  @override
  bool shouldRepaint(_BeadPainter old) =>
      old.radius != radius ||
      old.start != start ||
      old.end != end ||
      old.marker != marker ||
      old.cord != cord ||
      old.shadow != shadow ||
      old.mirrored != mirrored;
}
