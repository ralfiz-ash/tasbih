import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../domain/quran_content.dart';

/// The ayahs of one mushaf page as flowing text, which scrolls when it is higher
/// than the screen.
///
/// Lines break to fit the screen, so they differ from the printed page.
class QuranPage extends StatefulWidget {
  const QuranPage({
    required this.content,
    required this.page,
    required this.fontSize,
    required this.focus,
    required this.bookmarks,
    required this.onAyahTap,
    super.key,
  });

  final QuranContent content;
  final int page;
  final double fontSize;

  /// Index of the ayah to highlight and show, if it is on this page.
  final int? focus;
  final Set<int> bookmarks;
  final ValueChanged<int> onAyahTap;

  @override
  State<QuranPage> createState() => _QuranPageState();
}

/// Consecutive ayahs of one surah.
typedef _Section = ({Surah surah, int first, int end});

class _QuranPageState extends State<QuranPage> {
  final _scroll = ScrollController();
  late final List<_Section> _sections = _split();
  late final _texts = [for (final _ in _sections) GlobalKey()];
  late final _taps = {
    for (
      var i = widget.content.firstOfPage(widget.page);
      i < widget.content.endOfPage(widget.page);
      i++
    )
      i: TapGestureRecognizer()..onTap = () => widget.onAyahTap(i),
  };

  List<_Section> _split() {
    final content = widget.content;
    final sections = <_Section>[];
    final end = content.endOfPage(widget.page);
    var first = content.firstOfPage(widget.page);
    while (first < end) {
      final surah = content.surah(content.refAt(first).surah);
      final surahEnd = surah.firstIndex + surah.ayahCount;
      final sectionEnd = surahEnd < end ? surahEnd : end;
      sections.add((surah: surah, first: first, end: sectionEnd));
      first = sectionEnd;
    }
    return sections;
  }

  @override
  void initState() {
    super.initState();
    _showFocus(animate: false);
  }

  @override
  void didUpdateWidget(QuranPage old) {
    super.didUpdateWidget(old);
    if (widget.focus != old.focus) {
      _showFocus(animate: true);
    } else if (widget.fontSize != old.fontSize) {
      // The lines moved, so the ayah may have left the screen.
      _showFocus(animate: false);
    }
  }

