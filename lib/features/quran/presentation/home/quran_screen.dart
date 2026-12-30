import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../core/widgets/round_icon_button.dart';
import '../../../../core/widgets/storage_action.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../khatm/khatm_card.dart';
import '../../ayah_label.dart';
import '../../domain/ayah_ref.dart';
import '../../domain/quran_content.dart';
import '../../domain/surah_search.dart';
import '../../quran_providers.dart';
import 'continue_reading_card.dart';
import 'quran_list_tile.dart';

class QuranScreen extends ConsumerWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navQuran),
        actions: [
          RoundIconButton(
            icon: Icons.info_outline,
            tooltip: l10n.quranSource,
            onPressed: () => context.push(AppRoutes.quranSource),
          ),
          const SizedBox(width: AppDimensions.spaceS),
        ],
      ),
      body: switch ((
        ref.watch(quranContentProvider),
        ref.watch(lastReadProvider),
        ref.watch(quranBookmarksProvider),
      )) {
        (
          AsyncValue(value: final content?),
          AsyncValue(hasValue: true, value: final lastRead),
          AsyncValue(value: final bookmarks?),
        ) =>
          _Home(content: content, lastRead: lastRead, bookmarks: bookmarks),
        (AsyncValue(hasError: true), _, _) ||
        (_, AsyncValue(hasError: true), _) ||
        (_, _, AsyncValue(hasError: true)) => LoadError(
          onRetry: () => ref
            ..invalidate(quranContentProvider)
            ..invalidate(lastReadProvider)
            ..invalidate(quranBookmarksProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

enum _List { surahs, juzs, bookmarks }

class _Home extends ConsumerStatefulWidget {
  const _Home({
    required this.content,
    required this.lastRead,
    required this.bookmarks,
  });

  final QuranContent content;
  final AyahRef? lastRead;
  final List<AyahRef> bookmarks;

  @override
  ConsumerState<_Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<_Home> {
  final _search = TextEditingController();
  _List _list = _List.surahs;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(AyahRef place) => context.push(AppRoutes.reader(place));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rows = _rows(context);

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        _Padded(
          sliver: SliverList.list(
            children: [
              ContinueReadingCard(
                content: widget.content,
                lastRead: widget.lastRead,
              ),
              const SizedBox(height: AppDimensions.spaceM),
              const KhatmCard(),
              const SizedBox(height: AppDimensions.spaceM),
              SegmentedButton<_List>(
                showSelectedIcon: false,
                segments: [
                  for (final (list, label) in [
                    (_List.surahs, l10n.quranSurahs),
                    (_List.juzs, l10n.quranJuzs),
                    (_List.bookmarks, l10n.quranBookmarks),
                  ])
                    ButtonSegment(
                      value: list,
                      // Three labels must fit beside each other.
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(label),
                      ),
                    ),
                ],
                selected: {_list},
                onSelectionChanged: (value) =>
                    setState(() => _list = value.single),
              ),
              if (_list == _List.surahs) ...[
                const SizedBox(height: AppDimensions.spaceM),
                TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l10n.quranSearch,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () => setState(_search.clear),
                            tooltip: l10n.clearSearch,
                            icon: const Icon(Icons.close),
                          ),
                  ),
                ),
              ],
              const SizedBox(height: AppDimensions.spaceS),
              if (rows.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.spaceL),
                  child: Text(
                    _list == _List.bookmarks
                        ? l10n.quranNoBookmarks
                        : l10n.quranNoResults,
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
        _Padded(
          sliver: DecoratedSliver(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            ),
            sliver: SliverList.builder(
              itemCount: rows.length,
              itemBuilder: (context, index) => rows[index],
            ),
          ),
        ),
        // Leaves room for the floating navigation bar.
        SliverPadding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom + AppDimensions.spaceM,
          ),
        ),
      ],
    );
  }

  List<Widget> _rows(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = widget.content;

    return switch (_list) {
      _List.surahs => [
        for (final surah in searchSurahs(content.surahs, _search.text))
          QuranListTile(
            number: surah.number,
            title: surahName(context, surah),
            subtitle: l10n.quranPlaceLine(
              surah.revelation == RevelationPlace.meccan
                  ? l10n.quranMeccan
                  : l10n.quranMedinan,
              l10n.ayahUnit(
                surah.ayahCount,
                formatCount(context, surah.ayahCount),
              ),
            ),
            meaning: surah.englishName,
            arabicName: surah.arabicName,
            onTap: () => _open(AyahRef(surah.number, 1)),
          ),
      ],
      _List.juzs => [
        for (var juz = 1; juz <= content.juzCount; juz++)
          if (content.refAt(content.firstOfJuz(juz)) case final start)
            QuranListTile(
              number: juz,
              title: l10n.quranJuz(formatCount(context, juz)),
              subtitle: ayahLabel(context, content, start),
              arabicName: content.surah(start.surah).arabicName,
              onTap: () => _open(start),
            ),
      ],
      _List.bookmarks => [
        for (final place in widget.bookmarks)
          if (content.contains(place))
            QuranListTile(
              title: ayahLabel(context, content, place),
              subtitle: l10n.quranPage(
                formatCount(context, content.pageOf(content.indexOf(place))),
              ),
              onTap: () => _open(place),
              trailing: IconButton(
                onPressed: () => tryToSave(
                  context,
                  () => ref
                      .read(quranBookmarkRepositoryProvider)
                      .setBookmarked(place, bookmarked: false),
                ),
                tooltip: l10n.quranRemoveBookmark,
                icon: const Icon(Icons.bookmark_remove_outlined),
              ),
            ),
      ],
    };
  }
}

/// Keeps content readable on wide screens.
class _Padded extends StatelessWidget {
  const _Padded({required this.sliver});

  final Widget sliver;

  @override
  Widget build(BuildContext context) {
    final free =
        MediaQuery.sizeOf(context).width - AppDimensions.maxContentWidth;

    return SliverPadding(
      padding: EdgeInsets.symmetric(
        horizontal: max(AppDimensions.spaceM, free / 2),
      ),
      sliver: sliver,
    );
  }
}
