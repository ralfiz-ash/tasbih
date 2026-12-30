import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization/number_format.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/time/clock.dart';
import '../../../../core/widgets/progress_ring.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../domain/auto_count_setup.dart';

/// Lets the user choose a pace. Returns null when cancelled.
///
/// [initial] is the pace used before, if any.
Future<AutoCountSetup?> showAutoCountDialog(
  BuildContext context, {
  AutoCountSetup? initial,
}) => showDialog<AutoCountSetup>(
  context: context,
  builder: (_) => _AutoCountDialog(initial: initial),
);

class _AutoCountDialog extends ConsumerStatefulWidget {
  const _AutoCountDialog({required this.initial});

  final AutoCountSetup? initial;

  @override
  ConsumerState<_AutoCountDialog> createState() => _AutoCountDialogState();
}

class _AutoCountDialogState extends ConsumerState<_AutoCountDialog>
    with SingleTickerProviderStateMixin {
  static const _defaultSeconds = 3;

  late final _tabs = TabController(
    length: AutoCountMethod.values.length,
    initialIndex: (widget.initial?.method ?? AutoCountMethod.touch).index,
    vsync: this,
  )..addListener(() => setState(() {}));

  final _taps = <DateTime>[];
  AutoCountSetup? _touchSetup;
  int _seconds = _defaultSeconds;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    switch (initial?.method) {
      case AutoCountMethod.touch:
        _touchSetup = initial;
      case AutoCountMethod.timer:
        _seconds = initial!.delay.inSeconds;
      case null:
        break;
    }
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _tap() {
    // A tap too many must not throw away the pace just measured.
    if (_touchSetup != null) return;
    HapticFeedback.lightImpact();
    setState(() {
      _taps.add(ref.read(clockProvider)());
      _touchSetup = AutoCountSetup.fromTaps(_taps);
    });
  }

  void _tapAgain() => setState(() {
    _taps.clear();
    _touchSetup = null;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final method = AutoCountMethod.values[_tabs.index];
    final setup = switch (method) {
      AutoCountMethod.touch => _touchSetup,
      AutoCountMethod.timer => AutoCountSetup(
        method: AutoCountMethod.timer,
        delay: Duration(seconds: _seconds),
      ),
    };

    return AlertDialog(
      scrollable: true,
      insetPadding: const EdgeInsets.all(AppDimensions.spaceL),
      title: Text(l10n.autoCountTitle, textAlign: TextAlign.center),
      content: SizedBox(
        width: 320,
        child: Column(
          children: [
            TabBar(
              controller: _tabs,
              tabs: [
                Tab(text: l10n.autoCountTouch),
                Tab(text: l10n.autoCountTimer),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceM),
            Text(
              switch (method) {
                AutoCountMethod.touch => l10n.autoCountTouchHint,
                AutoCountMethod.timer => l10n.autoCountTimerHint,
              },
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceM),
            switch (method) {
              AutoCountMethod.touch => _TapPad(
                taps: _taps.length,
                setup: _touchSetup,
                onTap: _tap,
                onTapAgain: _tapAgain,
              ),
              AutoCountMethod.timer => _SecondsPicker(
                seconds: _seconds,
                onChanged: (seconds) => setState(() => _seconds = seconds),
              ),
            },
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: setup == null
              ? null
              : () => Navigator.of(context).pop(setup),
          child: Text(l10n.start),
        ),
      ],
    );
  }
}

/// Measures the pace of three taps.
class _TapPad extends StatelessWidget {
  const _TapPad({
    required this.taps,
    required this.setup,
    required this.onTap,
    required this.onTapAgain,
  });

  final int taps;

  /// The measured pace, or null while tapping.
  final AutoCountSetup? setup;
  final VoidCallback onTap;
  final VoidCallback onTapAgain;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final delay = setup?.delay;
    const required = AutoCountSetup.requiredTaps;
    final progress = l10n.countOfGoal(
      formatCount(context, taps),
      formatCount(context, required),
    );

    return Column(
      children: [
        Semantics(
          button: true,
          liveRegion: true,
          enabled: delay == null,
          label: l10n.autoCountTap,
          value: delay == null
              ? progress
              : l10n.autoCountPace(formatSeconds(context, delay)),
          onTap: delay == null ? onTap : null,
          excludeSemantics: true,
          child: SizedBox.square(
            dimension: 152,
            child: ProgressRing(
              fraction: delay == null ? taps / required : 1,
              width: 10,
              child: Material(
                color: theme.scaffoldBackgroundColor,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  // Counts when the finger touches, which is the moment that
                  // sets the pace.
                  onTapDown: delay == null ? (_) => onTap() : null,
                  onTap: delay == null ? () {} : null,
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.spaceM),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        children: delay == null
                            ? [
                                Text(
                                  progress,
                                  style: theme.textTheme.headlineMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                Text(l10n.autoCountTap),
                              ]
                            : [
                                Icon(
                                  Icons.check,
                                  color: theme.colorScheme.primary,
                                ),
                                Text(
                                  l10n.autoCountPace(
                                    formatSeconds(context, delay),
                                  ),
                                  style: theme.textTheme.titleMedium,
                                ),
                              ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        // Keeps its space, so that the dialog does not change its size.
        Visibility(
          visible: delay != null,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: TextButton(
            onPressed: onTapAgain,
            child: Text(l10n.autoCountTapAgain),
          ),
        ),
      ],
    );
  }
}

class _SecondsPicker extends StatelessWidget {
  const _SecondsPicker({required this.seconds, required this.onChanged});

  static const _suggestions = [1, 2, 3, 5, 10];

  final int seconds;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final max = AutoCountSetup.maxDelay.inSeconds;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              onPressed: seconds > 1 ? () => onChanged(seconds - 1) : null,
              tooltip: l10n.autoCountShorter,
              icon: const Icon(Icons.remove),
            ),
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    Text(
                      formatCount(context, seconds),
                      style: theme.textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(l10n.seconds),
                  ],
                ),
              ),
            ),
            IconButton.filledTonal(
              onPressed: seconds < max ? () => onChanged(seconds + 1) : null,
              tooltip: l10n.autoCountLonger,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spaceM),
        Wrap(
          spacing: AppDimensions.spaceS,
          alignment: WrapAlignment.center,
          children: [
            for (final value in _suggestions)
              ChoiceChip(
                label: Text(formatCount(context, value)),
                showCheckmark: false,
                selected: value == seconds,
                onSelected: (_) => onChanged(value),
              ),
          ],
        ),
      ],
    );
  }
}
