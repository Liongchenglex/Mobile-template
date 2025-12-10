Lingotune Flutter + Firebase Starter
===================================

Opinionated Flutter scaffold focused on an iOS-first Firebase app. Includes a basic navigation shell, feature-based folders, and a Firebase bootstrap hook.

Getting started
---------------

1) Install Flutter (3.19+ recommended) and the FlutterFire CLI.  
2) From the repo root, run:
```
flutter pub get
flutterfire configure
```
3) Replace the placeholder options in `lib/core/firebase/firebase_initializer.dart` with the generated `DefaultFirebaseOptions` import.
4) Launch on an iOS simulator or device:
```
flutter run -d macos # or -d ios for simulator/device
```

What you get
------------

- Feature-first folder structure with shared components extracted to `lib/shared`.
- Centralized Firebase initialization and routing.
- Minimal theming scaffold for quick brand tweaks.

Notes
-----

- This is a starter, not a full auth flow. Swap `AuthRepository` with your own implementation (email/password, Apple Sign-In, etc.).
- Keep secrets out of source control; rely on `GoogleService-Info.plist` and environment-specific Firebase options.
