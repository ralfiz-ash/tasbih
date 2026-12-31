import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/storage_exception.dart';
import '../../../../core/localization/number_format.dart';
import '../../../../core/text/text_normalizer.dart';
import '../../../../core/text/whole_number_input.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/arabic_text_style.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/load_error.dart';
import '../../../../core/widgets/sub_page.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../dhikr_providers.dart';
import '../../domain/dhikr_counter.dart';
import '../../domain/dhikr_preset.dart';
import '../../domain/save_dhikr_counter.dart';
import '../dhikr_view_providers.dart';

/// Edits the counter with [counterId], for example to name an unnamed one.
class DhikrFormScreen extends ConsumerWidget {
  const DhikrFormScreen({required this.counterId, super.key});

  final int counterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return SubPage(
      title: l10n.editDhikr,
      body: switch (ref.watch(dhikrOverviewProvider(counterId))) {
        AsyncValue(:final value?) => _DhikrForm(existing: value.counter),
        AsyncValue(hasError: true) => LoadError(
          onRetry: () => ref.invalidate(dhikrCountersProvider),
        ),
        AsyncValue(hasValue: true) => const NotFound(),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _DhikrForm extends ConsumerStatefulWidget {
  const _DhikrForm({required this.existing});

  final DhikrCounter existing;

  @override
  ConsumerState<_DhikrForm> createState() => _DhikrFormState();
}

class _DhikrFormState extends ConsumerState<_DhikrForm> {
  late final _name = _controller(widget.existing.name);
  late final _arabic = _controller(widget.existing.arabicText);
  late final _transliteration = _controller(widget.existing.transliteration);
  late final _meaning = _controller(widget.existing.meaning);
  late final _daily = _controller(widget.existing.dailyLimit?.toString());
  late final _target = _controller(widget.existing.targetLimit?.toString());
  late bool _dailyEnabled = widget.existing.dailyLimitEnabled;
  late bool _targetEnabled = widget.existing.targetLimitEnabled;

  final _controllers = <TextEditingController>[];
  late final _saved = _values;
  final _scroll = ScrollController();
  final _dailyKey = GlobalKey();
  final _targetKey = GlobalKey();
  bool _changed = false;
  Set<DhikrCounterIssue> _issues = const {};
  bool _saving = false;

  TextEditingController _controller(String? text) {
    final controller = TextEditingController(text: text);
    controller.addListener(_checkChanged);
    _controllers.add(controller);
    return controller;
  }

  /// Everything that saving would store.
  List<Object> get _values => [
    _name.text.trim(),
    _arabic.text.trim(),
    _transliteration.text.trim(),
    _meaning.text.trim(),
    _dailyEnabled,
    if (_dailyEnabled) _daily.text,
    _targetEnabled,
    if (_targetEnabled) _target.text,
  ];

  @override
  void initState() {
    super.initState();
    // Reads the stored values before anything can change them.
    _saved;
  }

  void _checkChanged() {
    final changed = !listEquals(_saved, _values);
    if (changed != _changed) setState(() => _changed = changed);
  }

  Future<void> _askToDiscard() async {
    final l10n = AppLocalizations.of(context);
    final discard = await confirmAction(
      context,
      title: l10n.discardTitle,
      message: l10n.discardMessage,
      action: l10n.discard,
      destructive: true,
    );
    if (discard && mounted) leavePage(context);
  }

  /// Scrolls to the first field that needs a correction.
  void _showIssue() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    final daily = _issues.contains(DhikrCounterIssue.dailyLimitInvalid);
    final target = _issues.contains(DhikrCounterIssue.targetLimitInvalid);
    if (_issues.length > (daily ? 1 : 0) + (target ? 1 : 0)) {
      // The name is at the top.
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
      return;
    }
    final field = (daily ? _dailyKey : _targetKey).currentContext;
    if (field == null) return;
    Scrollable.ensureVisible(
      field,
      alignment: 0.5,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  });

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  void _usePreset(DhikrPreset preset) => setState(() {
    _name.text = preset.name;
    _arabic.text = preset.arabicText;
    _transliteration.text = preset.transliteration;
    _meaning.text = preset.meaning;
    _issues = const {};
  });

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final failure = AppLocalizations.of(context).saveFailed;
    try {
      final issues = await ref.read(saveDhikrCounterProvider)(
        DhikrCounterDraft(
          name: _name.text,
          arabicText: _arabic.text,
          transliteration: _transliteration.text,
          meaning: _meaning.text,
          dailyLimitEnabled: _dailyEnabled,
          dailyLimit: parseLocalizedInt(_daily.text),
          targetLimitEnabled: _targetEnabled,
          targetLimit: parseLocalizedInt(_target.text),
        ),
        existing: widget.existing,
      );
      if (!mounted) return;
      if (issues.isEmpty) {
        leavePage(context);
        return;
      }
      setState(() => _issues = issues);
      _showIssue();
    } on StorageException {
      messenger.showSnackBar(SnackBar(content: Text(failure)));
    }
    if (mounted) setState(() => _saving = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const gap = SizedBox(height: AppDimensions.spaceM);
    final limitError = l10n.errorLimit(
      formatCount(context, SaveDhikrCounter.maxLimit),
    );

    final fields = Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.maxContentWidth,
        ),
        child: SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.all(AppDimensions.spaceM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.existing.isUnnamed)
                _Suggestions(onSelected: _usePreset),
              TextField(
                controller: _name,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.fieldName,
                  errorText: _issues.contains(DhikrCounterIssue.nameTooLong)
                      ? l10n.errorNameTooLong
                      : _issues.contains(DhikrCounterIssue.nameTaken)
                      ? l10n.errorNameTaken
                      : null,
                ),
              ),
              gap,
              TextField(
                controller: _arabic,
                textDirection: TextDirection.rtl,
                minLines: 1,
                maxLines: 4,
                style: arabicTextStyle(Theme.of(context).textTheme.titleLarge),
                decoration: InputDecoration(labelText: l10n.fieldArabic),
              ),
              gap,
              TextField(
                controller: _transliteration,
                minLines: 1,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.fieldTransliteration,
                ),
              ),
              gap,
              TextField(
                controller: _meaning,
                minLines: 1,
                maxLines: 4,
                decoration: InputDecoration(labelText: l10n.fieldMeaning),
              ),
              gap,
              _LimitField(
                title: l10n.dailyLimit,
                controller: _daily,
                enabled: _dailyEnabled,
                key: _dailyKey,
                onEnabled: (value) {
                  setState(() => _dailyEnabled = value);
                  _checkChanged();
                },
                error: _issues.contains(DhikrCounterIssue.dailyLimitInvalid)
                    ? limitError
                    : null,
              ),
              gap,
              _LimitField(
                title: l10n.overallTarget,
                controller: _target,
                enabled: _targetEnabled,
                key: _targetKey,
                onEnabled: (value) {
                  setState(() => _targetEnabled = value);
                  _checkChanged();
                },
                error: _issues.contains(DhikrCounterIssue.targetLimitInvalid)
                    ? limitError
                    : null,
              ),
            ],
          ),
        ),
      ),
    );

    return PopScope(
      canPop: !_changed,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askToDiscard();
      },
      child: Column(
        children: [
          Expanded(child: fields),
          // Always in reach, also above the keyboard.
          Center(
            heightFactor: 1,
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: AppDimensions.maxContentWidth,
              ),
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.spaceM,
                AppDimensions.spaceS,
                AppDimensions.spaceM,
                AppDimensions.spaceM,
              ),
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: Text(l10n.save),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Suggestions extends ConsumerWidget {
  const _Suggestions({required this.onSelected});

  final ValueChanged<DhikrPreset> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final presets = ref.watch(dhikrPresetsProvider).value ?? const [];
    final used = {
      for (final c in ref.watch(dhikrCountersProvider).value ?? const [])
        normalizeForSearch((c as DhikrCounter).name),
    };
    final unused = [
      for (final p in presets)
        if (!used.contains(normalizeForSearch(p.name))) p,
    ];
    if (unused.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spaceM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).suggestions,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: AppDimensions.spaceS),
          Wrap(
            spacing: AppDimensions.spaceS,
            children: [
              for (final preset in unused)
                ActionChip(
                  label: Text(preset.name),
                  onPressed: () => onSelected(preset),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LimitField extends StatelessWidget {
  const _LimitField({
    required this.title,
    required this.controller,
    required this.enabled,
    required this.onEnabled,
    required this.error,
    super.key,
  });

  final String title;
  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<bool> onEnabled;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          SwitchListTile(
            title: Text(title),
            subtitle: Text(l10n.limitHint),
            value: enabled,
            onChanged: onEnabled,
          ),
          if (enabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: TextField(
                key: ValueKey(title),
                controller: controller,
                keyboardType: TextInputType.number,
                inputFormatters: wholeNumberInput(maxDigits: 9),
                decoration: InputDecoration(
                  labelText: l10n.limitValue,
                  errorText: error,
                  fillColor: Theme.of(context).scaffoldBackgroundColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
