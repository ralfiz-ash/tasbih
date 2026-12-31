import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../feedback.dart';

/// The parts of the privacy policy. `docs/privacy-policy.html` is the same text
/// for the stores; a test compares the two.
List<({String title, String text})> privacyPolicy(AppLocalizations l10n) => [
  (title: l10n.privacyDeviceTitle, text: l10n.privacyDevice),
  (title: l10n.privacyNoTrackingTitle, text: l10n.privacyNoTracking),
  (title: l10n.privacyInternetTitle, text: l10n.privacyInternet),
  (title: l10n.privacyBackupTitle, text: l10n.privacyBackup),
  (title: l10n.privacyFeedbackTitle, text: l10n.privacyFeedback),
  (title: l10n.privacyDeleteTitle, text: l10n.privacyDelete),
  (title: l10n.privacyChildrenTitle, text: l10n.privacyChildren),
  (title: l10n.privacyChangesTitle, text: l10n.privacyChanges),
];

class PrivacyPolicyScreen extends ConsumerWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context).textTheme;

    return SubPage(
      title: l10n.privacyPolicy,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxContentWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.all(AppDimensions.spaceM),
            children: [
              Text(l10n.privacyIntro, style: theme.bodyLarge),
              const SizedBox(height: AppDimensions.spaceS),
              Text(l10n.privacyDate, style: theme.bodySmall),
              for (final (:title, :text) in privacyPolicy(l10n)) ...[
                const SizedBox(height: AppDimensions.spaceL),
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: theme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceS),
                Text(text, style: theme.bodyMedium),
              ],
              const SizedBox(height: AppDimensions.spaceL),
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: const Icon(Icons.mail_outline),
                  title: Text(l10n.privacyContact),
                  subtitle: const Text(feedbackEmail),
                  onTap: () => unawaited(writeFeedback(context, ref)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
