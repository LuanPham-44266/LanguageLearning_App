# Language Learning App using Flutter

Welcome to our language learning app built with Flutter! This project aims to help users learn new languages in a fun and interactive way.

## Features

- **Interactive Lessons**: Engage in interactive language lessons designed to improve your speaking, listening, reading, and writing skills.
- **Multiple Languages**: Learn multiple languages from a wide range of options.
- **Progress Tracking**: Track your learning progress and achievements.
- **Quiz and Challenges**: Test your knowledge with quizzes and language challenges.
- **Community**: Connect with other learners and practice your language skills with native speakers.
- **Instructor**: Connect with personel instructor via video call.

## Screenshots

| Intro Screen                                                                                                                       | Login Screen                                                                                                                       | Home Screen                                                                                                                        | Quiz Screen                                                                                                                        | Writing Screen                                                                                                                     | Translator Screen                                                                                                                  | Speaking Screen                                                                                                                    |
| ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| ![Screenshot_20230923_020539](https://github.com/totallyalien/LangLingualApp/assets/97169836/71922d7c-6b8f-4bd7-932b-62d512bfce77) | ![Screenshot_20230923_020555](https://github.com/totallyalien/LangLingualApp/assets/97169836/4efa3865-e3a2-4cd8-9a54-f30dbe866749) | ![Screenshot_20230923_020741](https://github.com/totallyalien/LangLingualApp/assets/97169836/db34c708-4802-4f91-8939-aa4815b6b3f3) | ![Screenshot_20230923_020803](https://github.com/totallyalien/LangLingualApp/assets/97169836/6e565a47-81d2-4e3f-86ff-57392c2d62b1) | ![Screenshot_20230923_020925](https://github.com/totallyalien/LangLingualApp/assets/97169836/3cb8b646-a14a-401a-8f81-10db65ee6b12) | ![Screenshot_20230923_021030](https://github.com/totallyalien/LangLingualApp/assets/97169836/03c1c76e-04a3-462d-8111-41f7314257c2) | ![Screenshot_20230924_091256](https://github.com/totallyalien/LangLingualApp/assets/97169836/7fb10f69-19c4-4b7c-a330-3431233f2229) |

| Speaking/Writing Evaluation Screen                                                                                                 | Profile Screen                                                                                                                     | Chat Screen                                                                                                                        | Leaderboard Screen                                                                                                                 | Instructor Screen(user view)                                                                                                       | Listening Screen                                                                                                                   | Instructor Screen(Instructor view)                                                                                                 |
| ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| ![Screenshot_20230924_091037](https://github.com/totallyalien/LangLingualApp/assets/97169836/f2e74bc7-e1e4-4571-a595-4d9c21f78a41) | ![Screenshot_20230924_091044](https://github.com/totallyalien/LangLingualApp/assets/97169836/d671b3d9-780b-4cda-afc8-448940c519ba) | ![Screenshot_20230924_151707](https://github.com/totallyalien/LangLingualApp/assets/97169836/758c1328-62b3-4b58-90c8-f3147bea6ff2) | ![Screenshot_20230924_091251](https://github.com/totallyalien/LangLingualApp/assets/97169836/78337b2a-bb8b-47d0-b199-2ba8124fbb87) | ![Screenshot_20230923_021129](https://github.com/totallyalien/LangLingualApp/assets/97169836/96386cc7-733a-472c-9a1d-ec5ec0489f2f) | ![Screenshot_20230923_020835](https://github.com/totallyalien/LangLingualApp/assets/97169836/ae1f3037-f27a-46ce-a28c-71371818c545) | ![Screenshot_20230924_155241](https://github.com/totallyalien/LangLingualApp/assets/97169836/d30574ea-f240-47b3-9404-9a1ce3acadf2) |

# Project Setup Guide

---

## 1. Flutter SDK

- **Flutter SDK:** Stable channel (currently at `/home/k1en/develop/flutter`)
- **Dart SDK:** >=3.0.0 <4.0.0
- **Flutter channel:** Stable

**Setup:**

- **Linux:** Download Flutter SDK, add to PATH, run `flutter doctor`
- **Windows:** Download Flutter SDK installer or zip, add to PATH, run `flutter doctor`

---

## 2. Java / JDK

- **JDK Version:** Java 17 (required — `build.gradle` sets `sourceCompatibility`, `targetCompatibility`, and Kotlin `jvmTarget` all to 17)
- **Linux:** `sudo pacman -S jdk17-openjdk` (Arch/CachyOS) or equivalent
- **Windows:** Install OpenJDK 17 or Oracle JDK 17, set `JAVA_HOME`

---

## 3. Android SDK & Tools

- **Android SDK path:** `/opt/android-sdk` (Linux, from `local.properties`)
- **compileSdkVersion:** 36
- **minSdkVersion:** Flutter default (~21)
- **targetSdkVersion:** Flutter default (~34+)
- **NDK:** Flutter default version
- **Android Gradle Plugin:** 8.9.1
- **Gradle:** 8.12.1 (from `gradle-wrapper.properties`)
- **Kotlin:** 2.1.0
- **Google Play Services Plugin:** 4.4.2

**SDK Components to install via `sdkmanager`:**

- `platforms;android-36`
- `build-tools;36.0.0` (or latest matching)
- `platform-tools` (includes adb)
- `cmdline-tools;latest`
- `ndk` (Flutter default version)
- `emulator` (optional if using physical device)

**Windows note:** Set `ANDROID_HOME` / `ANDROID_SDK_ROOT` environment variable. `local.properties` must be updated to point to the Windows SDK path (e.g., `C:\Users\<user>\AppData\Local\Android\sdk`).

---

## 4. Android Phone Physical Device Setup

- **USB Debugging:** Must be enabled in Developer Options
- **Developer Options:** Tap Build Number 7 times in Settings > About
- **ADB drivers:** Linux: usually works out-of-box. Windows: install Google USB Driver or OEM driver
- **USB cable:** Data-capable cable (not charge-only)
- **Minimum Android API:** ~21 (Android 5.0) based on Flutter defaults

**Verification command:** `adb devices` — device must show as "device" (not "unauthorized")

**Linux-specific:**

- Add udev rules for your phone: create `/etc/udev/rules.d/51-android.rules` with your device's vendor ID
- Add user to plugdev group: `sudo usermod -aG plugdev $USER`
- Restart udev: `sudo udevadm control --reload-rules`

**Windows-specific:**

- Install Google USB Driver from Android SDK Manager, or the OEM USB driver for your phone brand
- May need to approve RSA key fingerprint on phone when first connecting

---

## 5. Android Permissions Required on Device

The app requests these permissions (user must grant at runtime):

- **RECORD_AUDIO** — Speech-to-text, speaking exercises
- **WRITE_EXTERNAL_STORAGE** — File storage
- **INTERNET** — Firebase, API calls, translation
- **BLUETOOTH** — Bluetooth features
- **BLUETOOTH_ADMIN** — Bluetooth management
- **BLUETOOTH_CONNECT** — Bluetooth connection (API 31+)

The device must have a microphone for speech features and internet connectivity for Firebase/translation.

---

## 6. Firebase Configuration

- **Firebase Project ID:** `test-c3f18`
- **Android:** Configured (`google-services.json` present)
- **Web:** Configured (in `firebase_options.dart`)
- **iOS/Windows/Linux/macOS:** NOT configured (throws `UnsupportedError`)

**Required files:**

- `android/app/google-services.json` — already present
- `lib/firebase_options.dart` — auto-generated by FlutterFire CLI

**To reconfigure or add platforms:**

```
dart pub global activate flutterfire_cli
flutterfire configure
```

**Firebase dependencies in use:**

- `firebase_core`: 4.5.0
- `firebase_auth`: 6.2.0
- `cloud_firestore`: 6.1.3
- `firebase_storage`: 13.1.0

---

## 7. Google Services / API Keys

- **Google Sign-In:** `google_sign_in: 6.3.0` — requires SHA-1 fingerprint registered in Firebase Console
- **Google Vision OCR:** `google_vision: 1.4.0+1` — requires API key / service account
- **Google Translate:** Used via `translator: 1.0.4+1`
- **ML Kit Text Recognition:** Chinese, Devanagari, Japanese, Korean (bundled in APK via `build.gradle` dependencies)

**SHA-1 fingerprint setup (critical for Google Sign-In):**

```bash
# Debug keystore
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

Register the SHA-1 in Firebase Console > Project Settings > Your Android app.

**Windows note:** Debug keystore location is `C:\Users\<user>\.android\debug.keystore`

---

## 8. ML Kit Native Dependencies

Added in `android/app/build.gradle`:

- `com.google.mlkit:text-recognition-chinese:16.0.0-beta6`
- `com.google.mlkit:text-recognition-devanagari:16.0.0-beta6`
- `com.google.mlkit:text-recognition-japanese:16.0.0-beta6`
- `com.google.mlkit:text-recognition-korean:16.0.0-beta6`

These are downloaded automatically during Gradle build. First build will be slow (~500MB+ of ML models).

---

## 9. All Flutter Dependencies (pubspec.yaml)

33 production dependencies, 5 dev dependencies:

**Firebase:** `firebase_core: 4.5.0`, `firebase_auth: 6.2.0`, `cloud_firestore: 6.1.3`, `firebase_storage: 13.1.0`

**Auth:** `google_sign_in: 6.3.0`, `googleapis_auth: 2.0.0`

**State Management:** `provider: 6.1.5+1`, `get: 4.7.3`

**Speech/Audio:** `flutter_tts: 4.2.5`, `speech_to_text: 7.3.0`, `text_to_speech: 0.2.3`

**Networking:** `http: 1.6.0`, `dio: 5.9.2`, `retrofit: 4.9.2`

**Storage:** `shared_preferences: 2.5.4`, `hive: 2.2.3`, `hive_flutter: 1.1.0`

**UI:** `flutter_svg: 2.2.4`, `lottie: 3.3.2`, `animate_do: 4.2.0`, `animated_text_kit: 4.3.0`, `google_nav_bar: 5.0.7`, `percent_indicator: 4.2.5`, `cool_dropdown: 2.1.1`, `line_icons: 2.0.3`, `dynamic_color: 1.8.1`, `flutter_staggered_grid_view: 0.7.0`

**Image/Media:** `image_picker: 1.2.1`, `path_provider: 2.1.5`, `google_vision: 1.4.0+1`

**Translation:** `translator: 1.0.4+1`, `intl: 0.20.2`, `timeago: 3.7.1`

**Drawing:** `syncfusion_flutter_signaturepad: 32.2.9`, `syncfusion_flutter_core: 32.2.9`

**Other:** `url_launcher: 6.3.2`, `after_layout: 1.2.0`, `collection: 1.19.1`

**Dev:** `flutter_lints: 6.0.0`, `build_runner: 2.4.13`, `hive_generator: 2.0.1`, `code_builder: 4.11.1`, `source_gen: 0.0.0`

---

## 10. Assets Required

- **Google logos:** `assets/*.png`
- **Lottie animations:** `assets/*.json`
- **Flag SVGs:** `assets/flag/*.svg` (DE, IN, JP, KR, PM, RU)
- **OAuth client secret:** `assets/client_secret_*.json`
- **UI icons:** `assets/speaking.png`, `assets/writing.png`, etc.
- **Fonts:** `assets/Rubik-Regular.ttf`, `assets/UbuntuMono-Regular.ttf`

---

## 11. Build & Run Commands

```bash
# Install dependencies
flutter pub get

# Code generation (Hive, Retrofit)
dart run build_runner build --delete-conflicting-outputs

# Run on attached device (debug)
flutter run

# Run on specific device
flutter devices              # list connected devices
flutter run -d <device-id>

# Build APK
flutter build apk --debug
flutter build apk --release

# Clean build artifacts
flutter clean && flutter pub get
```

---

## 12. Signing Configuration

- **Debug signing:** Default debug keystore (auto-generated)
- **Release signing:** Uses debug signing (NOT production-ready)
- **key.properties:** Not present — needs creation for production

**For production release, you'll need to:**

1. Generate a keystore: `keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key`
2. Create `android/key.properties` with keystore path, password, alias
3. Update `android/app/build.gradle` to reference `key.properties`

---

## 13. Platform-Specific Build Requirements

**Linux Development Machine:**

- CMake >= 3.10
- C++ compiler: GCC with C++14 support
- GTK3 development libraries: `sudo pacman -S gtk3` (CachyOS/Arch)
- pkg-config for native dependency resolution
- clang recommended for Flutter Linux builds

**Windows Development Machine:**

- Visual Studio 2022 with "Desktop development with C++" workload
- CMake >= 3.14 (bundled with VS)
- C++17 compiler (MSVC)
- Windows 10 SDK

---

## 14. Environment Variables Summary

**FLUTTER_HOME**

- Linux: `/home/k1en/develop/flutter`
- Windows: `C:\flutter`

**ANDROID_HOME**

- Linux: `/opt/android-sdk`
- Windows: `C:\Users\<user>\AppData\Local\Android\sdk`

**JAVA_HOME**

- Linux: `/usr/lib/jvm/java-17-openjdk`
- Windows: `C:\Program Files\Java\jdk-17`

**PATH additions:** `$FLUTTER_HOME/bin`, `$ANDROID_HOME/platform-tools` (same for Windows with Windows-style paths)

---

## 15. Gradle Properties

From `android/gradle.properties`:

- `org.gradle.jvmargs=-Xmx1536M` — needs at least 1.5 GB heap for builds
- `android.enableR8=true` — R8 code shrinking enabled
- `android.useAndroidX=true` — AndroidX libraries
- `android.enableJetifier=true` — legacy library conversion

---

## 16. Verification Checklist

Run `flutter doctor -v` and ensure all items pass:

- ✓ **Flutter** (stable channel)
- ✓ **Android toolchain** — develop for Android devices (Android SDK at `/opt/android-sdk` or Windows equivalent, Platform android-36, build-tools 36.x, Java 17)
- ✓ **Connected device** — your phone (mobile), device-id, android-arm64, Android version
- ✓ **Linux toolchain** (for Linux desktop) — Linux only
- ✓ **Visual Studio** (for Windows desktop) — Windows only

---

## 17. Known Issues / Warnings

1. Firebase only works on Android and Web — iOS/Windows/Linux/macOS will crash at startup
2. No production signing — release builds use debug keystore
3. OAuth client secret in assets — security concern (should be server-side)
4. No tests exist — no test files in the project
5. `FlutterMultiDexApplication.java` deleted — migration to newer embedding complete
6. Syncfusion packages require a community license for commercial use
7. First Gradle build is slow — ML Kit models (~500MB+) download on first build
