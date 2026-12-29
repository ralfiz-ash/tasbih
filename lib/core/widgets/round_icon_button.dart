import 'package:material_ui/material_ui.dart';

/// A white circular button, as used for back and options.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.active = false,
    super.key,
  });

  static const size = 40.0;

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Shows that what the button controls is running.
  final bool active;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(size),
        padding: EdgeInsets.zero,
        // Small to look at, but still easy to hit.
        tapTargetSize: MaterialTapTargetSize.padded,
        backgroundColor: active ? scheme.primary : scheme.surface,
        foregroundColor: active ? scheme.onPrimary : scheme.onSurface,
      ),
    );
  }
}
