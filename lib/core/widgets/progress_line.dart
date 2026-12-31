import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// A thin bar in the colours of the progress ring, filled up to [fraction]. The
/// text beside it must say the same, because screen readers skip it.
class ProgressLine extends StatelessWidget {
  const ProgressLine({required this.fraction, super.key});

  /// From 0 to 1.
  final double fraction;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return ExcludeSemantics(
      child: Container(
        height: 6,
        width: double.infinity,
        decoration: ShapeDecoration(
          color: colors.track,
          shape: const StadiumBorder(),
        ),
        child: FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: fraction.clamp(0, 1),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerStart,
                end: AlignmentDirectional.centerEnd,
                colors: [colors.progressStart, colors.progressEnd],
              ),
              shape: const StadiumBorder(),
            ),
          ),
        ),
      ),
    );
  }
}
