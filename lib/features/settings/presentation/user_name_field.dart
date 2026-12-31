import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/storage_exception.dart';
import '../../../core/localization/number_format.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/settings/app_settings_provider.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Asks for the user's name and saves it.
class UserNameField extends ConsumerStatefulWidget {
  const UserNameField({
    required this.submitLabel,
    this.initialName = '',
    this.onSaved,
    super.key,
  });

  final String submitLabel;
  final String initialName;
  final VoidCallback? onSaved;

  @override
  ConsumerState<UserNameField> createState() => _UserNameFieldState();
}

class _UserNameFieldState extends ConsumerState<UserNameField> {
  late final _controller = TextEditingController(text: widget.initialName);
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final max = formatCount(context, AppSettings.maxNameLength);
    String? error;
    try {
      await ref
          .read(appSettingsRepositoryProvider)
          .setUserName(_controller.text);
    } on InvalidRecordException {
      error = l10n.nameInvalid(max);
    } on StorageException {
      error = l10n.saveFailed;
    }
    if (!mounted) return;
    setState(() => _error = error);
    if (error == null) widget.onSaved?.call();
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
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.givenName],
          inputFormatters: [
            LengthLimitingTextInputFormatter(AppSettings.maxNameLength),
          ],
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: l10n.nameLabel,
            helperText: l10n.namePrivacy,
            helperMaxLines: 3,
            errorMaxLines: 3,
            errorText: _error,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceM),
        FilledButton(onPressed: _submit, child: Text(widget.submitLabel)),
      ],
    );
  }
}
