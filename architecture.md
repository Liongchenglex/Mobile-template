Architecture Guide
===================

This repository is a lightweight Flutter + Firebase starter tuned for iOS first. The goal is to keep the folder layout opinionated but easy to extend as features grow.

Top-level layout
----------------

```
.
├── architecture.md            # This document
├── README.md                  # Quickstart and setup notes
├── pubspec.yaml               # Flutter/Firebase dependencies
├── analysis_options.yaml      # Lint rules (pedantic but gentle)
└── lib
    ├── main.dart              # Entry point wiring bootstrap() -> runApp
    ├── app.dart               # Root widget + navigation shell
    ├── bootstrap.dart         # Safe app startup (Firebase init, error hooks)
    ├── core
    │   ├── firebase
    │   │   └── firebase_initializer.dart  # Firebase.initializeApp wrapper
    │   ├── routing
    │   │   └── app_router.dart            # Simple route table
    │   └── theme
    │       └── app_theme.dart            # Colors, typography, theming helpers
    ├── shared
    │   ├── result.dart        # Lightweight success/failure value object
    │   └── widgets            # Cross-feature UI pieces
    │       └── primary_button.dart
    └── features
        ├── auth
        │   ├── data
        │   │   └── auth_repository.dart   # Contract + Firebase implementation
        │   └── presentation
        │       └── login_page.dart        # Example screen
        └── home
            └── presentation
                └── home_page.dart         # Placeholder post-login screen
```

Folder purposes
---------------

- `lib/main.dart`: Minimal entry point. Binds Flutter error handling to the bootstrap flow and launches the app.
- `lib/app.dart`: Root widget that wires theme + router. Think of it as the app shell.
- `lib/bootstrap.dart`: Central place for startup concerns (binding initialization, Firebase init, zone error logging). Add crash reporting hooks here.
- `lib/core/`: Shared platform- or app-level utilities.
  - `firebase/`: All Firebase setup code. Keep platform options and initialization helpers here.
  - `routing/`: Navigation primitives. Swap routers or add guard logic without touching features.
  - `theme/`: Colors, text styles, theme extensions.
- `lib/shared/`: Cross-feature building blocks.
  - `widgets/`: Reusable UI components.
  - `result.dart`: Small helper for passing success/error without throwing.
- `lib/features/`: Each feature owns its data/presentation layers.
  - `auth/`: Authentication-specific UI and data boundaries. Replace or extend `AuthRepository` as needed.
  - `home/`: Placeholder feature to demonstrate navigation after auth.

Extending the template
----------------------

- Add a new feature under `lib/features/<feature_name>/` with `data/`, `presentation/`, and optionally `domain/` for pure business logic.
- Keep Firebase-specific code inside `core/firebase` or a feature's `data` layer to isolate it from UI.
- When adding services, expose interfaces (abstract classes) in `data/` and keep implementations injectible for testing.

Firebase configuration
----------------------

- Run `flutterfire configure` to generate `firebase_options.dart`. Replace the placeholder in `lib/core/firebase/firebase_initializer.dart`.
- For iOS-first projects, confirm `ios/Runner/GoogleService-Info.plist` matches the correct Firebase app and bundle ID.

Testing guidance
----------------

- Unit-test pure Dart code (e.g., `shared` helpers, feature logic) without the Flutter engine.
- Widget tests can mount screens like `LoginPage` using mocked repositories.
- Use fake implementations of repositories to keep Firebase out of unit tests.
