import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/router/app_routes.dart';
import '../../core/settings/app_settings_provider.dart';
import '../../features/analytics/presentation/analytics_screen.dart';
import '../../features/dhikr/presentation/counting/counting_screen.dart';
import '../../features/dhikr/presentation/form/dhikr_form_screen.dart';
import '../../features/dhikr/presentation/history/history_screen.dart';
import '../../features/dhikr/presentation/home/dhikr_screen.dart';
import '../../features/quran/presentation/quran_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/welcome_screen.dart';
import '../shell/app_shell.dart';
import 'not_found_screen.dart';

part 'app_router.g.dart';

/// Kept alive so that rebuilds never recreate the router and lose navigation
/// state. Read it only after the settings have loaded.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  bool hasName() => ref.read(appSettingsProvider).value?.userName != null;

  final nameChanges = ValueNotifier(hasName());
  ref.listen(appSettingsProvider, (_, _) => nameChanges.value = hasName());

  final router = GoRouter(
    initialLocation: AppRoutes.dhikr,
    refreshListenable: nameChanges,
    redirect: (context, state) {
      final atWelcome = state.matchedLocation == AppRoutes.welcome;
      if (!hasName()) return atWelcome ? null : AppRoutes.welcome;
      return atWelcome ? AppRoutes.dhikr : null;
    },
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      // The platform may launch the app at '/'.
      GoRoute(path: '/', redirect: (context, state) => AppRoutes.dhikr),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '${AppRoutes.dhikr}/:id',
        builder: (context, state) =>
            _withId(state, (id) => CountingScreen(counterId: id)),
      ),
      GoRoute(
        path: '${AppRoutes.dhikr}/:id/edit',
        builder: (context, state) =>
            _withId(state, (id) => DhikrFormScreen(counterId: id)),
      ),
      GoRoute(
        path: AppRoutes.history,
        builder: (context, state) => const HistoryScreen(),
      ),
      // The branch order must match the destinations in AppShell.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dhikr,
                builder: (context, state) => const DhikrScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.quran,
                builder: (context, state) => const QuranScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.analytics,
                builder: (context, state) => const AnalyticsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    nameChanges.dispose();
  });
  return router;
}

Widget _withId(GoRouterState state, Widget Function(int id) build) {
  final id = int.tryParse(state.pathParameters['id'] ?? '');
  return id == null ? const NotFoundScreen() : build(id);
}
