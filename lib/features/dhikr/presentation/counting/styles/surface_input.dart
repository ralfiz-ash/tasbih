import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_dimensions.dart';

/// A large card that counts when tapped anywhere.
class SurfaceInput extends StatelessWidget {
  const SurfaceInput({
    required this.hint,
    required this.onCount,
    required this.child,
    super.key,
  });

  final String hint;
  final VoidCallback onCount;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onCount,
        child: SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spaceM),
              child: Column(
                children: [
                  child,
                  const SizedBox(height: AppDimensions.spaceM),
                  Icon(
                    Icons.touch_app,
                    size: 32,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: AppDimensions.spaceS),
                  Text(hint),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
