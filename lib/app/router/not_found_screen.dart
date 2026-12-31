import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/load_error.dart';
import '../../l10n/generated/app_localizations.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: NotFound(
          action: FilledButton(
            onPressed: () => context.go(AppRoutes.dhikr),
            child: Text(l10n.backToHome),
          ),
        ),
      ),
    );
  }
}
