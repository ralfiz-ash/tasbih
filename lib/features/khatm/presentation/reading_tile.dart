import 'package:material_ui/material_ui.dart';

import '../../../core/localization/date_format.dart';
import '../../../core/localization/number_format.dart';
import '../../../core/localization/quantity_format.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../quran/ayah_label.dart';
import '../../quran/domain/quran_content.dart';
import '../domain/khatm_reading_entry.dart';

/// One recorded reading: its range, size and date.
class ReadingTile extends StatelessWidget {
  const ReadingTile({
    required this.entry,
    required this.content,
    this.journeyTitle,
    this.showDate = true,
    super.key,
  });

  final KhatmReadingEntry entry;
  final QuranContent content;
  final String? journeyTitle;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (from, to) = (entry.from, entry.to);
    // The surah is named once when the reading stays inside it.
    final range = from == to
        ? ayahLabel(context, content, from)
        : l10n.khatmRange(
            ayahLabel(context, content, from),
            from.surah == to.surah
                ? formatCount(context, to.ayah)
                : ayahLabel(context, content, to),
          );
    final amount = l10n.quranPlaceLine(
      formatPages(context, entry.pages),
      formatAyahs(context, entry.ayahs),
    );
    final title = journeyTitle;

    return ListTile(
      leading: const Icon(Icons.menu_book_outlined),
      title: Text(range),
      subtitle: Text(
        [
          if (showDate) formatDate(context, entry.date),
          amount,
          ?title,
        ].join('\n'),
      ),
    );
  }
}
