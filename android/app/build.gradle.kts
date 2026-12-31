import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The upload key for Google Play. The file is private and never committed; see README.md.
val keyFile = rootProject.file("key.properties")
val key = Properties().apply { if (keyFile.exists()) keyFile.inputStream().use { load(it) } }

fun keyValue(name: String): String =
    key.getProperty(name)?.takeIf { it.isNotBlank() }
        ?: throw GradleException("android/key.properties has no value for $name.")

// Google Play refuses debug keys, so say it before a long build and not after the upload.
if (!keyFile.exists() && gradle.startParameter.taskNames.any { it.endsWith("bundleRelease") }) {
    throw GradleException("An app bundle needs android/key.properties. See \"Android signing\" in README.md.")
}

android {
    namespace = "com.ashiq.tasbih"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.ashiq.tasbih"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keyFile.exists()) {
            create("release") {
                storeFile = file(keyValue("storeFile"))
                storePassword = keyValue("storePassword")
                keyAlias = keyValue("keyAlias")
                keyPassword = keyValue("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Without the upload key, the debug key still allows `flutter run --release`.
            signingConfig = signingConfigs.getByName(if (keyFile.exists()) "release" else "debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    testImplementation("junit:junit:4.13.2")
    // Android provides these classes on a phone, but only as stubs in unit tests.
    testImplementation("org.json:json:20250517")
}
