import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/placeholder_page.dart';
import '../../../l10n/generated/app_localizations.dart';

class DhikrScreen extends StatelessWidget {
  const DhikrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PlaceholderPage(
      title: l10n.navDhikr,
      message: l10n.dhikrPlaceholder,
      icon: Icons.blur_circular,
    );
  }
}
