import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/quantity_format.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/widgets/storage_action.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../quran/ayah_label.dart';
import '../../quran/domain/quran_content.dart';
import '../domain/khatm_journey.dart';
import '../domain/khatm_overview.dart';
import '../domain/khatm_plan.dart';
import '../domain/record_khatm_reading.dart';
import '../khatm_providers.dart';

/// Changes a journey that is not completed.
class KhatmMenu extends ConsumerWidget {
  const KhatmMenu({required this.khatm, required this.content, super.key});

  final KhatmOverview khatm;
  final QuranContent content;

  Future<void> _complete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed =
        khatm.plan.isFinished ||
        await _confirm(
          context,
          title: l10n.khatmCompleteTitle,
          message: l10n.khatmCompleteMessage(
            formatPages(context, khatm.plan.pagesLeft),
          ),
          action: l10n.khatmComplete,
        );
    if (!confirmed || !context.mounted) return;
    await tryToSave(context, () async {
      final result = await ref
          .read(recordKhatmReadingProvider)
          .complete(
            journey: khatm.journey,
            content: content,
            today: ref.read(currentDateProvider),
          );
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            result == RecordReadingResult.completed
                ? l10n.khatmCompletedMessage
                : l10n.khatmNotActive,
          ),
        ),
      );
    });
  }

  Future<void> _undo(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final latest = khatm.readings.last;
    final confirmed = await _confirm(
      context,
      title: l10n.khatmUndoTitle,
      message: l10n.khatmUndoMessage(
        ayahLabel(context, content, latest.from),
        ayahLabel(context, content, latest.to),
      ),
      action: l10n.undo,
    );
    if (!confirmed || !context.mounted) return;
    await tryToSave(
      context,
      () => ref
          .read(khatmReadingRecordRepositoryProvider)
          .removeLatest(khatm.journey.id),
    );
  }

  static Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String action,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        scrollable: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final journey = khatm.journey;
    final active = journey.status == KhatmStatus.active;

    return PopupMenuButton<void>(
      tooltip: l10n.options,
      icon: const Icon(Icons.more_horiz, size: 20),
      style: IconButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      itemBuilder: (_) => [
        PopupMenuItem(
          onTap: () => context.push(AppRoutes.editKhatm(journey.id)),
          child: Text(l10n.khatmEdit),
        ),
        if (active)
          PopupMenuItem(
            onTap: () => tryToSave(
              context,
              () => ref.read(manageKhatmJourneysProvider).pause(journey),
            ),
            child: Text(l10n.khatmPause),
          ),
        if (khatm.readings.isNotEmpty)
          PopupMenuItem(
            onTap: () => _undo(context, ref),
            child: Text(l10n.khatmUndo),
          ),
        if (active && khatm.plan.pace != KhatmPace.notStarted)
          PopupMenuItem(
            onTap: () => _complete(context, ref),
            child: Text(l10n.khatmComplete),
          ),
      ],
    );
  }
}
