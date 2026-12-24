# Architecture

Tasbih uses feature-first Clean Architecture and works offline first.

## Structure

```text
lib/
  main.dart             Entry point and ProviderScope
  app/                  Puts the app together
    app.dart            MaterialApp: theme, locale, router
    router/             go_router configuration, not-found page
    shell/              Bottom navigation shell
  core/                 Shared code that knows nothing about features
    database/           Drift database
    firebase/           Reserved for Firebase (README only)
    localization/       Selected language
    router/             Route paths
    theme/              Colours, dimensions, themes, selected theme mode
    widgets/            Shared widgets
  features/             dhikr, quran, khatm, analytics, announcements, settings
    <feature>/
      data/             Drift, Firebase or preference access; repositories
      domain/           Entities, repository interfaces, use cases
      presentation/     Screens, widgets, Riverpod controllers
  l10n/                 ARB files and generated localizations
```

## Rules

1. Imports go one way: `app` → `features` → `core`.
2. Within a feature, `presentation` and `data` depend on `domain`. `domain`
   imports no Flutter UI, Drift or Firebase code.
3. Presentation never reads the database or an external service. It goes
   through a use case or a repository interface.
4. Add a use case only when it holds business logic, not to forward a call.
5. State is immutable. Asynchronous state uses `AsyncValue`, so loading, error
   and empty cases are handled explicitly.
6. Dhikr counting and analytics never depend on the network.

## Decisions

### `material_ui` instead of `flutter/material.dart`

Flutter now ships Material as the separate `material_ui` package, and the SDK
copy is deprecated. Always import `package:material_ui/material_ui.dart`. The
two libraries define separate classes, so mixing them breaks theme and
localization lookups.

For the same reason, `app.dart` does not use the generated
`AppLocalizations.localizationsDelegates`, which contains the deprecated SDK
delegates. A test checks that Material widgets are in Arabic. If a package still
uses the SDK library, wrap the app in `MaterialUiCompatibilityBridge`.

### Riverpod

Providers are generated with `@riverpod`. Providers that must outlive a screen
(router, database, theme, language) use `keepAlive: true`.

### Navigation

`StatefulShellRoute.indexedStack` gives each tab its own navigation stack, which
survives switching tabs. The branch order in `app_router.dart` must match the
destinations in `app_shell.dart`.

### Theme

Both themes come from one builder in `app_theme.dart`. Standard roles use
`ColorScheme`; brand colours without a role are in `AppColors`, a theme
extension. Values are estimated from the design reference images.

### Right-to-left

Use directional APIs (`EdgeInsetsDirectional`, `AlignmentDirectional`,
`start`/`end`) instead of left and right.
