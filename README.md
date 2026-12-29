# Tasbih

A Misbaha to keep track of your Dhikr. Flutter app for Android and iOS, in
English and Arabic.

**Status:** Phases 0 to 2 are built: foundation, database, Hijri calendar and the
dhikr module. The Quran tab is still a placeholder. See
[DEVELOPMENT_PROGRESS.md](DEVELOPMENT_PROGRESS.md).

## Requirements

- Flutter 3.50.1 (stable) or newer, with Dart 3.14
- Android: Android SDK and JDK 17 or newer
- iOS: Xcode; the deployment target is iOS 15

## Run

```bash
flutter pub get
flutter run
```

## Generated code

Generated files are committed. Regenerate them after changing Riverpod
providers or the Drift database:

```bash
dart run build_runner build
```

After changing the text in `lib/l10n/*.arb`:

```bash
flutter gen-l10n
```

## Checks

```bash
dart format .
flutter analyze
flutter test
```

## Branches

- `main`: stable, approved phases only
- `development`: active work

## Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md): structure and rules
- [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md): local storage
- [DEVELOPMENT_PROGRESS.md](DEVELOPMENT_PROGRESS.md): phases and open items
- [CHANGELOG.md](CHANGELOG.md): changes
