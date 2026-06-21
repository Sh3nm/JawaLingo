<div align="center">
  <h1>ꦗ JawaLingo</h1>
  <p><b>A gamified mobile app for learning the Javanese script (Aksara Jawa) — interactive lessons, stroke-by-stroke writing practice, quizzes, and progress tracking, built with Flutter.</b></p>

  <a href="https://flutter.dev/"><img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" /></a>
  <a href="https://dart.dev/"><img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" /></a>
  <a href="https://riverpod.dev/"><img src="https://img.shields.io/badge/Riverpod-0A7EA4?style=for-the-badge&logo=flutter&logoColor=white" /></a>
  <a href="https://pub.dev/packages/go_router"><img src="https://img.shields.io/badge/go__router-02569B?style=for-the-badge&logo=flutter&logoColor=white" /></a>
  <a href="https://www.android.com/"><img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" /></a>
  <a href="https://developer.apple.com/ios/"><img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white" /></a>
</div>

<br/>

> **Note:** JawaLingo is currently an **offline, front-end prototype**. All content (lessons, quizzes, progress, user profile) is served from local mock data — there is no backend, account server, or persistence beyond the device yet. The focus of this release is the full UI/UX flow and learning experience as defined in the Figma prototype.

---

<div align="center">
  <img src="assets/images/splash_Screen.png" alt="JawaLingo splash screen" width="280" />
</div>

JawaLingo helps Indonesian learners read and write **Aksara Jawa** through a Duolingo-style experience: bite-sized lesson modules (Aksara Nglegena, Sandhangan, Pasangan, and more), an interactive tracing canvas for writing practice, multi-level quizzes with instant feedback, and a progress dashboard with XP, streaks, and a 7-day accuracy chart.

---

## Features

| Area | What it does |
|------|--------------|
| **Splash & Onboarding** | Animated splash with the *Caraka* mascot, multi-step onboarding, and daily-goal selection. |
| **Auth** | Register and Login screens (mock auth — no real backend) with password visibility toggles and terms acceptance. |
| **Home / Lobby** | Personalized dashboard: current level, XP, streak, and quick entry points to learning and quizzes. |
| **Learn** | Lesson modules grouped by topic. Each module opens flippable lesson cards showing the character (aksara), pronunciation, description, examples, tips, and warnings. |
| **Writing Practice** | A `CustomPainter` + `GestureDetector` tracing canvas for practicing aksara strokes — no external signature-pad package. |
| **Quiz** | Four levels (Pemula, Menengah, Tantangan Waktu, Master) with a countdown, multiple-choice questions, per-question feedback, and a results screen with scoring/stars. |
| **Progress** | Dashboard with XP, streaks, a 7-day accuracy chart (`fl_chart`), and a streak calendar (`table_calendar`). |
| **Profile** | User profile with settings (notifications, dark mode, sound), and a logout confirmation modal. |

---

## Architecture

JawaLingo follows a **feature-first** layout. Each feature owns its `view` (screens/widgets) and, where it has logic, its `state` (Riverpod notifiers). Shared building blocks live under `core/`, and all content comes from `data/`.

```mermaid
flowchart TD
    subgraph App["App Shell"]
        MAIN["main.dart\nProviderScope + MaterialApp.router"]
        ROUTER["go_router\napp_router.dart"]
        SHELL["AppShell\nbottom navigation"]
    end

    subgraph Core["core/"]
        THEME["theme\ncolors · text styles · spacing"]
        WIDGETS["shared widgets\nbuttons · progress bar · xp badge · step dots"]
    end

    subgraph Data["data/"]
        MODELS["models\nUser · Module · Quiz · ProgressEntry"]
        MOCK["mock_data.dart\nlessons · quizzes · progress"]
    end

    subgraph Features["features/"]
        F1["splash · onboarding · goal_selection"]
        F2["auth (state)"]
        F3["home · learn"]
        F4["quiz (state)"]
        F5["progress · profile"]
    end

    MAIN --> ROUTER --> SHELL
    SHELL --> Features
    Features --> Core
    Features --> Data
    MOCK --> MODELS
```

**Key design decisions:**
- **State management:** `flutter_riverpod` with hand-written `Notifier` / `NotifierProvider` classes (no codegen) — e.g. `QuizSessionNotifier`, auth visibility/terms notifiers.
- **Navigation:** declarative routing via `go_router`, including a `ShellRoute` that wraps the main tabs (Home, Learn, Quiz, Progress, Profile) in a shared `AppShell` with bottom navigation. Nested routes handle deep links like `/learn/:moduleId/write/:cardId` and `/quiz/:levelId/question/:questionId/feedback`.
- **Typography:** `google_fonts` for Latin UI text plus a Javanese-capable font so aksara such as `ꦲ ꦤ ꦕ ꦫ ꦏ` render correctly.
- **Writing practice:** built from scratch with `CustomPainter` + `GestureDetector` instead of a third-party signature library.
- **Data layer:** fully offline. All lessons, quizzes, and progress are defined in `lib/data/mock/mock_data.dart` and typed via plain Dart models.
- **Theme:** centralized design tokens (`AppColors`, `AppTextStyles`, `AppSpacing`) derived from the Figma reference (primary green `#58CC02`, accent palette, neutrals).

