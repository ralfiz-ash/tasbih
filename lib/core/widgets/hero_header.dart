import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

/// The dark header with a curved bottom and a thin accent edge.
///
/// [overlapping] is centred on the bottom edge.
class HeroHeader extends StatelessWidget {
  const HeroHeader({
    required this.child,
    required this.overlapping,
    this.overlappingHeight = 64,
    super.key,
  });

  final Widget child;
  final Widget overlapping;
  final double overlappingHeight;

  @override
  Widget build(BuildContext context) {
    final overlap = overlappingHeight / 2;
    final colors = AppColors.of(context);
    const curve = BorderRadius.vertical(
      bottom: Radius.circular(AppDimensions.radiusHero),
    );

    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: overlap),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.heroEdge,
                borderRadius: curve,
              ),
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 3),
                padding: EdgeInsets.only(
                  bottom: overlap + AppDimensions.spaceM,
                ),
                decoration: BoxDecoration(
                  color: colors.hero,
                  borderRadius: curve,
                ),
                child: SafeArea(bottom: false, child: child),
              ),
            ),
          ),
          Positioned.directional(
            textDirection: Directionality.of(context),
            start: AppDimensions.spaceL,
            end: AppDimensions.spaceL,
            bottom: 0,
            child: overlapping,
          ),
        ],
      ),
    );
  }
}
