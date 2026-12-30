import '../../core/localization/number_format.dart';
import '../../core/settings/app_settings.dart';
import '../../core/time/local_date.dart';
import '../../l10n/generated/app_localizations.dart';
import '../dhikr/domain/dhikr_counter_overview.dart';
import '../khatm/domain/khatm_overview.dart';
import '../quran/domain/ayah_ref.dart';
import '../quran/domain/quran_content.dart';

/// Everything the home screen widgets show, as a copy of the database at one
/// moment. The user's name is not part of it.
///
/// Read by `WidgetStore.kt` and `WidgetStore.swift`; change the three together.
///
/// [content] may be null while there is neither a [lastRead] position nor a
/// [khatm].
Map<String, Object> homeWidgetSnapshot({
  required LocalDate date,
  required AppLocalizations l10n,
  required AppAppearance appearance,
  required List<DhikrCounterOverview> dhikr,
  QuranContent? content,
  AyahRef? lastRead,
  KhatmOverview? khatm,
}) {
  final language = l10n.localeName;
  return {
    'date': '$date',
    'language': language,
    'appearance': appearance.name,
    // Translated here, so the widgets always use the language of the app.
    'labels': {
      'today': l10n.today,
      'overall': l10n.overall,
      'count': l10n.homeWidgetCount,
      'empty': l10n.homeWidgetEmpty,
      'missing': l10n.homeWidgetMissing,
      // The widget fills in the numbers.
      'goal': l10n.countOfGoal('%1', '%2'),
    },
    'counters': [
      for (final DhikrCounterOverview(:counter, :todayCount) in dhikr)
        if (!counter.isUntouched)
          {
            'id': counter.id,
            'title': counter.isUnnamed ? l10n.unnamedDhikr : counter.name,
            'arabic': ?counter.arabicText,
            'total': counter.totalCount,
            'today': todayCount,
            'goal': ?counter.dailyProgressFor(todayCount)?.goal,
            'usedAt': counter.updatedAt.millisecondsSinceEpoch,
          },
    ],
    'reading': _reading(l10n, language, content, lastRead, khatm),
  };
}

Map<String, Object> _reading(
  AppLocalizations l10n,
  String language,
  QuranContent? content,
  AyahRef? lastRead,
  KhatmOverview? khatm,
) {
  final place =
      content != null && lastRead != null && content.contains(lastRead)
      ? lastRead
      : null;
  return {
    'title': place == null ? l10n.quranStart : l10n.quranContinue,
    if (place == null || content == null)
      'detail': l10n.quranStartHint
    else ...{
      'place': l10n.quranPlace(
        content.surah(place.surah).nameIn(language),
        formatCountIn(language, place.ayah),
      ),
      'detail': l10n.quranPlaceLine(
        l10n.quranPage(
          formatCountIn(language, content.pageOf(content.indexOf(place))),
        ),
        l10n.quranJuz(
          formatCountIn(language, content.juzOf(content.indexOf(place))),
        ),
      ),
    },
    if (khatm != null)
      'khatm': {
        'title': khatm.journey.title,
        'percent': khatm.plan.percent,
        'label': l10n.khatmPercentRead(
          l10n.percentValue(formatCountIn(language, khatm.plan.percent)),
        ),
      },
  };
}
