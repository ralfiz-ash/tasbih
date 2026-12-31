import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/settings/app_settings_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/hero_header.dart';
import '../../../../core/widgets/search_field.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'flip_date.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({required this.onSearch, super.key});

  final ValueChanged<String> onSearch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final text = Theme.of(context).textTheme;
    final name = ref.watch(
      appSettingsProvider.select((s) => s.value?.userName ?? ''),
    );

    return HeroHeader(
      overlapping: SearchField(
        hint: l10n.searchDhikr,
        onChanged: onSearch,
        elevation: 6,
        shadowColor: colors.shadow,
      ),
      // One line of text and the field's vertical padding.
      overlappingHeight: MediaQuery.textScalerOf(context).scale(24) + 26,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.spaceL,
          AppDimensions.spaceS,
          AppDimensions.spaceL,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.greetingName(name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleLarge?.copyWith(
                          color: colors.onHero,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        l10n.greetingSalam,
                        style: text.bodyMedium?.copyWith(
                          color: colors.onHero.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                const _SettingsButton(),
              ],
            ),
            const FlipDate(),
          ],
        ),
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton();

  @override
  Widget build(BuildContext context) {
    final color = AppColors.of(context).onHero;

    return InkWell(
      onTap: () => context.push(AppRoutes.settings),
      borderRadius: BorderRadius.circular(AppDimensions.radiusField),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceS),
        // Leaves space for the greeting on a small phone.
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 2,
          child: Column(
            children: [
              Icon(Icons.settings_outlined, color: color, size: 20),
              const SizedBox(height: 2),
              Text(
                AppLocalizations.of(context).navSettings,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
