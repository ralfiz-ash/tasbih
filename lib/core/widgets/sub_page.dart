import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../router/app_routes.dart';
import '../theme/app_dimensions.dart';
import 'round_icon_button.dart';

/// A page above the main tabs, with a round back button and optional [action].
class SubPage extends StatelessWidget {
  const SubPage({
    required this.body,
    this.title,
    this.subtitle,
    this.action,
    super.key,
  });

  final String? title;

  /// A small line below [title].
  final String? subtitle;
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
            // Unlike leavePage, this lets a form ask about unsaved changes.
            onPressed: () => context.canPop()
                ? Navigator.of(context).maybePop()
                : leavePage(context),
          ),
        ),
        centerTitle: true,
        title: title == null
            ? null
            : subtitle == null
            ? Text(title!)
            : _TwoLines(title: title!, subtitle: subtitle!),
        actions: [
          ?action,
          const SizedBox(width: AppDimensions.spaceS),
        ],
      ),
      body: SafeArea(top: false, child: body),
    );
  }
}

class _TwoLines extends StatelessWidget {
  const _TwoLines({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Two lines must fit into the toolbar.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Column(
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Goes back, or to the home screen when the page was opened directly.
void leavePage(BuildContext context) =>
    context.canPop() ? context.pop() : context.go(AppRoutes.dhikr);
