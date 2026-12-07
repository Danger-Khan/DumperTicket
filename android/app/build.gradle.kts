// Author::ImaadUllahKhanYameen
// Dumper Ticket Android build: one project, two apps (flavours).
//   flutter run   --flavor engineer -t lib/main_engineer.dart
//   flutter run   --flavor operator -t lib/main_operator.dart
//   flutter build appbundle --flavor engineer -t lib/main_engineer.dart
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing. android/key.properties is git-ignored and never shared:
//   storeFile=C:/keys/dumperticket-upload.jks
//   storePassword=…   keyAlias=upload   keyPassword=…
val keyProps = Properties().apply {
    val f = rootProject.file("key.properties")
    if (f.exists()) f.inputStream().use { load(it) }
}

android {
    namespace = "io.github.yameenimaad.dumper_ticket"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Package IDs are permanent after the first Play upload (CLAUDE.md, "Open decisions").
        applicationId = "com.yameen.dumper"
        minSdk = flutter.minSdkVersion // flutter_secure_storage needs 23+
        targetSdk = 36 // Google Play: required for new apps and updates from 31 Aug 2026
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildFeatures {
        resValues = true // needed for the per-flavour app_name below
    }

    flavorDimensions += "app"
    productFlavors {
        create("engineer") {
            dimension = "app"
            applicationIdSuffix = ".engineer"
            resValue("string", "app_name", "Site Engineer")
        }
        create("operator") {
            dimension = "app"
            applicationIdSuffix = ".operator"
            resValue("string", "app_name", "Dumper Operator")
        }
    }

    signingConfigs {
        if (keyProps.isNotEmpty()) {
            create("release") {
                storeFile = file(keyProps.getProperty("storeFile"))
                storePassword = keyProps.getProperty("storePassword")
                keyAlias = keyProps.getProperty("keyAlias")
                keyPassword = keyProps.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Without key.properties, release builds use the debug key (fine for trial APKs, not for Play).
            signingConfig = if (keyProps.isNotEmpty()) signingConfigs.getByName("release") else signingConfigs.getByName("debug")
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

dependencies {
    implementation("androidx.appcompat:appcompat:1.7.0") // theme for the fingerprint prompt
}
