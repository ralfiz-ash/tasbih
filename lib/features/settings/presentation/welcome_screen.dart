import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_dimensions.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../introduction/introduction_hero.dart';
import 'user_name_field.dart';

/// Asks for the user's name when the app is opened for the first time.
///
/// Follows the introduction. The router leaves this screen as soon as a name is saved.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            IntroductionHero(
              subject: IntroductionSubject.misbaha,
              height: (MediaQuery.sizeOf(context).height * 0.36).clamp(
                110,
                360,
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
                      style: text.headlineSmall?.copyWith(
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
