import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/widgets/sub_page.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../domain/quran_content.dart';
import '../quran_providers.dart';

/// Names the source, edition and licence of the Quran text, as Tanzil requires.
class QuranSourceScreen extends ConsumerWidget {
  const QuranSourceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return SubPage(
      title: l10n.quranSource,
      body: switch (ref.watch(quranContentProvider)) {
        AsyncValue(:final value?) => _Source(edition: value.edition),
        AsyncValue(hasError: true) => LoadError(
          onRetry: () => ref.invalidate(quranContentProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Source extends StatelessWidget {
  const _Source({required this.edition});

  final QuranEdition edition;

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context)
        .quranSourceLinkFailed(edition.sourceUrl);
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(edition.sourceUrl),
        mode: LaunchMode.externalApplication,
      );
    } on PlatformException {
      // Reported below, like a refusal.
    }
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.maxContentWidth,
        ),
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          children: [
            Text(l10n.quranSourceIntro, style: theme.textTheme.bodyLarge),
            const SizedBox(height: AppDimensions.spaceM),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    title: Text(l10n.quranSourceEdition),
                    subtitle: Text('${edition.name}, ${edition.version}'),
                  ),
                  ListTile(
                    title: Text(l10n.quranSourceLicense),
                    subtitle: Text(edition.license),
                  ),
                  ListTile(
                    title: Text(l10n.quranSourcePages),
                    subtitle: Text(
                      l10n.quranSourcePagesValue(edition.pageLayout),
                    ),
                  ),
                  ListTile(
                    title: Text(l10n.quranSourceFont),
                    subtitle: const Text(
                      'Amiri Quran, SIL Open Font License 1.1',
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.open_in_new),
                    title: Text(l10n.quranSourceLink),
                    onTap: () => _open(context),
                  ),
                  ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(l10n.openSourceLicenses),
                    onTap: () => showLicensePage(
                      context: context,
                      applicationName: l10n.appTitle,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spaceL),
            Text(
              l10n.quranSourceNotice,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceS),
            // The original English notice, in every language.
            SelectableText(
              edition.notice,
              textDirection: TextDirection.ltr,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
