plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.mhjihad2001.tank_calc"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.mhjihad2001.tank_calc"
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

    // Release signing comes ONLY from environment variables (CI secrets
    // or a local shell export) — never from the repo, no fallback
    // password, no auto-generated keystore. See docs/RELEASE.md.
    //   TANKCALC_KEYSTORE_PATH, TANKCALC_KEYSTORE_PASSWORD,
    //   TANKCALC_KEY_ALIAS, TANKCALC_KEY_PASSWORD
    val keystorePath = System.getenv("TANKCALC_KEYSTORE_PATH")
    val requireSigning = System.getenv("TANKCALC_REQUIRE_SIGNING") == "true"
    if (requireSigning && keystorePath.isNullOrBlank()) {
        throw GradleException(
            "TANKCALC_REQUIRE_SIGNING=true but TANKCALC_KEYSTORE_PATH is " +
                "not set. Refusing to build an unsigned/debug-signed release."
        )
    }
    signingConfigs {
        if (!keystorePath.isNullOrBlank()) {
            create("release") {
                storeFile = file(keystorePath)
                storePassword = System.getenv("TANKCALC_KEYSTORE_PASSWORD")
                keyAlias = System.getenv("TANKCALC_KEY_ALIAS")
                keyPassword = System.getenv("TANKCALC_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            // With secrets present: real release signing. Without (local
            // `flutter run --release` only): debug keys, clearly not for
            // distribution. CI sets TANKCALC_REQUIRE_SIGNING=true so a
            // missing secret fails the build instead of shipping debug.
            signingConfig = if (!keystorePath.isNullOrBlank()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
            isMinifyEnabled = true
            isShrinkResources = true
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
