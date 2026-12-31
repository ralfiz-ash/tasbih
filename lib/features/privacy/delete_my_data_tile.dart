import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/error/storage_exception.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../l10n/generated/app_localizations.dart';
import 'privacy_providers.dart';

/// Deletes all data of the user after a confirmation. The router then shows the
/// first start, because there is no name any more.
class DeleteMyDataTile extends ConsumerWidget {
  const DeleteMyDataTile({super.key});

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final repository = ref.read(userDataRepositoryProvider);
    final confirmed = await confirmAction(
      context,
      title: l10n.deleteMyDataTitle,
      message: l10n.deleteMyDataMessage,
      action: l10n.deleteMyDataAction,
      destructive: true,
    );
    if (!confirmed) return;
    var message = l10n.deleteMyDataDone;
    try {
      await repository.deleteAll();
    } on StorageException {
      message = l10n.deleteMyDataFailed;
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final error = Theme.of(context).colorScheme.error;

    return ListTile(
      leading: Icon(Icons.delete_forever_outlined, color: error),
      title: Text(l10n.deleteMyData, style: TextStyle(color: error)),
      subtitle: Text(l10n.deleteMyDataHint),
      onTap: () => unawaited(_delete(context, ref)),
    );
  }
}
