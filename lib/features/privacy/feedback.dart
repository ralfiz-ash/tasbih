import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../app_update/app_update_providers.dart';
import 'privacy_providers.dart';

/// Where users send feedback and questions about their privacy.
const feedbackEmail = 'ashiqpp78@gmail.com';

/// Opens a new email to [feedbackEmail]. Nothing is sent until the user does.
Future<void> writeFeedback(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final version = ref.read(appVersionProvider).value ?? '';
  final subject = Uri.encodeComponent(l10n.feedbackSubject(version).trim());
  final opened = await ref.read(openLinkProvider)(
    // Uri's own queryParameters would write spaces as +, which email apps show.
    Uri(scheme: 'mailto', path: feedbackEmail, query: 'subject=$subject'),
  );
  if (!opened) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.feedbackFailed(feedbackEmail))),
    );
  }
}
