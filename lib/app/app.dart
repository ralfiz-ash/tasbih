import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/error/storage_exception.dart';
import '../core/router/app_routes.dart';
import '../core/settings/app_settings.dart';
import '../core/settings/app_settings_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/load_error.dart';
import '../features/home_widget/domain/home_widget_repositories.dart';
import '../features/home_widget/home_widget_host.dart';
import '../features/quran/domain/ayah_ref.dart';
import '../features/quran/quran_providers.dart';
import '../l10n/generated/app_localizations.dart';
import 'router/app_router.dart';

// Do not use AppLocalizations.localizationsDelegates: gen-l10n fills it with
// flutter_localizations' deprecated Material delegates, which material_ui
// widgets do not read.
const _localizationsDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

/// Riverpod's automatic retries are off: they would hide a storage failure
/// behind a long loading state, while the screens offer a retry themselves.
Duration? neverRetry(int retryCount, Object error) => null;

class TasbihApp extends ConsumerWidget {
  const TasbihApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);

    return switch (settings) {
      AsyncValue(:final value?) => HomeWidgetHost(
        onOpen: (link) => unawaited(_open(ref, link)),
        child: MaterialApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: switch (value.appearance) {
            AppAppearance.system => ThemeMode.system,
            AppAppearance.light => ThemeMode.light,
            AppAppearance.dark => ThemeMode.dark,
          },
          locale: switch (value.languageCode) {
            null => null,
            final code => Locale(code),
          },
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: _localizationsDelegates,
          routerConfig: ref.watch(appRouterProvider),
        ),
      ),
      AsyncValue(hasError: true) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: _localizationsDelegates,
        home: Scaffold(
          body: LoadError(onRetry: () => ref.invalidate(appSettingsProvider)),
        ),
      ),
      // Loading takes a moment; showing the app earlier would flash the wrong
      // theme, language or screen.
      _ => ColoredBox(color: AppColors.light.hero),
    };
  }

  /// Opens the page of a home screen widget above its tab, so that going back
  /// leads to the app and not out of it.
  static Future<void> _open(WidgetRef ref, HomeWidgetLink link) async {
    final router = ref.read(appRouterProvider);
    // The first start asks for a name before anything else.
    if (ref.read(appSettingsProvider).value?.userName == null) return;
    switch (link) {
      case AppWidgetLink():
        router.go(AppRoutes.dhikr);
      case DhikrWidgetLink(:final counterId):
        router.go(AppRoutes.dhikr);
        unawaited(router.push(AppRoutes.counter(counterId)));
      case QuranWidgetLink():
        router.go(AppRoutes.quran);
        final AyahRef? last;
        try {
          last = await ref
              .read(readingPositionRepositoryProvider)
              .watch()
              .first;
        } on StorageException {
          // The Quran tab shows the error and offers a retry.
          return;
        }
        unawaited(router.push(AppRoutes.reader(last ?? const AyahRef(1, 1))));
    }
  }
}
