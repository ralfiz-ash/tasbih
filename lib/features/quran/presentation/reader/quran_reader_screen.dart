import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/device/screen_awake.dart';
import '../../../../core/error/storage_exception.dart';
import '../../../../core/localization/number_format.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/ayah_picker.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../core/widgets/round_icon_button.dart';
import '../../../../core/widgets/storage_action.dart';
import '../../../../core/widgets/sub_page.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../khatm/khatm_providers.dart';
import '../../ayah_label.dart';
import '../../domain/ayah_ref.dart';
import '../../domain/quran_content.dart';
import '../../domain/quran_text_size.dart';
import '../../quran_providers.dart';
import '../../quran_text_size_sheet.dart';
import 'quran_page.dart';
import 'reader_bar.dart';

/// Reads the Quran page by page, starting at [initial] or the first ayah.
class QuranReaderScreen extends ConsumerWidget {
  const QuranReaderScreen({this.initial, super.key});

  final AyahRef? initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textSize = ref.watch(quranTextSizeProvider);
    return switch (ref.watch(quranContentProvider)) {
      // Waits for the saved text size, to avoid showing another first.
      AsyncValue(:final value?) when textSize.hasValue || textSize.hasError =>
        _Reader(
          content: value,
          textSize: textSize.value ?? QuranTextSize.medium,
          initial: switch (initial) {
            final place? when value.contains(place) => value.indexOf(place),
            _ => 0,
          },
        ),
      AsyncValue(hasError: true) => SubPage(
        body: LoadError(onRetry: () => ref.invalidate(quranContentProvider)),
      ),
      _ => const SubPage(body: Center(child: CircularProgressIndicator())),
    };
  }
}

class _Reader extends ConsumerStatefulWidget {
  const _Reader({
    required this.content,
    required this.textSize,
    required this.initial,
  });

  final QuranContent content;
  final QuranTextSize textSize;
  final int initial;

  @override
  ConsumerState<_Reader> createState() => _ReaderState();
}

class _ReaderState extends ConsumerState<_Reader> {
  /// Index of the ayah that the bar below the page refers to.
  late int _current = widget.initial;

  /// Highlighted only when the user chose the ayah, not after turning a page.
  late bool _highlighted =
      _current != _content.firstOfPage(_content.pageOf(_current));

  late final _pages = PageController(
    initialPage: _content.pageOf(_current) - 1,
  );
  late final _setScreenAwake = ref.read(setScreenAwakeProvider);

  QuranContent get _content => widget.content;

  @override
  void initState() {
    super.initState();
    unawaited(_setScreenAwake(awake: true));
    unawaited(_savePosition());
  }

  @override
  void dispose() {
    unawaited(_setScreenAwake(awake: false));
    _pages.dispose();
    super.dispose();
  }

  /// Remembers where the user is. This never changes a khatm journey.
  Future<void> _savePosition() async {
    try {
      await ref
          .read(readingPositionRepositoryProvider)
          .save(_content.refAt(_current));
    } on StorageException catch (error) {
      // Reading goes on; the next page saves again.
      debugPrint('Could not save the reading position: $error');
    }
  }

  void _goTo(int index) {
    final page = _content.pageOf(index);
    final shown = _content.pageOf(_current);
    setState(() {
      _current = index;
      _highlighted = true;
    });
    unawaited(_savePosition());
    if (page == shown) return;
    if ((page - shown).abs() == 1) {
      unawaited(
        _pages.animateToPage(
          page - 1,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        ),
      );
    } else {
      _pages.jumpToPage(page - 1);
    }
  }

  void _onPageChanged(int page) {
    // Already there after _goTo.
    if (_content.pageOf(_current) == page) return;
    setState(() {
      _current = _content.firstOfPage(page);
      _highlighted = false;
    });
    unawaited(_savePosition());
  }

  Future<void> _choose() async {
    final chosen = await showModalBottomSheet<AyahRef>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) =>
          _GoToSheet(content: _content, initial: _content.refAt(_current)),
    );
    if (chosen != null && mounted) _goTo(_content.indexOf(chosen));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final place = _content.refAt(_current);
    final bookmarks = {
      for (final ref in ref.watch(quranBookmarksProvider).value ?? <AyahRef>[])
        if (_content.contains(ref)) _content.indexOf(ref),
    };
    final khatm = ref.watch(activeKhatmProvider).value;

    return SubPage(
      title: surahName(context, _content.surah(place.surah)),
      subtitle: l10n.quranPlaceLine(
        l10n.quranPage(formatCount(context, _content.pageOf(_current))),
        l10n.quranJuz(formatCount(context, _content.juzOf(_current))),
      ),
      action: Row(
        children: [
          RoundIconButton(
            icon: Icons.format_size,
            tooltip: l10n.quranTextSize,
            onPressed: () => showQuranTextSizeSheet(context),
          ),
          RoundIconButton(
            icon: Icons.format_list_numbered,
            tooltip: l10n.quranGoTo,
            onPressed: _choose,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            // Pages turn from right to left in every language, as in a mushaf.
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: PageView.builder(
                controller: _pages,
                itemCount: _content.pageCount,
                onPageChanged: (index) => _onPageChanged(index + 1),
                itemBuilder: (context, index) => QuranPage(
                  key: ValueKey(index),
                  content: _content,
                  page: index + 1,
                  fontSize: widget.textSize.fontSize,
                  focus: _highlighted ? _current : null,
                  bookmarks: bookmarks,
                  onAyahTap: _goTo,
                ),
              ),
            ),
          ),
          ReaderBar(
            label: ayahLabel(context, _content, place),
            bookmarked: bookmarks.contains(_current),
            onChoose: _choose,
            onPrevious: _current > 0 ? () => _goTo(_current - 1) : null,
            onNext: _current < _content.ayahCount - 1
                ? () => _goTo(_current + 1)
                : null,
            onBookmark: () => tryToSave(
              context,
              () => ref
                  .read(quranBookmarkRepositoryProvider)
                  .setBookmarked(
                    place,
                    bookmarked: !bookmarks.contains(_current),
                  ),
            ),
            onRecord: khatm == null || _current < khatm.plan.ayahsRead
                ? null
                : () => context.push(
                    AppRoutes.recordReading(khatm.journey.id, place),
                  ),
          ),
        ],
      ),
    );
  }
}

class _GoToSheet extends StatefulWidget {
  const _GoToSheet({required this.content, required this.initial});

  final QuranContent content;
  final AyahRef initial;

  @override
  State<_GoToSheet> createState() => _GoToSheetState();
}

class _GoToSheetState extends State<_GoToSheet> {
  late AyahRef? _choice = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final choice = _choice;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.spaceL,
        0,
        AppDimensions.spaceL,
        AppDimensions.spaceL + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.quranGoTo,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          AyahPicker(
            surahs: surahChoices(context, widget.content),
            initial: (surah: widget.initial.surah, ayah: widget.initial.ayah),
            onChanged: (value) => setState(
              () => _choice = value == null
                  ? null
                  : AyahRef(value.surah, value.ayah),
            ),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          FilledButton(
            onPressed: choice == null
                ? null
                : () => Navigator.of(context).pop(choice),
            child: Text(l10n.quranOpen),
          ),
        ],
      ),
    );
  }
}
