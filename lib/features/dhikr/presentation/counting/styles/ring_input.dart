import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/progress_ring.dart';

/// A raised round button inside a golden progress ring.
class RingInput extends StatefulWidget {
  const RingInput({
    required this.fraction,
    required this.onCount,
    required this.child,
    super.key,
  });

  final double fraction;
  final VoidCallback onCount;
  final Widget child;

  @override
  State<RingInput> createState() => _RingInputState();
}

class _RingInputState extends State<RingInput> {
  static const _size = 300.0;
  static const _ringWidth = 34.0;

  bool _pressed = false;

  void _setPressed(bool pressed) => setState(() => _pressed = pressed);

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final scheme = Theme.of(context).colorScheme;

    return FittedBox(
      // One tap recognizer follows one finger, so a second finger resting on
      // the button cannot count as well.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: widget.onCount,
        child: SizedBox.square(
          dimension: _size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.track,
              boxShadow: [
                BoxShadow(
                  color: colors.highlight,
                  offset: const Offset(-8, -8),
                  blurRadius: 16,
                ),
                BoxShadow(
                  color: colors.shadow,
                  offset: const Offset(8, 10),
                  blurRadius: 20,
                ),
              ],
            ),
            child: ProgressRing(
              fraction: widget.fraction,
              width: _ringWidth,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.surface,
                  border: Border.all(color: colors.highlight, width: 6),
                  boxShadow: [
                    if (!_pressed)
                      BoxShadow(
                        color: colors.shadow,
                        offset: const Offset(4, 6),
                        blurRadius: 12,
                      ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: widget.child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
