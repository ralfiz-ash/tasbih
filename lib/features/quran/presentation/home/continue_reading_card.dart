import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../../../core/widgets/whole_words_text.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../ayah_label.dart';
import '../../domain/ayah_ref.dart';
import '../../domain/quran_content.dart';

/// Opens the reader where the user stopped, or at the beginning.
class ContinueReadingCard extends StatelessWidget {
  const ContinueReadingCard({
    required this.content,
    required this.lastRead,
    super.key,
  });

  final QuranContent content;
  final AyahRef? lastRead;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final muted = colors.onHero.withValues(alpha: 0.72);
    final last = switch (lastRead) {
      final place? when content.contains(place) => place,
      _ => null,
    };
    final place = last ?? const AyahRef(1, 1);
    final index = content.indexOf(place);
    final surah = content.surah(place.surah);

    return Material(
      color: colors.hero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        side: BorderSide(color: colors.heroEdge, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.reader(place)),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      last == null ? l10n.quranStart : l10n.quranContinue,
                      style: text.labelLarge?.copyWith(
                        color: colors.progressStart,
                      ),
                    ),
                    const SizedBox(height: 4),
                    WholeWordsText(
                      last == null
                          ? surahName(context, surah)
                          : ayahLabel(context, content, place),
                      style: text.titleLarge?.copyWith(
                        color: colors.onHero,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      last == null
                          ? l10n.quranStartHint
                          : l10n.quranPlaceLine(
                              l10n.quranPage(
                                l10n.countOfGoal(
                                  formatCount(context, content.pageOf(index)),
                                  formatCount(context, content.pageCount),
                                ),
                              ),
                              l10n.quranJuz(
                                formatCount(context, content.juzOf(index)),
                              ),
                            ),
                      style: text.bodyMedium?.copyWith(color: muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.spaceS),
              // Decoration beside the Latin name, so not read out again.
              if (Localizations.localeOf(context).languageCode != 'ar')
                ExcludeSemantics(
                  child: MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.2,
                    child: Text(
                      surah.arabicName,
                      style: quranTextStyle.copyWith(
                        fontSize: 26,
                        height: 2,
                        color: colors.onHero,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
