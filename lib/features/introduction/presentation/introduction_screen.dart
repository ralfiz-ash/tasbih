import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/number_format.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/settings/app_settings_provider.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/storage_action.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../introduction_hero.dart';

/// Shows in a few pages what the app offers.
///
/// Comes before the welcome screen on the first start, and can be opened again
/// from the settings.
class IntroductionScreen extends ConsumerStatefulWidget {
  const IntroductionScreen({super.key});

  @override
  ConsumerState<IntroductionScreen> createState() => _IntroductionScreenState();
}

class _IntroductionScreenState extends ConsumerState<IntroductionScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _last = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _show(int page) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(page);
    } else {
      unawaited(
        _controller.animateToPage(
          page,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ),
      );
    }
  }

  void _next() {
    if (_page < _last) {
      _show(_page + 1);
    } else if ((_controller.page! - _last).abs() < 0.01) {
      // A second quick tap must not close the last page while it slides in.
      unawaited(_finish());
    }
  }

  Future<void> _finish() async {
    if (context.canPop()) {
      context.pop();
      return;
    }
    final saved = await tryToSave(
      context,
      ref.read(appSettingsRepositoryProvider).setIntroductionSeen,
    );
    // The router leads to the welcome screen while there is no name.
    if (saved && mounted) context.go(AppRoutes.dhikr);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final isLast = _page == _last;
    final size = MediaQuery.sizeOf(context);

    final next = FilledButton(
      onPressed: _next,
      child: Text(isLast ? l10n.introStart : l10n.introNext),
    );
    // Keeps its place on the last page, so that nothing moves.
    final skip = Visibility.maintain(
      visible: !isLast,
      child: ExcludeSemantics(
        excluding: isLast,
        child: TextButton(
          onPressed: isLast ? null : _finish,
          style: TextButton.styleFrom(minimumSize: const Size(64, 48)),
          child: Text(l10n.introSkip),
        ),
      ),
    );

    return PopScope(
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _show(_page - 1);
      },
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (page) => setState(() => _page = page),
                children: [
                  _Page(
                    subject: IntroductionSubject.misbaha,
                    title: l10n.welcomeTitle,
                    message: l10n.introCountMessage,
                  ),
                  _Page(
                    subject: IntroductionSubject.quran,
                    title: l10n.introQuranTitle,
                    message: l10n.introQuranMessage,
                  ),
                  _Page(
                    subject: IntroductionSubject.goals,
                    title: l10n.introGoalsTitle,
                    message: l10n.introGoalsMessage,
                  ),
                  _Page(
                    subject: IntroductionSubject.widget,
                    title: l10n.introWidgetTitle,
                    message: l10n.introWidgetMessage,
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 480),
                padding: const EdgeInsets.fromLTRB(
                  AppDimensions.spaceL,
                  AppDimensions.spaceS,
                  AppDimensions.spaceL,
                  AppDimensions.spaceS,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Semantics(
                      container: true,
                      liveRegion: true,
                      label: l10n.introPage(
                        formatCount(context, _page + 1),
                        formatCount(context, _last + 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i <= _last; i++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.all(4),
                              width: i == _page ? 24 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: i == _page
                                    ? scheme.primary
                                    : scheme.outlineVariant,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spaceS),
                    // Side by side where there is little height.
                    if (size.width > size.height)
                      Row(
                        children: [
                          skip,
                          const SizedBox(width: AppDimensions.spaceM),
                          Expanded(child: next),
                        ],
                      )
                    else ...[
                      next,
                      skip,
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Page extends StatelessWidget {
  const _Page({
    required this.subject,
    required this.title,
    required this.message,
  });

  final IntroductionSubject subject;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Large text needs the room more than the picture does.
    final textScale = max(1, MediaQuery.textScalerOf(context).scale(16) / 16);

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: Column(
          children: [
            IntroductionHero(
              subject: subject,
              height: (constraints.maxHeight * 0.58 / textScale).clamp(
                110,
                480,
              ),
            ),
            Container(
              constraints: const BoxConstraints(
                maxWidth: AppDimensions.maxContentWidth,
              ),
              padding: const EdgeInsets.all(AppDimensions.spaceL),
              child: Column(
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spaceS),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
