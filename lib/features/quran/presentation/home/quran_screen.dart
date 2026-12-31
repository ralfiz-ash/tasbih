import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/storage_exception.dart';
import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../core/widgets/round_icon_button.dart';
import '../../../../core/widgets/search_field.dart';
import '../../../../core/widgets/status_message.dart';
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
  String _query = '';
  _List _list = _List.surahs;

  /// Removes a bookmark and offers to bring it back, because one tap is enough.
  Future<void> _removeBookmark(AyahRef place) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final repository = ref.read(quranBookmarkRepositoryProvider);
    final removed = await tryToSave(
      context,
      () => repository.setBookmarked(place, bookmarked: false),
    );
    if (!removed) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.quranBookmarkRemoved),
          persist: false,
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () async {
              try {
                await repository.setBookmarked(place, bookmarked: true);
              } on StorageException {
                messenger.showSnackBar(
                  SnackBar(content: Text(l10n.saveFailed)),
                );
              }
            },
          ),
        ),
      );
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
                SearchField(
                  hint: l10n.quranSearch,
                  onChanged: (query) => setState(() => _query = query),
                ),
              ],
              const SizedBox(height: AppDimensions.spaceS),
              if (rows.count == 0)
                StatusMessage(
                  icon: _list == _List.bookmarks
                      ? Icons.bookmark_border
                      : Icons.search_off,
                  title: _list == _List.bookmarks
                      ? l10n.quranNoBookmarks
                      : l10n.quranNoResults,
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
              itemCount: rows.count,
              itemBuilder: (context, index) => rows.build(index),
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

  /// The rows of the selected list, built only when they are scrolled into view.
  ({int count, Widget Function(int index) build}) _rows(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = widget.content;

    switch (_list) {
      case _List.surahs:
        final surahs = searchSurahs(content.surahs, _query).toList();
        return (
          count: surahs.length,
          build: (index) {
            final surah = surahs[index];
            return QuranListTile(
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
            );
          },
        );
      case _List.juzs:
        return (
          count: content.juzCount,
          build: (index) {
            final juz = index + 1;
            final start = content.refAt(content.firstOfJuz(juz));
            return QuranListTile(
              number: juz,
              title: l10n.quranJuz(formatCount(context, juz)),
              subtitle: ayahLabel(context, content, start),
              arabicName: content.surah(start.surah).arabicName,
              onTap: () => _open(start),
            );
          },
        );
      case _List.bookmarks:
        final places = widget.bookmarks.where(content.contains).toList();
        return (
          count: places.length,
          build: (index) {
            final place = places[index];
            final position = content.indexOf(place);
            return QuranListTile(
              title: ayahLabel(context, content, place),
              subtitle: l10n.quranPlaceLine(
                l10n.quranPage(formatCount(context, content.pageOf(position))),
                l10n.quranJuz(formatCount(context, content.juzOf(position))),
              ),
              arabicName: content.surah(place.surah).arabicName,
              onTap: () => _open(place),
              trailing: IconButton(
                onPressed: () => _removeBookmark(place),
                tooltip: l10n.quranRemoveBookmark,
                icon: const Icon(Icons.bookmark_remove_outlined),
              ),
            );
          },
        );
    }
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
