# Civiscene

**Know Your Rights. Understand Your Duties.**

Civiscene is a modern Flutter mobile application built to help Indian citizens understand their constitutional rights, civic duties, government services, and everyday civic responsibilities through interactive learning, real-life scenarios, and quizzes — available completely offline.

---

## Purpose

Many citizens are unaware of the practical protections and responsibilities available to them under the Constitution of India and statutory laws. Civiscene brings this knowledge into one clean, accessible mobile experience with simple explanations, real-world examples, and step-by-step guides to essential public services.

---

## Features

- **Animated Splash Screen**: Civiscene logo, tagline (*"Know Your Rights. Understand Your Duties."*), and smooth loading animation.
- **3-Step Onboarding**: Clean welcome screens (*Know Your Rights*, *Understand Your Duties*, *Shape Your City*) with **Next**, **Skip**, and **Get Started** controls.
- **Authentication**: Login, Registration, and Forgot Password screens with full form validation and a demo account (`demo@civiscene.app` / `Password123`).
- **Home Dashboard**: Personalized welcome message, live cross-category search bar, featured quiz banner, and quick access cards.
- **5-Tab Navigation**: Smooth animated bottom navigation across **Home**, **Explore**, **Scenarios**, **Quiz**, and **Profile**.
- **Civic Rights**: Covers all 6 Fundamental Rights of India (Articles 14–32), Right to Education (Article 21A / RTE Act, 2009), Consumer Rights (2019), and Right to Information (RTI Act, 2005) with examples and legal references.
- **Civic Duties**: Explains Fundamental Duties (Article 51A) and everyday responsibilities with simple examples.
- **30 Real-Life Civic Scenarios**: Filterable across *Traffic Rules*, *Public Property*, *Discrimination*, *Voting*, *Consumer Complaints*, and *Environment* with problem statements and appropriate actions.
- **Government Services**: Step-by-step application instructions and copyable official links for **Aadhaar**, **PAN**, **Passport**, **Voter ID**, **Driving Licence**, **Ration Card**, and **Certificates (Income, Caste, Birth, Domicile)**.
- **100-Question Interactive Quiz**: Categorized across *Civic Rights*, *Civic Duties*, *Government Services*, and *Indian Constitution*, with instant feedback, results summary, total marks, percentage, explanations, and restart option.
- **Bookmarks & Offline Notes**: Permanent local persistence via `shared_preferences`, ready to integrate with Firebase Firestore.
- **Notifications & Daily Facts**: Rotating daily civic facts with persistent optional toggles for facts, learning reminders, and quiz alerts.
- **Profile Page**: User details, learning progress bars, quiz history, bookmarks, notes, and account settings.
- **Themes & Multilingual Support**: Light Mode / Dark Mode and **English**, **தமிழ் (Tamil)**, and **हिन्दी (Hindi)** translations.

---

## Technologies Used

- **Framework**: Flutter 3.50.4 (Material 3)
- **Language**: Dart 3.14.4
- **Typography**: `google_fonts` (`Plus Jakarta Sans`)
- **Local Storage**: `shared_preferences`
- **Version Control**: Git & GitHub
- **Target Platform**: Android

---

## Project Structure

```text
civiscene-app/
├── android/
├── lib/
│   ├── data/
│   │   └── quiz_questions.dart
│   ├── l10n/
│   │   └── app_strings.dart
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── auth_widgets.dart
│   │   │   ├── forgot_password_screen.dart
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── bookmarks_screen.dart
│   │   ├── civic_duties_screen.dart
│   │   ├── civic_rights_screen.dart
│   │   ├── government_services_screen.dart
│   │   ├── home_dashboard.dart
│   │   ├── notes_screen.dart
│   │   ├── notifications_screen.dart
│   │   ├── onboarding_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── quiz_screen.dart
│   │   ├── scenarios_screen.dart
│   │   └── splash_screen.dart
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── bookmark_service.dart
│   │   ├── local_storage_service.dart
│   │   ├── notification_service.dart
│   │   └── settings_service.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── widgets/
│   │   └── bookmark_button.dart
│   └── main.dart
├── test/
│   └── widget_test.dart
└── pubspec.yaml
```

---

## Screenshots

> Add app screenshots inside a `screenshots/` folder and link them below:

| Splash Screen | Home Dashboard | Civic Rights | Quiz & Results |
| :---: | :---: | :---: | :---: |
| *Add image* | *Add image* | *Add image* | *Add image* |

---

## Installation Instructions

1. **Prerequisites**:
   - Install [Flutter SDK](https://docs.flutter.dev/get-started/install)
   - Install Android Studio (with Android SDK & Command-line Tools)

2. **Clone the repository**:
   ```bash
   git clone https://github.com/prethiga16/civiscene-app.git
   cd civiscene-app
   ```

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Run the application**:
   ```bash
   flutter run
   ```

5. **Run tests**:
   ```bash
   flutter test
   ```

---

## APK Build & Installation Steps

1. **Build the release APK**:
   ```bash
   flutter build apk --release
   ```
   The generated APK will be located at:
   ```text
   build/app/outputs/flutter-apk/app-release.apk
   ```

2. **Install on an Android device**:
   - Transfer `app-release.apk` to your Android phone.
   - Open the file and allow **Install from unknown sources** if prompted.
   - Tap **Install**, then open **Civiscene** from your app drawer.

---

## Demo Account

- **Email**: `demo@civiscene.app`
- **Password**: `Password123`
