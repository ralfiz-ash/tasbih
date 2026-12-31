import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import 'app_update_prompt.dart';
import 'app_update_providers.dart';

/// Shows whether the store has a newer version. Tapping it updates the app, or
/// asks the store again.
class AppUpdateTile extends ConsumerWidget {
  const AppUpdateTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(availableUpdateProvider);
    final update = state.value;

    if (state.isLoading) {
      return ListTile(
        leading: const Icon(Icons.system_update_outlined),
        title: Text(l10n.checkForUpdates),
        subtitle: Text(l10n.updateChecking),
      );
    }
    if (update != null) {
      return ListTile(
        leading: Icon(
          Icons.system_update_outlined,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(l10n.updateAvailable),
        subtitle: Text(l10n.updateNow),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => unawaited(startAppUpdate(context, ref, update)),
      );
    }
    return ListTile(
      leading: const Icon(Icons.system_update_outlined),
      title: Text(l10n.checkForUpdates),
      subtitle: Text(
        state.hasError ? l10n.updateCheckFailed : l10n.updateLatest,
      ),
      trailing: const Icon(Icons.refresh),
      onTap: () => ref.invalidate(availableUpdateProvider),
    );
  }
}
