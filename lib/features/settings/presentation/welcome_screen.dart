import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/widgets/hero_header.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'user_name_field.dart';

/// Asks for the user's name when the app is opened for the first time.
///
/// The router leaves this screen as soon as a name is saved.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeroHeader(
              overlapping: Center(
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: colors.progressEnd,
                  child: Icon(
                    Icons.blur_circular,
                    size: 40,
                    color: colors.hero,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 72, 24, 40),
                child: Column(
                  children: [
                    Text(
                      l10n.welcomeTitle,
                      textAlign: TextAlign.center,
                      style: text.headlineMedium?.copyWith(
                        color: colors.onHero,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spaceS),
                    Text(
                      l10n.welcomeMessage,
                      textAlign: TextAlign.center,
                      style: text.titleMedium?.copyWith(
                        color: colors.onHero.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.spaceL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.nameQuestion,
                      textAlign: TextAlign.center,
                      style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spaceM),
                    UserNameField(submitLabel: l10n.continueLabel),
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
