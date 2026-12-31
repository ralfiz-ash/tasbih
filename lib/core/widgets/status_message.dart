import 'package:material_ui/material_ui.dart';

import '../theme/app_dimensions.dart';

/// An icon with a short text, shown in place of content: nothing there yet, nothing
/// found, or an error.
class StatusMessage extends StatelessWidget {
  const StatusMessage({
    required this.icon,
    required this.title,
    this.message,
    this.action,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final message = this.message;
    final action = this.action;

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spaceL),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spaceM),
              child: Icon(icon, size: 32, color: scheme.primary),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          if (message != null) ...[
            const SizedBox(height: 4),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: AppDimensions.spaceM),
            action,
          ],
        ],
      ),
    );
  }
}
