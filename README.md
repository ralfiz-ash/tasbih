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

## Android signing

Google Play only accepts a bundle signed with your own upload key. Do this once:

1. Create the key, outside the project. It asks for a password and your name:

   ```bash
   mkdir -p ~/keys && keytool -genkeypair -v -keystore ~/keys/tasbih-upload.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000
   ```

2. Copy `android/key.properties.example` to `android/key.properties` and fill it in. Both
   passwords are the one you chose.
3. Keep a copy of the key file and the password in a safe place, such as a password manager.

**Never commit the key or `key.properties`.** Git ignores both. Without `key.properties`,
release APKs use the debug key and `flutter build appbundle` stops with a message.

## Release a version

The first release is 1.0.0. The version is set in one place, `version` in
`pubspec.yaml`, as `1.0.0+1`: the version users see, then the build number.

1. Raise both for every release. The stores refuse a build number that was used before.
   - `1.0.1+2`: fixes only
   - `1.1.0+3`: new features
   - `2.0.0+4`: big changes
2. Move the entries under "Unreleased" in `CHANGELOG.md` to the new version.
3. Run the checks above, then `flutter build appbundle` and `flutter build ipa`.
4. Upload both to the stores. Once a version is live there, the app offers it to its users.
5. Tag the commit, for example `v1.0.1`.

GitHub Pages publishes the `docs/` folder of `development`. The stores ask for these links:

- Privacy policy: <https://ralfiz-ash.github.io/tasbih/privacy-policy.html>
- Website and support: <https://ralfiz-ash.github.io/tasbih/>

Database changes need a migration, see [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md).

## Branches

- `main`: stable, approved phases only
- `development`: active work

## Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md): structure and rules
- [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md): local storage
- [DEVELOPMENT_PROGRESS.md](DEVELOPMENT_PROGRESS.md): phases and open items
- [CHANGELOG.md](CHANGELOG.md): changes
