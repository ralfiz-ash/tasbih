import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/storage_exception.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../dhikr_providers.dart';
import '../../domain/counting_style.dart';
import '../../domain/dhikr_counter.dart';
import '../dhikr_view_providers.dart';

enum CountingOption { edit, reset, delete }

/// Shows the counting style and the actions for [counter]. Every choice
/// closes the sheet: a style is saved, an action is returned.
Future<CountingOption?> showCountingOptions(
  BuildContext context,
  DhikrCounter counter,
) => showModalBottomSheet<CountingOption>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _OptionsSheet(counter: counter),
);

class _OptionsSheet extends ConsumerWidget {
  const _OptionsSheet({required this.counter});

  final DhikrCounter counter;

  Future<void> _saveStyle(
    BuildContext context,
    WidgetRef ref,
    CountingStyle style,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).saveFailed;
    final repository = ref.read(countingStyleRepositoryProvider);
    Navigator.of(context).pop();
    try {
      await repository.save(style);
    } on StorageException {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final selected = ref.watch(countingStyleProvider).value;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: AppDimensions.spaceM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.spaceL,
              ),
              child: Text(
                l10n.countingStyle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceS),
            for (final (style, label, icon) in [
              (CountingStyle.ring, l10n.styleRing, Icons.donut_large),
              (CountingStyle.swipe, l10n.styleSwipe, Icons.open_with),
              (CountingStyle.slide, l10n.styleSlide, Icons.arrow_forward),
              (CountingStyle.beads, l10n.styleBeads, Icons.blur_circular),
              (CountingStyle.surface, l10n.styleSurface, Icons.touch_app),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                selected: style == selected,
                trailing: style == selected ? const Icon(Icons.check) : null,
                onTap: () => _saveStyle(context, ref, style),
              ),
            const Divider(),
            for (final (option, label, icon) in [
              (CountingOption.edit, l10n.edit, Icons.edit_outlined),
              if (counter.totalCount > 0)
                (CountingOption.reset, l10n.reset, Icons.restart_alt),
              (CountingOption.delete, l10n.delete, Icons.delete_outline),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                iconColor: option == CountingOption.delete
                    ? theme.colorScheme.error
                    : null,
                textColor: option == CountingOption.delete
                    ? theme.colorScheme.error
                    : null,
                onTap: () => Navigator.of(context).pop(option),
              ),
          ],
        ),
      ),
    );
  }
}
