import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/storage_exception.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../dhikr_providers.dart';
import '../domain/dhikr_counter.dart';

/// The name to show for [counter].
String counterTitle(AppLocalizations l10n, DhikrCounter counter) =>
    counter.isUnnamed ? l10n.unnamedDhikr : counter.name;

/// Deletes [counter] with its history after the user has confirmed it.
///
/// [beforeDelete] can close a screen that shows the counter.
Future<void> confirmDelete(
  BuildContext context,
  DhikrCounter counter, {
  void Function(BuildContext context)? beforeDelete,
}) async {
  final l10n = AppLocalizations.of(context);
  final title = counterTitle(l10n, counter);
  final messenger = ScaffoldMessenger.of(context);
  // Read now, because the screen may be gone after the confirmation.
  final repository = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(dhikrCounterRepositoryProvider);

  final confirmed = await confirmAction(
    context,
    title: l10n.deleteTitle(title),
    message: l10n.deleteMessage,
    action: l10n.delete,
    destructive: true,
  );
  if (!confirmed) return;

  if (context.mounted) beforeDelete?.call(context);
  String message;
  try {
    await repository.delete(counter.id);
    message = l10n.deletedMessage(title);
  } on StorageException {
    message = l10n.saveFailed;
  }
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
