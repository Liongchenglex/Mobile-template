import 'dart:async';

import 'package:flutter/material.dart';

import 'app.dart';
import 'core/firebase/firebase_initializer.dart';

Future<void> bootstrap() async {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };

  await runZonedGuarded(() async {
    await FirebaseInitializer.initialize();
    runApp(const App());
  }, (error, stack) {
    // TODO: hook crash reporting here (e.g., Firebase Crashlytics)
    debugPrint('Uncaught zone error: $error');
  });
}
