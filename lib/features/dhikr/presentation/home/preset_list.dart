import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/storage_exception.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../dhikr_providers.dart';
import '../../domain/dhikr_preset.dart';
import '../../domain/save_dhikr_counter.dart';
import '../dhikr_view_providers.dart';

/// Shown while there are no counters: predefined dhikr to add with one tap.
class EmptyCounters extends ConsumerWidget {
  const EmptyCounters({required this.onNew, super.key});

  final VoidCallback onNew;

  Future<void> _add(
    BuildContext context,
    WidgetRef ref,
    DhikrPreset preset,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).saveFailed;
    try {
      // A second tap before the list appears is rejected as a duplicate name.
      await ref.read(saveDhikrCounterProvider)(
        DhikrCounterDraft(
          name: preset.name,
          arabicText: preset.arabicText,
          transliteration: preset.transliteration,
          meaning: preset.meaning,
        ),
      );
    } on StorageException {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final presets = ref.watch(dhikrPresetsProvider).value ?? const [];

    return Column(
      children: [
        Icon(Icons.blur_circular, size: 56, color: theme.colorScheme.primary),
        const SizedBox(height: AppDimensions.spaceS),
        Text(
          l10n.emptyTitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.emptyMessage,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceM),
        FilledButton.icon(
          onPressed: onNew,
          icon: const Icon(Icons.add),
          label: Text(l10n.newDhikr),
        ),
        const SizedBox(height: AppDimensions.spaceM),
        for (final preset in presets)
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.spaceS),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                title: Text(preset.name),
                // Aligned like the name, whatever the app's direction.
                subtitle: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    preset.arabicText,
                    textDirection: TextDirection.rtl,
                    style: arabicTextStyle(theme.textTheme.titleLarge),
                  ),
                ),
                trailing: IconButton(
                  onPressed: () => _add(context, ref, preset),
                  tooltip: l10n.addPreset(preset.name),
                  icon: const Icon(Icons.add_circle_outline),
                ),
                onTap: () => _add(context, ref, preset),
              ),
            ),
          ),
      ],
    );
  }
}
