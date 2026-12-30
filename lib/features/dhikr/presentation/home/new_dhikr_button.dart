import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/generated/app_localizations.dart';

/// A dark pill with a golden plus.
class NewDhikrButton extends StatefulWidget {
  const NewDhikrButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  State<NewDhikrButton> createState() => _NewDhikrButtonState();
}

class _NewDhikrButtonState extends State<NewDhikrButton> {
  // The same in both themes.
  static const _color = Color(0xFF1A1128);

  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AnimatedScale(
      scale: _pressed ? 0.96 : 1,
      duration: const Duration(milliseconds: 120),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: _color,
          // The dark page would hide the edge of the button.
          shape: StadiumBorder(
            side: Theme.of(context).brightness == Brightness.dark
                ? BorderSide(color: colors.heroEdge, width: 1.5)
                : BorderSide.none,
          ),
          shadows: [
            BoxShadow(
              color: _color.withValues(alpha: _pressed ? 0.2 : 0.35),
              blurRadius: _pressed ? 6 : 14,
              offset: Offset(0, _pressed ? 2 : 6),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: widget.onPressed,
            onHighlightChanged: (value) => setState(() => _pressed = value),
            customBorder: const StadiumBorder(),
            child: Semantics(
              button: true,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 18, 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [colors.progressStart, colors.progressEnd],
                        ),
                      ),
                      child: Icon(Icons.add_rounded, color: _color),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        AppLocalizations.of(context).newDhikr,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
