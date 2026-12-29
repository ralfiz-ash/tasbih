import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/storage_exception.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../dhikr_providers.dart';
import '../../domain/dhikr_counter_overview.dart';
import '../dhikr_view_providers.dart';
import 'counter_card.dart';
import 'home_header.dart';
import 'preset_list.dart';

/// The home screen: greeting, search and the list of counters.
class DhikrScreen extends ConsumerStatefulWidget {
  const DhikrScreen({super.key});

  @override
  ConsumerState<DhikrScreen> createState() => _DhikrScreenState();
}

class _DhikrScreenState extends ConsumerState<DhikrScreen> {
  String _query = '';
  bool _starting = false;

  /// Opens a new counter straight away; it can be named later.
  Future<void> _startNew() async {
    if (_starting) return;
    _starting = true;
    final messenger = ScaffoldMessenger.of(context);
    final failure = AppLocalizations.of(context).saveFailed;
    try {
      final counter = await ref.read(startDhikrCounterProvider)();
      if (mounted) unawaited(context.push(AppRoutes.counter(counter.id)));
    } on StorageException {
      messenger.showSnackBar(SnackBar(content: Text(failure)));
    } finally {
      _starting = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final overviews = ref.watch(dhikrOverviewsProvider);
    final padding = MediaQuery.paddingOf(context);

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(
                child: HomeHeader(
                  onSearch: (query) => setState(() => _query = query.trim()),
                ),
              ),
              switch (overviews) {
                AsyncValue(:final value?) => _content(value),
                AsyncValue(hasError: true) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: LoadError(
                    onRetry: () => ref
                      ..invalidate(dhikrCountersProvider)
                      ..invalidate(todayCountsProvider),
                  ),
                ),
                _ => const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                ),
              },
              SliverPadding(
                padding: EdgeInsets.only(
                  bottom: padding.bottom + AppDimensions.spaceL,
                ),
              ),
            ],
          ),
          // Keeps the light status bar icons readable after scrolling.
          SizedBox(
            height: padding.top,
            width: double.infinity,
            child: ColoredBox(color: AppColors.of(context).hero),
          ),
        ],
      ),
    );
  }

  Widget _content(List<DhikrCounterOverview> all) {
    final l10n = AppLocalizations.of(context);
    // A counter that was started but never used is not worth listing.
    final used = all.where((o) => !o.counter.isUntouched).toList();
    if (used.isEmpty) return _Centered(child: EmptyCounters(onNew: _startNew));

    final visible = _query.isEmpty
        ? used
        : used.where((o) => o.matches(_query)).toList();

    return SliverMainAxisGroup(
      slivers: [
        _Centered(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppDimensions.spaceS,
                children: [
                  Text(
                    l10n.yourDhikr,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  FilledButton.icon(
                    onPressed: _startNew,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.newDhikr),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(64, 40),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (visible.isEmpty)
          _Centered(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.spaceL),
              child: Text(l10n.noSearchResults, textAlign: TextAlign.center),
            ),
          ),
        SliverList.builder(
          itemCount: visible.length,
          itemBuilder: (context, index) => _ContentWidth(
            child: Padding(
              padding: const EdgeInsets.only(top: AppDimensions.spaceS + 4),
              child: CounterCard(
                key: ValueKey(visible[index].counter.id),
                overview: visible[index],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: _ContentWidth(
      child: Padding(
        padding: const EdgeInsets.only(top: AppDimensions.spaceL),
        child: SizedBox(width: double.infinity, child: child),
      ),
    ),
  );
}

class _ContentWidth extends StatelessWidget {
  const _ContentWidth({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: AppDimensions.maxContentWidth,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spaceM),
        child: child,
      ),
    ),
  );
}