---

## Tech Stack

| Layer | Choice |
|-------|--------|
| Framework | Flutter (stable channel), Dart 3 null-safety (SDK `^3.11.5`) |
| State | `flutter_riverpod` ^2.6.1 |
| Routing | `go_router` ^14.6.2 |
| Charts | `fl_chart` ^0.69.2 (7-day accuracy) |
| Calendar | `table_calendar` ^3.1.3 (streak) |
| Fonts | `google_fonts` ^6.2.1 |
| Local storage | `shared_preferences` ^2.3.4 |
| Icons | `cupertino_icons`, Material Icons |
| Launcher icon | `flutter_launcher_icons` (generated from the mascot) |
| Lints | `flutter_lints` ^6.0.0 |

---

## Project Structure

```
lib/
├── main.dart                 # entry point — ProviderScope + MaterialApp.router
├── core/
│   ├── theme/                # app_colors, app_text_styles, app_theme, app_spacing
│   ├── router/               # app_router.dart (go_router config)
│   └── widgets/              # app_shell, app_button, progress_bar, xp_badge, step_dots, ...
├── data/
│   ├── models/               # user, module, quiz, progress_entry
│   └── mock/                 # mock_data.dart (all offline content)
└── features/                 # one folder per domain
    ├── splash/
    ├── onboarding/
    ├── goal_selection/
    ├── auth/                 # login, register (+ state)
    ├── home/
    ├── learn/                # module list, lesson cards, writing practice (+ tracing canvas)
    ├── quiz/                 # level, countdown, question, feedback, result (+ session state)
    ├── progress/
    ├── profile/
    └── shared/               # cross-feature providers
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel) with Dart 3.
- An Android or iOS device/emulator, or Chrome for web.
- Verify your setup with `flutter doctor`.

### Run from source

```bash
git clone <your-repo-url>
cd jawalingo

flutter pub get
flutter run
```

To pick a specific target:

```bash
flutter devices            # list available devices
flutter run -d chrome      # web
flutter run -d <deviceId>  # specific Android/iOS device
```

### Build a release

```bash
flutter build apk --release    # Android  -> build/app/outputs/flutter-apk/
flutter build ios --release    # iOS (requires Xcode + signing)
```

### Regenerate launcher icons

The launcher icon is generated from the JawaLingo mascot (`assets/app_icon.png`).

```bash
dart run flutter_launcher_icons
```

---

## Try the App (APK)

A prebuilt Android package, **`JawaLingo.apk`**, is available for quick testing without building from source.

1. Copy `JawaLingo.apk` to your Android device.
2. Enable **Install from unknown sources** in your device settings.
3. Tap the APK to install, then open **JawaLingo**.

> The freshly built artifact is produced at `build/app/outputs/flutter-apk/JawaLingo.apk` after running `flutter build apk --release`.

---

## Roadmap

JawaLingo is an evolving prototype. Planned and potential directions:

- [ ] **Backend & accounts** — real authentication, cloud sync, and cross-device progress.
- [ ] **Persistence** — save XP, streaks, and completed lessons locally (`shared_preferences` / local DB) so progress survives restarts.
- [ ] **More content** — complete the full Aksara set (all Nglegena, Sandhangan, Pasangan, Angka/numerals, and Aksara Murda).
- [ ] **Smarter writing practice** — stroke-order validation and scoring on the tracing canvas.
- [ ] **Audio** — native pronunciation playback for each character.
- [ ] **Adaptive quizzes** — spaced repetition and difficulty that adapts to performance.
- [ ] **Gamification** — achievements/badges, leaderboards, and daily-goal reminders/notifications.
- [ ] **Settings that ship** — working dark mode, language switching, and sound controls (currently UI placeholders).
- [ ] **Localization** — full English/Indonesian UI toggle.
- [ ] **Testing & CI** — widget/unit test coverage and an automated lint + test pipeline.

---

## Scope (Current Release)

Fully built and functional UI flows: **Splash, Onboarding, Daily-Goal Selection, Register, Login, Home/Lobby, Learn (module list & lesson cards), Aksara Writing Practice, Quiz (level select, countdown, question, feedback, result), Progress Dashboard, and Profile.** Some secondary screens (forgot password, legal pages, language/password settings) are intentionally "coming soon" placeholders.

---

## Acknowledgements

- UI/UX based on the team's **Figma prototype**.
- Mascot: **Caraka**, the JawaLingo guide.
- Built with the Flutter and Dart open-source ecosystem.
