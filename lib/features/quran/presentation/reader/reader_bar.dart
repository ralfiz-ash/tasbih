import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// The current ayah with everything that can be done with it.
class ReaderBar extends StatelessWidget {
  const ReaderBar({
    required this.label,
    required this.bookmarked,
    required this.onChoose,
    required this.onPrevious,
    required this.onNext,
    required this.onBookmark,
    required this.onRecord,
    super.key,
  });

  final String label;
  final bool bookmarked;
  final VoidCallback onChoose;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback onBookmark;

  /// Null when no active khatm journey can move on to this ayah.
  final VoidCallback? onRecord;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = AppColors.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.spaceM,
        4,
        AppDimensions.spaceM,
        AppDimensions.spaceS,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Material(
          color: theme.colorScheme.surface,
          elevation: 3,
          shadowColor: colors.shadow,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                // Up and down, because left and right would mean opposite things
                // in the Quran and in a left-to-right interface.
                IconButton(
                  onPressed: onPrevious,
                  tooltip: l10n.quranPreviousAyah,
                  icon: const Icon(Icons.keyboard_arrow_up),
                ),
                IconButton(
                  onPressed: onNext,
                  tooltip: l10n.quranNextAyah,
                  icon: const Icon(Icons.keyboard_arrow_down),
                ),
                Expanded(
                  child: InkWell(
                    onTap: onChoose,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: MediaQuery.withClampedTextScaling(
                        maxScaleFactor: 1.4,
                        child: Text(
                          label,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onBookmark,
                  tooltip: bookmarked
                      ? l10n.quranRemoveBookmark
                      : l10n.quranAddBookmark,
                  color: bookmarked ? colors.progressEnd : null,
                  icon: Icon(
                    bookmarked ? Icons.bookmark : Icons.bookmark_border,
                  ),
                ),
                if (onRecord != null)
                  IconButton(
                    onPressed: onRecord,
                    tooltip: l10n.quranMarkRead,
                    color: theme.colorScheme.primary,
                    icon: const Icon(Icons.task_alt),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
