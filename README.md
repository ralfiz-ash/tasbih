# Tasbih

A Misbaha to keep track of your Dhikr. Flutter app for Android and iOS, in
English and Arabic.

**Status:** Phases 0 to 4, 8 and 9 are built: foundation, database, Hijri calendar, dhikr
module, history and analytics, Quran reader, Khatm al-Quran journeys
and home screen widgets. See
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

To run on an iPhone, select your team in Xcode for both targets, `Runner` and
`TasbihWidgets`. They share data through the App Group `group.com.ashiq.tasbih`.

## Quran text

The Quran text is from the [Tanzil Project](https://tanzil.net) (Uthmani, version 1.1,
CC BY 3.0) and is included unchanged. **Never edit or reformat the files in
`assets/quran/`.** See [assets/quran/README.md](assets/quran/README.md).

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

The native part of the widgets has its own tests:

```bash
cd android && ./gradlew :app:testDebugUnitTest
```

On iOS, run the `RunnerTests` target in Xcode.

## Branches

- `main`: stable, approved phases only
- `development`: active work

## Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md): structure and rules
- [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md): local storage
- [DEVELOPMENT_PROGRESS.md](DEVELOPMENT_PROGRESS.md): phases and open items
- [CHANGELOG.md](CHANGELOG.md): changes