  @override
  void dispose() {
    for (final tap in _taps.values) {
      tap.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  /// Scrolls just far enough to show the ayah in focus.
  void _showFocus({required bool animate}) {
    final focus = widget.focus;
    if (focus == null || !_taps.containsKey(focus)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final number = _sections.indexWhere((s) => focus < s.end);
      final text = _texts[number].currentContext?.findRenderObject();
      if (text is! RenderParagraph) return;

      var start = 0;
      for (var i = _sections[number].first; i < focus; i++) {
        start += widget.content.textAt(i).length + _marker(i).length;
      }
      final boxes = text.getBoxesForSelection(
        TextSelection(
          baseOffset: start,
          extentOffset: start + widget.content.textAt(focus).length,
        ),
      );
      if (boxes.isEmpty) return;
      final area = boxes
          .map((box) => box.toRect())
          .reduce((a, b) => a.expandToInclude(b))
          .inflate(AppDimensions.spaceS);

      final viewport = RenderAbstractViewport.of(text);
      final atTop = viewport.getOffsetToReveal(text, 0, rect: area).offset;
      final atBottom = viewport.getOffsetToReveal(text, 1, rect: area).offset;
      final position = _scroll.position;
      // An ayah higher than the screen is shown from its beginning.
      final target = position.pixels > atTop || atBottom > atTop
          ? atTop
          : position.pixels < atBottom
          ? atBottom
          : position.pixels;
      final offset = target.clamp(0.0, position.maxScrollExtent);
      if ((offset - position.pixels).abs() < 1) return;
      if (animate) {
        _scroll.animateTo(
          offset,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      } else {
        _scroll.jumpTo(offset);
      }
    });
  }

  /// The end-of-ayah sign with the ayah number. It is added when drawing and is
  /// not part of the source text. A no-break space keeps it with the last word.
  String _marker(int index) {
    final digits = '${widget.content.refAt(index).ayah}'.codeUnits.map(
      (digit) => String.fromCharCode(digit - 0x30 + 0x0660),
    );
    return '\u00A0\u06DD${digits.join()} ';
  }

  /// The widest word of this page at a font size of 100.
  late final double _widestWord = () {
    final painter = TextPainter(
      text: TextSpan(
        text: [
          for (final i in _taps.keys) widget.content.textAt(i) + _marker(i),
        ].join(),
        style: quranTextStyle.copyWith(fontSize: 100),
      ),
      textDirection: TextDirection.rtl,
    )..layout();
    final width = painter.minIntrinsicWidth;
    painter.dispose();
    return width;
  }();

  double _lineWidth(BuildContext context) => min(
    MediaQuery.sizeOf(context).width -
        MediaQuery.paddingOf(context).horizontal -
        2 * AppDimensions.spaceL,
    AppDimensions.maxContentWidth,
  );

  /// The chosen size, or less where the widest word of the page would not fit on a
  /// line and would be split.
  double _fittingFontSize(BuildContext context) {
    final width = _lineWidth(context);
    final scaler = MediaQuery.textScalerOf(context);
    final shown = scaler.scale(widget.fontSize);
    final fitting = 100 * width / _widestWord;
    return shown <= fitting
        ? widget.fontSize
        : widget.fontSize * fitting / shown;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.of(context);
    final fontSize = _fittingFontSize(context);
    // With only a few words on a line, justifying would tear them apart.
    final justified =
        MediaQuery.textScalerOf(context).scale(fontSize) <
        _lineWidth(context) / 9;
    final style = quranTextStyle.copyWith(
      fontSize: fontSize,
      color: theme.colorScheme.onSurface,
    );

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scrollbar(
        controller: _scroll,
        child: SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.spaceL,
            AppDimensions.spaceS,
            AppDimensions.spaceL,
            AppDimensions.spaceL,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppDimensions.maxContentWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (number, section) in _sections.indexed) ...[
                    if (section.first == section.surah.firstIndex)
                      _SurahOpening(surah: section.surah, fontSize: fontSize),
                    Text.rich(
                      key: _texts[number],
                      textAlign: justified
                          ? TextAlign.justify
                          : TextAlign.start,
                      style: style,
                      TextSpan(
                        children: [
                          for (var i = section.first; i < section.end; i++) ...[
                            TextSpan(
                              text: widget.content.textAt(i),
                              recognizer: _taps[i],
                              style: i == widget.focus
                                  ? TextStyle(
                                      backgroundColor: theme.colorScheme.primary
                                          .withValues(alpha: 0.12),
                                    )
                                  : null,
                            ),
                            TextSpan(
                              text: _marker(i),
                              recognizer: _taps[i],
                              style: TextStyle(
                                color: widget.bookmarks.contains(i)
                                    ? colors.progressEnd
                                    : theme.colorScheme.primary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The name of a surah and its opening line.
class _SurahOpening extends StatelessWidget {
  const _SurahOpening({required this.surah, required this.fontSize});

  final Surah surah;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bismillah = surah.bismillah;

    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: AppDimensions.spaceS),
          // The font leaves more space above the letters than below them.
          padding: const EdgeInsets.only(bottom: AppDimensions.spaceS),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(AppDimensions.radiusField),
          ),
          child: Semantics(
            header: true,
            child: Text(
              surah.arabicName,
              textAlign: TextAlign.center,
              style: quranTextStyle.copyWith(
                fontSize: fontSize - 2,
                height: 2,
                color: scheme.primary,
              ),
            ),
          ),
        ),
        if (bismillah != null)
          Text(
            bismillah,
            textAlign: TextAlign.center,
            style: quranTextStyle.copyWith(
              fontSize: fontSize - 2,
              color: scheme.onSurface,
            ),
          ),
      ],
    );
  }
}
