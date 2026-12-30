import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../error/storage_exception.dart';

/// Runs [action] and shows a message when it cannot be saved. Returns whether it
/// succeeded.
Future<bool> tryToSave(
  BuildContext context,
  Future<void> Function() action,
) async {
  // Read first, because the widget may be gone when the action fails.
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context).saveFailed;
  try {
    await action();
    return true;
  } on StorageException {
    messenger.showSnackBar(SnackBar(content: Text(message)));
    return false;
  }
}
