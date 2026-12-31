import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/error/storage_exception.dart';
import '../../core/preferences/app_preferences_provider.dart';
import '../../core/time/clock.dart';
import '../../l10n/generated/app_localizations.dart';
import 'app_update_providers.dart';
import 'domain/app_update.dart';

/// Tells the user about a new version, once for each version.
///
/// Asks the store when the app starts, and when it is opened again after a day.
/// Without an answer nothing is shown: the app works the same offline.
class AppUpdatePrompt extends ConsumerStatefulWidget {
  const AppUpdatePrompt({required this.child, super.key});

  static const offeredKey = 'app.update_offered';

  final Widget child;

  @override
  ConsumerState<AppUpdatePrompt> createState() => _AppUpdatePromptState();
}

class _AppUpdatePromptState extends ConsumerState<AppUpdatePrompt> {
  static const _interval = Duration(days: 1);

  late final AppLifecycleListener _lifecycle;
  late DateTime _checkedAt;
  bool _offering = false;

  @override
  void initState() {
    super.initState();
    _checkedAt = ref.read(clockProvider)();
    _lifecycle = AppLifecycleListener(onResume: _checkAgain);
    ref.listenManual(availableUpdateProvider, (_, next) {
      // While the store is asked again, the previous answer is still there.
      if (next case AsyncData(value: final update?, isLoading: false)) {
        unawaited(_offer(update));
      }
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _checkAgain() {
    final now = ref.read(clockProvider)();
    if (now.difference(_checkedAt).abs() < _interval) return;
    _checkedAt = now;
    ref.invalidate(availableUpdateProvider);
  }

  Future<void> _offer(AppUpdate update) async {
    if (_offering) return;
    _offering = true;
    try {
      final preferences = ref.read(appPreferencesRepositoryProvider);
      final offered = await preferences.get(AppUpdatePrompt.offeredKey);
      if (offered?.value == update.id || !mounted) return;
      // Counting and reading are not interrupted. The next check asks.
      if (ModalRoute.of(context)?.isCurrent == false) return;
      final accepted = await _ask();
      await preferences.setAll({AppUpdatePrompt.offeredKey: update.id});
      if (accepted && mounted) await startAppUpdate(context, ref, update);
    } on StorageException catch (error) {
      debugPrint('Could not remember the offered update: $error');
    } finally {
      _offering = false;
    }
  }

  Future<bool> _ask() async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l10n.updateAvailable),
          content: Text(l10n.updateMessage),
          scrollable: true,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.updateLater),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.updateNow),
            ),
          ],
        );
      },
    );
    return accepted ?? false;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Starts [update] and says so if neither it nor the store could be opened.
Future<void> startAppUpdate(
  BuildContext context,
  WidgetRef ref,
  AppUpdate update,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context).updateFailed;
  var started = false;
  try {
    started = await ref.read(appUpdateRepositoryProvider).start(update);
  } on PlatformException {
    // Reported below, like a refusal.
  }
  if (!started) messenger.showSnackBar(SnackBar(content: Text(message)));
}
