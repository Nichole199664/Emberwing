# Emberwing — Android APK Project

Created by **Nichole Williams**  
Package ID: `com.nicholewilliams.emberwing`  
Version: `1.0.0` (`versionCode 1`)  
SDK: `minSdk 24` (Android 7.0+) / `targetSdk 35` (Android 15)  
Orientation: Fullscreen Landscape (`sensorLandscape`) with safe-area cutout padding  
Bundled Game: `app/src/main/assets/www/index.html` (exact copy of `emberwing_threejs.html`)  
Source SHA-256: `1bdda06cc84ebe9ecf2420dd91faa4197114ab69e07e77d5c654434a937a16f8`

## Option A — Build APK on GitHub Actions (No Local SDK Needed)

1. Unzip this folder and push all contents (including `.github/workflows/build-apk.yml`) to a new GitHub repository.
2. Open the **Actions** tab on GitHub and click **Build Emberwing Android APK & AAB** (it also runs automatically on push to `main`/`master`).
3. When the run finishes, download **Emberwing-debug-apk** (`app-debug.apk`) to install on your phone, or **Emberwing-release-aab** (`app-release.aab`) for Google Play signing.

## Option B — Build APK Locally in Android Studio

1. Open **Android Studio** and choose **File → Open**, then select the unzipped `Emberwing_Android_APK_Project` folder.
2. Wait for Gradle Sync to finish downloading Android SDK 35 and dependencies.
3. Click **Build → Build Bundle(s) / APK(s) → Build APK(s)** to generate `app/build/outputs/apk/debug/app-debug.apk`.

## Technical Notes

- **Hardware acceleration** is enabled (`android:hardwareAccelerated="true"` and `View.LAYER_TYPE_HARDWARE`) for Three.js WebGL / WebGL2 rendering.
- **Internet permission** (`android.permission.INTERNET`) is required because `index.html` loads Three.js r128 from `https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js`.
- **Audio & Saves**: Web Audio playback is enabled without extra gesture locks (`setMediaPlaybackRequiresUserGesture(false)`), and DOM storage (`localStorage`) is enabled for Emberwing save data.

## Gradle Wrapper Notes

Included Gradle configuration files:
- `build.gradle` (Android Gradle Plugin `8.7.2`)
- `settings.gradle` (`rootProject.name = "Emberwing"`, `include ':app'`)
- `gradle.properties` (AndroidX, `nonTransitiveRClass`, JVM memory)
- `app/build.gradle` (`com.nicholewilliams.emberwing`, `minSdk 24`, `targetSdk 35`, Java 17)
- `gradle/wrapper/gradle-wrapper.properties` (Gradle `8.9`)
- `gradlew` & `gradlew.bat` (auto-fall back to system `gradle` if `gradle-wrapper.jar` is not yet generated)
- `.github/workflows/build-apk.yml` (uses `gradle/actions/setup-gradle@v4` with Gradle `8.9`, so it builds immediately without needing `gradle-wrapper.jar`)

> **Note:** `gradle/wrapper/gradle-wrapper.jar` is not pre-bundled because the build sandbox has no outbound internet access to download it. Opening the project in **Android Studio** or running `gradle wrapper` on a connected machine generates it automatically.
