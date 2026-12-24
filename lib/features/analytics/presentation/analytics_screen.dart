import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/placeholder_page.dart';
import '../../../l10n/generated/app_localizations.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PlaceholderPage(
      title: l10n.navAnalytics,
      message: l10n.analyticsPlaceholder,
      icon: Icons.bar_chart,
    );
  }
}
