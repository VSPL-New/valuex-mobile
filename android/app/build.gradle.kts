import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing comes from android/key.properties (local) or environment variables (CI); neither is in Git.
val keystoreProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}

fun signingValue(property: String, environment: String): String? =
    keystoreProperties.getProperty(property) ?: System.getenv(environment)

val releaseStoreFile = signingValue("storeFile", "ANDROID_KEYSTORE_PATH")

android {
    namespace = "com.valuex.valuex_mobile"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // The flavor labels are generated resources.
    buildFeatures {
        resValues = true
    }

    // One flavor per environment (US-136). The three can be installed side by side. The application id of each
    // flavor must match ANDROID_PACKAGE in config/<flavor>.json; test/config checks it.
    flavorDimensions += "env"
    productFlavors {
        create("dev") {
            dimension = "env"
            applicationId = "com.justqlic.app.dev"
            resValue("string", "app_name", "JustQlic Dev")
        }
        create("staging") {
            dimension = "env"
            applicationId = "com.justqlic.app.staging"
            resValue("string", "app_name", "JustQlic Staging")
        }
        create("prod") {
            dimension = "env"
            applicationId = "com.justqlic.app"
            resValue("string", "app_name", "JustQlic")
        }
    }

    signingConfigs {
        create("release") {
            if (releaseStoreFile != null) {
                storeFile = file(releaseStoreFile)
                storePassword = signingValue("storePassword", "ANDROID_KEYSTORE_PASSWORD")
                keyAlias = signingValue("keyAlias", "ANDROID_KEY_ALIAS")
                keyPassword = signingValue("keyPassword", "ANDROID_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

// A release build is never signed with the debug key: without a keystore it stops with a clear message.
if (releaseStoreFile == null &&
    gradle.startParameter.taskNames.any { it.contains("Release", ignoreCase = true) }
) {
    throw GradleException(
        "Release signing is not configured: set storeFile, storePassword, keyAlias and keyPassword in " +
            "android/key.properties, or ANDROID_KEYSTORE_PATH, ANDROID_KEYSTORE_PASSWORD, ANDROID_KEY_ALIAS " +
            "and ANDROID_KEY_PASSWORD in the environment."
    )
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

// The Firebase file is per environment (android/app/src/<flavor>/google-services.json) and is not committed
// (US-131, US-136). Without the file of the flavor being built the app still builds and runs, with push
// switched off.
val requestedTasks = gradle.startParameter.taskNames.joinToString(" ").lowercase()
val requestedFlavor = listOf("dev", "staging", "prod").firstOrNull { requestedTasks.contains(it) }
if (file("google-services.json").exists() ||
    (requestedFlavor != null && file("src/$requestedFlavor/google-services.json").exists())
) {
    apply(plugin = "com.google.gms.google-services")
}
