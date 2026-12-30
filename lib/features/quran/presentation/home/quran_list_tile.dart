import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';

/// A surah, juz or bookmark in the lists of the Quran home.
class QuranListTile extends StatelessWidget {
  const QuranListTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.number,
    this.meaning,
    this.arabicName,
    this.trailing,
    super.key,
  });

  final int? number;
  final String title;
  final String subtitle;

  /// English meaning and Arabic name, which an Arabic interface leaves out.
  final String? meaning;
  final String? arabicName;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final number = this.number;
    final meaning = isArabic ? null : this.meaning;
    final arabicName = isArabic ? null : this.arabicName;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceM,
            vertical: 10,
          ),
          child: Row(
            children: [
              if (number == null)
                Icon(Icons.bookmark, color: scheme.primary)
              else
                Container(
                  width: 38,
                  height: 38,
                  padding: const EdgeInsets.all(6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      formatCount(context, number),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: AppDimensions.spaceM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (meaning != null) Text(meaning, style: muted),
                    Text(subtitle, style: muted),
                  ],
                ),
              ),
              if (arabicName != null)
                Flexible(
                  flex: 0,
                  child: MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.2,
                    child: Text(
                      arabicName,
                      style: quranTextStyle.copyWith(
                        fontSize: 20,
                        height: 2,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
