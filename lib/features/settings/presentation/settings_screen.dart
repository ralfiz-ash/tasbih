import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/placeholder_page.dart';
import '../../../l10n/generated/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PlaceholderPage(
      title: l10n.navSettings,
      message: l10n.settingsPlaceholder,
      icon: Icons.settings,
    );
  }
}
