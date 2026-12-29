import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';

/// Counts when the thumb is slid to the end of the track.
class SlideInput extends StatefulWidget {
  const SlideInput({required this.hint, required this.onCount, super.key});

  final String hint;
  final VoidCallback onCount;

  @override
  State<SlideInput> createState() => _SlideInputState();
}

class _SlideInputState extends State<SlideInput>
    with SingleTickerProviderStateMixin {
  static const _height = 80.0;
  static const _inset = 6.0;
  static const _thumb = _height - 2 * _inset;

  /// How far the thumb must go, as a part of the track.
  static const _threshold = 0.85;

  /// The position of the thumb, from 0 to 1.
  late final _position = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 150),
  );

  /// Prevents one drag from counting more than once.
  bool _counted = false;

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  void _drag(double distance) {
    _position.value += distance;
    if (_counted || _position.value < _threshold) return;
    _counted = true;
    widget.onCount();
  }

  void _return() => _position.animateBack(0);

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final sign = Directionality.of(context) == TextDirection.ltr ? 1 : -1;

    return LayoutBuilder(
      builder: (context, constraints) {
        final travel = constraints.maxWidth - _height;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (_) {
            _position.stop();
            _counted = false;
          },
          onHorizontalDragUpdate: (details) =>
              _drag(sign * details.delta.dx / travel),
          onHorizontalDragEnd: (_) => _return(),
          onHorizontalDragCancel: _return,
          child: Container(
            height: _height,
            decoration: ShapeDecoration(
              color: colors.track,
              shape: const StadiumBorder(),
            ),
            child: AnimatedBuilder(
              animation: _position,
              child: _Thumb(size: _thumb, colors: colors),
              builder: (context, thumb) => Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [
                  Container(
                    width: _height + travel * _position.value,
                    decoration: ShapeDecoration(
                      gradient: LinearGradient(
                        begin: AlignmentDirectional.centerStart,
                        end: AlignmentDirectional.centerEnd,
                        colors: [colors.progressStart, colors.progressEnd],
                      ),
                      shape: const StadiumBorder(),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: _height),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Opacity(
                          opacity: 1 - _position.value,
                          child: Text(
                            widget.hint,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: _inset + travel * _position.value,
                    child: thumb!,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.size, required this.colors});

  final double size;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 8,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Icon(Icons.arrow_forward, color: colors.progressEnd),
    );
  }
}
