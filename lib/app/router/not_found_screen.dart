import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_dimensions.dart';
import '../../l10n/generated/app_localizations.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.spaceL),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.pageNotFound, textAlign: TextAlign.center),
                const SizedBox(height: AppDimensions.spaceM),
                FilledButton(
                  onPressed: () => context.go(AppRoutes.dhikr),
                  child: Text(l10n.backToHome),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
