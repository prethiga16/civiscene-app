# Civiscene

A new Flutter mobile application named **Civiscene**, configured for Dart and Android development.

## Getting Started

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install/windows/mobile) and Android Studio (with Android SDK & Command-line Tools).
2. Verify your setup:
   ```powershell
   flutter doctor
   ```
3. Generate any missing platform wrapper files (such as `gradlew` and launcher icons) and fetch dependencies:
   ```powershell
   flutter create . --platforms=android --org com.civiscene --project-name civiscene
   flutter pub get
   ```
4. Run on an Android emulator or connected device:
   ```powershell
   flutter run
   ```
