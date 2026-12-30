import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/storage_exception.dart';
import '../../../core/localization/number_format.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/settings/app_settings_provider.dart';
import '../../../core/text/text_normalizer.dart';
import '../../../core/text/whole_number_input.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Asks for the default daily goal and saves it.
class DefaultGoalField extends ConsumerStatefulWidget {
  const DefaultGoalField({
    required this.initialGoal,
    required this.onSaved,
    super.key,
  });

  final int initialGoal;
  final VoidCallback onSaved;

  @override
  ConsumerState<DefaultGoalField> createState() => _DefaultGoalFieldState();
}

class _DefaultGoalFieldState extends ConsumerState<DefaultGoalField> {
  late final _controller = TextEditingController(text: '${widget.initialGoal}');
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final max = formatCount(context, AppSettings.maxDailyGoal);
    String? error;
    try {
      await ref
          .read(appSettingsRepositoryProvider)
          .setDefaultDailyGoal(parseLocalizedInt(_controller.text) ?? 0);
    } on InvalidRecordException {
      error = l10n.errorLimit(max);
    } on StorageException {
      error = l10n.saveFailed;
    }
    if (!mounted) return;
    setState(() => _error = error);
    if (error == null) widget.onSaved();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          inputFormatters: wholeNumberInput(maxDigits: 9),
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: l10n.limitValue,
            helperText: l10n.defaultDailyGoalHint,
            helperMaxLines: 4,
            errorText: _error,
            errorMaxLines: 3,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceM),
        FilledButton(onPressed: _submit, child: Text(l10n.save)),
      ],
    );
  }
}
