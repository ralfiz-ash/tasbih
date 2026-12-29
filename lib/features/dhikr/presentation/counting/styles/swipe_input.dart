import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_dimensions.dart';

/// Counts once for a swipe in any direction, or for a tap.
class SwipeInput extends StatefulWidget {
  const SwipeInput({
    required this.hint,
    required this.onCount,
    required this.child,
    super.key,
  });

  final String hint;
  final VoidCallback onCount;
  final Widget child;

  @override
  State<SwipeInput> createState() => _SwipeInputState();
}

class _SwipeInputState extends State<SwipeInput>
    with SingleTickerProviderStateMixin {
  /// How far the number follows the finger.
  static const _reach = 36.0;

  /// From 1, where the finger left the number, back to 0.
  late final _return = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 180),
  );
  Offset _drag = Offset.zero;

  @override
  void dispose() {
    _return.dispose();
    super.dispose();
  }

  void _start() {
    // The gesture is already known to be a swipe, so even a short flick counts.
    widget.onCount();
    _drag = Offset.zero;
    _return.value = 1;
  }

  void _move(Offset delta) => setState(() {
    final moved = _drag + delta;
    _drag = moved.distance > _reach
        ? Offset.fromDirection(moved.direction, _reach)
        : moved;
  });

  void _release() => _return.reverse(from: 1);

  @override
  Widget build(BuildContext context) {
    final color = AppColors.of(context).progressEnd;
    Widget arrow(IconData icon, Alignment alignment) => Align(
      alignment: alignment,
      child: Icon(icon, size: 32, color: color),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onCount,
      onPanStart: (_) => _start(),
      onPanUpdate: (details) => _move(details.delta),
      onPanEnd: (_) => _release(),
      onPanCancel: _release,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceS),
          child: Stack(
            children: [
              // Physical directions: they do not depend on the language.
              arrow(Icons.keyboard_arrow_up, Alignment.topCenter),
              arrow(Icons.keyboard_arrow_down, Alignment.bottomCenter),
              arrow(Icons.keyboard_arrow_left, Alignment.centerLeft),
              arrow(Icons.keyboard_arrow_right, Alignment.centerRight),
              Padding(
                padding: const EdgeInsets.all(36),
                child: AnimatedBuilder(
                  animation: _return,
                  builder: (context, child) => Transform.translate(
                    offset: _drag * Curves.easeIn.transform(_return.value),
                    child: child,
                  ),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        children: [
                          widget.child,
                          const SizedBox(height: AppDimensions.spaceS),
                          Text(widget.hint),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
