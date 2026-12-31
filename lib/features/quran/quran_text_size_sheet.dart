import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/localization/number_format.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/arabic_text_style.dart';
import '../../core/widgets/storage_action.dart';
import '../../l10n/generated/app_localizations.dart';
import 'domain/quran_text_size.dart';
import 'quran_providers.dart';

/// Changes the size of the Quran text. In the reader, the page above shows each
/// change at once; elsewhere, [preview] adds a surah name in the script of the Quran.
Future<void> showQuranTextSizeSheet(
  BuildContext context, {
  bool preview = false,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  // Leaves the page readable while its size changes.
  barrierColor: preview ? null : Colors.transparent,
  elevation: 12,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _TextSizeSheet(preview: preview),
);

/// Such as `138%`, compared with the size at the start.
String quranTextSizeLabel(BuildContext context, QuranTextSize size) =>
    AppLocalizations.of(context)
        .percentValue(formatCount(context, size.percent));

class _TextSizeSheet extends ConsumerWidget {
  const _TextSizeSheet({required this.preview});

  final bool preview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // The name of the first surah.
    final sample = preview
        ? ref.watch(quranContentProvider).value?.surah(1).arabicName
        : null;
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
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppDimensions.spaceM,
              children: [
                Text(
                  l10n.quranTextSize,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  quranTextSizeLabel(context, size),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            if (sample != null)
              // Always whole, with the buttons in view on a small screen.
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.35,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    sample,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: quranTextStyle.copyWith(
                      fontSize: size.fontSize,
                      height: 2,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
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
                    semanticFormatterCallback: (value) => quranTextSizeLabel(
                      context,
                      QuranTextSize.values[value.round()],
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
