import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// Undo and reset in one floating pill. An action is disabled while its callback
/// is null.
class CountingActions extends StatelessWidget {
  const CountingActions({
    required this.onUndo,
    required this.onReset,
    super.key,
  });

  final VoidCallback? onUndo;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    Widget action(IconData icon, String label, VoidCallback? onPressed) =>
        TextButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 20),
          label: Text(label),
          style: TextButton.styleFrom(
            minimumSize: const Size(112, 48),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shape: const StadiumBorder(),
            foregroundColor: scheme.onSurface,
            iconColor: scheme.primary,
            disabledIconColor: scheme.onSurface.withValues(alpha: 0.38),
            textStyle: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        );

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: scheme.surface,
          shape: const StadiumBorder(),
          shadows: [
            BoxShadow(
              color: AppColors.of(context).shadow,
              blurRadius: 16,
              offset: const Offset(0, 4),
              spreadRadius: -4,
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              action(Icons.undo_rounded, l10n.undo, onUndo),
              SizedBox(
                height: 20,
                child: VerticalDivider(width: 1, color: scheme.outlineVariant),
              ),
              action(Icons.restart_alt_rounded, l10n.reset, onReset),
            ],
          ),
        ),
      ),
    );
  }
}
