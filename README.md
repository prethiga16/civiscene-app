# Civiscene

**Know Your Rights. Understand Your Duties.**

---

## 1. App Description

**Civiscene** is a modern, offline-first Flutter mobile application designed to make civic education, constitutional awareness, and essential public service guidance simple, interactive, and accessible for every citizen of India.

In everyday life, many people encounter situations—whether on the road, in a marketplace, at a polling booth, or while applying for a government document—where knowing their legal rights and civic responsibilities makes a real difference. Official legal texts and fragmented government portals are often difficult to navigate or understand. **Civiscene** solves this problem by bringing reliable, plain-language civic knowledge together in one beautifully designed orange-and-white Material 3 mobile experience.

Through Civiscene, users can:
- **Understand Constitutional Protections**: Explore all **6 Fundamental Rights** of India (Articles 14–32), the **Right to Education** (Article 21A / RTE Act, 2009), **Consumer Rights** (Consumer Protection Act, 2019), and the **Right to Information** (RTI Act, 2005) — complete with simple explanations, real-world examples, and accurate legal references.
- **Practice Civic Responsibilities**: Learn **Fundamental Duties** under **Article 51A** alongside everyday civic habits such as responsible voting, traffic safety, cleanliness, and tax compliance.
- **Navigate Real-Life Situations**: Work through **30 interactive civic scenarios** spanning *Traffic Rules*, *Public Property*, *Discrimination*, *Voting*, *Consumer Complaints*, and *Environment*, choosing responses and learning the appropriate legal or civic action immediately.
- **Access Government Services Easily**: Follow clear, step-by-step application guides with copyable official links for **Aadhaar**, **PAN**, **Passport**, **Voter ID (EPIC)**, **Driving Licence**, **Ration Card**, and **Certificates (Birth, Income, Caste, Domicile)**.
- **Test & Retain Knowledge**: Take a **100-question multiple-choice quiz** covering *Civic Rights*, *Civic Duties*, *Government Services*, and the *Indian Constitution*, with instant feedback, detailed results, percentage scores, answer explanations, and a restart option.
- **Personalize Their Learning**: Save favourite items with **permanent bookmarks**, write **offline study notes**, toggle **daily civic facts and reminders**, switch between **Light and Dark modes**, and use the app in **English, தமிழ் (Tamil), and हिन्दी (Hindi)**.

Every educational module, scenario, and quiz question is bundled directly inside the app so **Civiscene works completely offline**, ensuring uninterrupted access even in low-connectivity areas.

---

## 2. Technical Flow

Civiscene follows a clean, modular Flutter architecture with singleton state services backed by persistent local storage (`SharedPreferences`).

```mermaid
flowchart TD
    Start["App Launch (main.dart)"] --> Init["Initialize Services: Bookmarks, Notifications, Settings, Local Storage"]
    Init --> Splash["Splash Screen (Logo, Tagline & Loading Animation)"]
    Splash --> Onboard["3-Screen Onboarding (Skip / Next / Get Started)"]
    Onboard --> Auth["Authentication Flow (Login / Register / Forgot Password)"]
    Auth --> Shell["MainShell (5-Tab Bottom Navigation)"]

    Shell --> Home["Home Dashboard (Welcome, Live Search, Quick Access)"]
    Shell --> Explore["Explore Tab (Category Filter Chips & Topic Grid)"]
    Shell --> Scenarios["Scenarios Tab (30 Interactive Cases)"]
    Shell --> Quiz["Quiz Tab (100 MCQs + Results & Review)"]
    Shell --> Profile["Profile Tab (Details, Progress, History, Settings)"]

    Home --> Rights["Civic Rights Screen"]
    Home --> Duties["Civic Duties Screen"]
    Home --> Services["Government Services Screen"]
    Home --> Notif["Notifications & Daily Facts"]

    Profile --> Bookmarks["Saved Bookmarks (Offline)"]
    Profile --> Notes["My Notes (Offline)"]
    Profile --> Settings["Theme (Light/Dark) & Language (EN/TA/HI)"]
```

### Layer-by-Layer Breakdown
1. **Startup & Persistence Initialization (`lib/main.dart`)**
   - `WidgetsFlutterBinding.ensureInitialized()` runs before initializing:
     - `BookmarkService` (saved rights, duties, services, scenarios)
     - `NotificationService` (optional daily facts, learning reminders, quiz alerts)
     - `SettingsService` (Light/Dark theme mode + English/Tamil/Hindi locale)
     - `LocalStorageService` (personal offline notes & learning progress, with a Firebase-ready hook)
2. **Entry & Authentication Flow**
   - **Splash Screen** → Smooth fade transition to **Onboarding Screen** (3 slides) → **Login / Registration / Forgot Password** with client-side form validation (`AuthValidators`) and in-memory `AuthService` (demo account: `demo@civiscene.app` / `Password123`).
3. **Navigation & State Management**
   - `MainShell` uses `AnimatedSwitcher` for smooth transitions across the 5 tabs: **Home**, **Explore**, **Scenarios**, **Quiz**, and **Profile**.
   - Services extend `ChangeNotifier` and rebuild UI widgets reactively via `ListenableBuilder`.
4. **Offline Data & Localization**
   - All rights, duties, government services, 30 scenarios, and 100 quiz questions (`lib/data/quiz_questions.dart`) are bundled locally in Dart for instant offline access.
   - `AppStrings` (`lib/l10n/app_strings.dart`) provides translations for English (`en`), Tamil (`ta`), and Hindi (`hi`).
5. **Theming & Platform Target**
   - Material 3 light and dark themes (`lib/theme/app_theme.dart`) built with `Plus Jakarta Sans` (`google_fonts`) and an orange-and-white visual identity.
   - Configured for **Android** (`com.civiscene.app`) with Gradle release builds (`app-release.apk`).

---

## 3. End Users

Civiscene is built for a broad audience across India who benefit from clear, accessible civic and constitutional knowledge:

| User Group | How Civiscene Helps Them |
| :--- | :--- |
| **Students & Youth** | Learn Fundamental Rights, Duties, and the Indian Constitution through simple explanations, real-life scenarios, and a 100-question quiz—ideal for school/college civics and exam preparation. |
| **First-Time Voters** | Understand voting responsibilities, verify voter IDs (`Form 6`), recognize electoral offences, and learn how to make informed democratic choices. |
| **Everyday Citizens & Families** | Quickly find official steps and links for Aadhaar, PAN, Passport, Voter ID, Driving Licence, Ration Card, and essential certificates without confusion or middlemen. |
| **Consumers** | Know their legal protections under the Consumer Protection Act, 2019 (defective products, MRP overcharging, expired goods, misleading ads) and how to seek redressal. |
| **Community Volunteers & Educators** | Use the 30 scenario cards, daily civic facts, bookmarks, and offline notes to run awareness drives, workshops, and classroom discussions. |
| **Regional & Low-Connectivity Users** | Navigate the app comfortably in **English, Tamil, or Hindi**, with **100% offline access** to all educational modules. |

---

## Quick Setup & APK

```bash
git clone https://github.com/prethiga16/civiscene-app.git
cd civiscene-app
flutter pub get
flutter run
```

To build the Android release APK:
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`
