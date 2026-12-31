import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import 'status_message.dart';

/// Shown in place of content that could not be loaded.
class LoadError extends StatelessWidget {
  const LoadError({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: SingleChildScrollView(
        child: StatusMessage(
          icon: Icons.error_outline,
          title: l10n.loadFailed,
          action: FilledButton(onPressed: onRetry, child: Text(l10n.retry)),
        ),
      ),
    );
  }
}

/// Shown when the item that a page was opened for does not exist.
class NotFound extends StatelessWidget {
  const NotFound({this.action, super.key});

  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      child: StatusMessage(
        icon: Icons.search_off,
        title: AppLocalizations.of(context).pageNotFound,
        action: action,
      ),
    ),
  );
}
