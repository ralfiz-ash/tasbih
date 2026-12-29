import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../router/app_routes.dart';
import '../theme/app_dimensions.dart';
import 'round_icon_button.dart';

/// A page above the main tabs, with a round back button and optional [action].
class SubPage extends StatelessWidget {
  const SubPage({required this.body, this.title, this.action, super.key});

  final String? title;
  final Widget? action;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 56,
        leadingWidth: kMinInteractiveDimension + AppDimensions.spaceS,
        leading: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: RoundIconButton(
            icon: Icons.arrow_back,
            tooltip: AppLocalizations.of(context).back,
            onPressed: () => leavePage(context),
          ),
        ),
        centerTitle: true,
        title: title == null ? null : Text(title!),
        actions: [
          ?action,
          const SizedBox(width: AppDimensions.spaceS),
        ],
      ),
      body: SafeArea(top: false, child: body),
    );
  }
}

/// Goes back, or to the home screen when the page was opened directly.
void leavePage(BuildContext context) =>
    context.canPop() ? context.pop() : context.go(AppRoutes.dhikr);
