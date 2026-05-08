# Axiom

A premium intellectual growth tracker built with Flutter. Axiom helps you build disciplined study habits by tracking deep work sessions, projects, streaks, and milestones.

## Philosophy

Axiom is built around one idea: **intellectual growth is construction**. Every session is a brick. Every streak is a wall. Every milestone is a floor. The app counts your days, tracks your hours, and keeps your sessions honest.

## Features

- **Projects** — Organize learning into named projects (books, courses, skills) with category, goal, and difficulty
- **Deep Work Sessions** — Focused timer with honest time tracking
- **Reflection** — Post-session journaling: what you worked on, what you understood, what you produced
- **Focus Guard** — Detects when you leave the app during a session and shows a warning
- **Streaks** — Daily consecutive session tracking per project
- **Records** — 39 achievement milestones from "First Spark" (1h) to "Newtonian Force" (5000h)
- **Daily Quotes** — 48 rotating quotes from Aristotle, Seneca, Marcus Aurelius, Pascal, Newton, Euclid, and others
- **Inactivity Alerts** — Motivational re-engagement after 24h of inactivity
- **Reset Construction** — Start your construction day count fresh while keeping history
- **Guided Tutorial** — 7-step onboarding on first launch
- **4 Languages** — English, Portuguese, Spanish, Italian
- **Dark/Light/System Theme** — Elegant dark and light modes with glass-morphism navbar

## Architecture

```
lib/
  main.dart              — App entry, AppShell with IndexedStack + tutorial overlay
  theme/
    axiom_theme.dart     — Dark/Light palettes, AxiomColors ThemeExtension
  l10n/
    strings.dart         — Manual localization (4 languages, ~200 keys each)
  models/
    project.dart         — Project model with JSON serialization
    session.dart         — DeepSession model
    milestone.dart       — 39 achievements with progress evaluation
    quotes.dart          — 48 quotes with seeded daily rotation
    distraction_guard.dart — GuardStatus enum
  services/
    data_store.dart      — Singleton ChangeNotifier, SharedPreferences persistence
    theme_provider.dart  — Theme mode persistence
    language_provider.dart — Language persistence
    tutorial_provider.dart — Tutorial state, focus alert, inactivity tracking
    inactivity_notifier.dart — Localized inactivity message pool
  screens/
    home_screen.dart     — Day counter, stats, project card, quote, action buttons
    projects_screen.dart — Project list with detail view
    session_screen.dart  — Timer, project selector, focus guard, reflection form
    timeline_screen.dart — Chronological session history
    settings_screen.dart — Theme, language, focus, reset, contact, about
    records_screen.dart  — Achievement gallery
    create_project_screen.dart — New project form
  widgets/
    glass_nav_bar.dart   — Floating frosted-glass bottom navigation
    tutorial_overlay.dart — Full-screen 7-step onboarding
```

## State Management

Singleton `ChangeNotifier` pattern — `DataStore`, `ThemeProvider`, `LanguageProvider`, and `TutorialProvider` are all singletons that notify listeners on change. UI rebuilds via `ListenableBuilder`.

## Persistence

All data stored locally via `SharedPreferences`:
- Projects and sessions as JSON strings
- Theme mode, language, tutorial seen flag, focus alert toggle
- Construction start date, last opened timestamp

## Getting Started

```bash
flutter pub get
flutter run
```

**Requirements:**
- Flutter SDK ^3.11.5
- iOS 12+ / Android 5.0+

## Dependencies

- `flutter` — SDK
- `shared_preferences` — Local key-value persistence
- `cupertino_icons` — iOS-style icons

## Contact

Suggestions, partnerships, improvements, or feedback:
**ealeff586@gmail.com**

## License

Private project. All rights reserved.
