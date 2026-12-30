import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../localization/number_format.dart';
import '../text/text_normalizer.dart';
import '../text/whole_number_input.dart';
import '../theme/app_dimensions.dart';

typedef AyahChoice = ({int surah, int ayah});

/// Selects a surah from a list and an ayah by its number.
class AyahPicker extends StatefulWidget {
  const AyahPicker({
    required this.surahs,
    required this.initial,
    required this.onChanged,
    super.key,
  });

  /// In order, starting with surah 1.
  final List<({String name, int ayahCount})> surahs;
  final AyahChoice initial;

  /// Receives null while the number is not an ayah of the surah.
  final ValueChanged<AyahChoice?> onChanged;

  @override
  State<AyahPicker> createState() => _AyahPickerState();
}

class _AyahPickerState extends State<AyahPicker> {
  late int _surah = widget.initial.surah;
  late final _ayah = TextEditingController(text: '${widget.initial.ayah}');

  int get _max => widget.surahs[_surah - 1].ayahCount;

  AyahChoice? get _choice {
    final ayah = parseLocalizedInt(_ayah.text);
    return ayah == null || ayah < 1 || ayah > _max
        ? null
        : (surah: _surah, ayah: ayah);
  }

  @override
  void dispose() {
    _ayah.dispose();
    super.dispose();
  }

  void _changed() {
    setState(() {});
    widget.onChanged(_choice);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        DropdownButtonFormField<int>(
          initialValue: _surah,
          isExpanded: true,
          menuMaxHeight: 420,
          decoration: InputDecoration(labelText: l10n.fieldSurah),
          items: [
            for (final (index, surah) in widget.surahs.indexed)
              DropdownMenuItem(
                value: index + 1,
                child: Text(
                  '${formatCount(context, index + 1)}. ${surah.name}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (value) {
            _surah = value!;
            _ayah.text = '1';
            _changed();
          },
        ),
        const SizedBox(height: AppDimensions.spaceM),
        TextField(
          controller: _ayah,
          keyboardType: TextInputType.number,
          inputFormatters: wholeNumberInput(maxDigits: 3),
          onChanged: (_) => _changed(),
          decoration: InputDecoration(
            labelText: l10n.fieldAyah,
            helperText:
                '${formatCount(context, 1)}–'
                '${formatCount(context, _max)}',
            errorText: _choice == null
                ? l10n.errorAyah(formatCount(context, _max))
                : null,
          ),
        ),
      ],
    );
  }
}
