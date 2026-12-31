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
import '../../features/introduction/presentation/introduction_screen.dart';
import '../../features/khatm/presentation/khatm_dashboard_screen.dart';
import '../../features/khatm/presentation/khatm_form_screen.dart';
import '../../features/khatm/presentation/khatm_journeys_screen.dart';
import '../../features/khatm/presentation/reading_history_screen.dart';
import '../../features/khatm/presentation/record_reading_screen.dart';
import '../../features/privacy/presentation/privacy_policy_screen.dart';
import '../../features/quran/domain/ayah_ref.dart';
import '../../features/quran/presentation/home/quran_screen.dart';
import '../../features/quran/presentation/quran_source_screen.dart';
import '../../features/quran/presentation/reader/quran_reader_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/welcome_screen.dart';
import '../shell/app_shell.dart';
import 'not_found_screen.dart';

part 'app_router.g.dart';

/// Kept alive so that rebuilds never recreate the router and lose navigation
/// state. Read it only after the settings have loaded.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  /// The page that the first start still has to show, if any.
  String? firstPage() {
    final settings = ref.read(appSettingsProvider).value;
    if (settings?.userName != null) return null;
    return settings?.introductionSeen ?? false
        ? AppRoutes.welcome
        : AppRoutes.introduction;
  }

  final firstPageChanges = ValueNotifier(firstPage());
  ref.listen(
    appSettingsProvider,
    (_, _) => firstPageChanges.value = firstPage(),
  );

  final router = GoRouter(
    initialLocation: AppRoutes.dhikr,
    refreshListenable: firstPageChanges,
    redirect: (context, state) {
      final at = state.matchedLocation;
      if (firstPage() case final page?) return at == page ? null : page;
      return at == AppRoutes.welcome ? AppRoutes.dhikr : null;
    },
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      // The platform may launch the app at '/'.
      GoRoute(path: '/', redirect: (context, state) => AppRoutes.dhikr),
      GoRoute(
        path: AppRoutes.introduction,
        builder: (context, state) => const IntroductionScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.privacyPolicy,
        builder: (context, state) => const PrivacyPolicyScreen(),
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
      GoRoute(
        path: '${AppRoutes.quran}/read',
        builder: (context, state) => QuranReaderScreen(
          initial: AyahRef.tryParse(state.uri.queryParameters['at'] ?? ''),
        ),
      ),
      GoRoute(
        path: AppRoutes.quranSource,
        builder: (context, state) => const QuranSourceScreen(),
      ),
      GoRoute(
        path: AppRoutes.khatmJourneys,
        builder: (context, state) => const KhatmJourneysScreen(),
      ),
      // Fixed paths come before '/khatm/:id', which would match them too.
      GoRoute(
        path: AppRoutes.newKhatm,
        builder: (context, state) => const KhatmFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.readingHistory,
        builder: (context, state) => const ReadingHistoryScreen(),
      ),
      GoRoute(
        path: '${AppRoutes.khatmJourneys}/:id',
        builder: (context, state) =>
            _withId(state, (id) => KhatmDashboardScreen(journeyId: id)),
      ),
      GoRoute(
        path: '${AppRoutes.khatmJourneys}/:id/edit',
        builder: (context, state) =>
            _withId(state, (id) => KhatmFormScreen(journeyId: id)),
      ),
      GoRoute(
        path: '${AppRoutes.khatmJourneys}/:id/record',
        builder: (context, state) => _withId(
          state,
          (id) => RecordReadingScreen(
            journeyId: id,
            upTo: AyahRef.tryParse(state.uri.queryParameters['to'] ?? ''),
          ),
        ),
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
    firstPageChanges.dispose();
  });
  return router;
}

Widget _withId(GoRouterState state, Widget Function(int id) build) {
  final id = int.tryParse(state.pathParameters['id'] ?? '');
  return id == null ? const NotFoundScreen() : build(id);
}
