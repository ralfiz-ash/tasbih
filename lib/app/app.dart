import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/settings/app_settings.dart';
import '../core/settings/app_settings_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/load_error.dart';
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
      AsyncValue(:final value?) => MaterialApp.router(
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
}
