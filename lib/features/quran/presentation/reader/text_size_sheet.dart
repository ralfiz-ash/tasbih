import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/storage_action.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/quran_text_size.dart';
import '../../quran_providers.dart';

/// Changes the size of the Quran text. The page above shows each change at once.
Future<void> showTextSizeSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      // Leaves the page readable while its size changes.
      barrierColor: Colors.transparent,
      elevation: 12,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const _TextSizeSheet(),
    );

class _TextSizeSheet extends ConsumerWidget {
  const _TextSizeSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final size = ref.watch(quranTextSizeProvider).value ?? QuranTextSize.medium;

    VoidCallback? select(QuranTextSize? choice) => choice == null
        ? null
        : () => tryToSave(
            context,
            () => ref.read(quranTextSizeRepositoryProvider).save(choice),
          );

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.spaceL,
          0,
          AppDimensions.spaceL,
          AppDimensions.spaceM,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.quranTextSize,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppDimensions.spaceS),
            Row(
              children: [
                IconButton(
                  onPressed: select(size.smaller),
                  tooltip: l10n.quranTextSmaller,
                  icon: const Icon(Icons.text_decrease),
                ),
                Expanded(
                  child: Slider(
                    value: size.index.toDouble(),
                    max: QuranTextSize.values.length - 1,
                    divisions: QuranTextSize.values.length - 1,
                    semanticFormatterCallback: (value) => l10n.countOfGoal(
                      formatCount(context, value.round() + 1),
                      formatCount(context, QuranTextSize.values.length),
                    ),
                    onChanged: (value) {
                      final choice = QuranTextSize.values[value.round()];
                      if (choice != size) select(choice)!();
                    },
                  ),
                ),
                IconButton(
                  onPressed: select(size.larger),
                  tooltip: l10n.quranTextLarger,
                  icon: const Icon(Icons.text_increase),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
