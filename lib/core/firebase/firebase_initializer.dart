import 'package:firebase_core/firebase_core.dart';

/// Centralizes Firebase initialization so it stays out of `main.dart`.
class FirebaseInitializer {
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    // TODO: Replace with generated options:
    // import 'firebase_options.dart';
    // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await Firebase.initializeApp();

    _initialized = true;
  }
}
