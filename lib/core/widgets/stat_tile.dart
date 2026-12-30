import 'package:material_ui/material_ui.dart';

import '../theme/app_dimensions.dart';

/// One of several figures side by side in a Row.
///
/// Can be selected when it has an [onTap].
class StatTile extends StatelessWidget {
  const StatTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    this.selected = false,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final figure = Column(
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        // Limited, because long words would break in the narrow column.
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
    final onTap = this.onTap;

    return Expanded(
      child: onTap == null
          ? MergeSemantics(child: figure)
          : MergeSemantics(
              child: Semantics(
                button: true,
                selected: selected,
                child: Material(
                  color: selected
                      ? theme.colorScheme.primary.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusField,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onTap,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: AppDimensions.spaceS,
                      ),
                      child: figure,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
