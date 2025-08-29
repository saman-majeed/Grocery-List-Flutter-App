// File: lib/firebase_options.dart
// GENERATED-LIKE TEMPLATE (safe to hand-edit with your own values)

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  /// Returns the FirebaseOptions for the current platform.
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      // If you add Linux later, add a linux constant and return it here.
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  /// ===== Fill these with your real values =====
  /// You can copy them from Firebase Console (Project settings → Your apps),
  /// or let `flutterfire configure` regenerate this file automatically.

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCZ4OWTpWHQXOQL6zkxdRXiqYHTCfnjIxQ',
    appId: '1:359417093829:web:7521d58481402aa2919aac',
    messagingSenderId: '359417093829',
    projectId: 'grocery-to-do-list-app',
    authDomain: 'grocery-to-do-list-app.firebaseapp.com',
    storageBucket: 'grocery-to-do-list-app.firebasestorage.app',
    measurementId: 'G-8TNXS42WNS',
  );

  // WEB

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBjn_4ZyXIE1Md5yj8q3IK0L23EVW7TbQg',
    appId: '1:359417093829:android:516cd8037a77cb72919aac',
    messagingSenderId: '359417093829',
    projectId: 'grocery-to-do-list-app',
    storageBucket: 'grocery-to-do-list-app.firebasestorage.app',
  );

  // ANDROID

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC6MKFNF9PcUPYHLzK5gwDPXkMHRZGO3aA',
    appId: '1:359417093829:ios:1a728ee10ea5576c919aac',
    messagingSenderId: '359417093829',
    projectId: 'grocery-to-do-list-app',
    storageBucket: 'grocery-to-do-list-app.firebasestorage.app',
    iosBundleId: 'com.example.groceryApp',
  );

  // iOS

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyC6MKFNF9PcUPYHLzK5gwDPXkMHRZGO3aA',
    appId: '1:359417093829:ios:1a728ee10ea5576c919aac',
    messagingSenderId: '359417093829',
    projectId: 'grocery-to-do-list-app',
    storageBucket: 'grocery-to-do-list-app.firebasestorage.app',
    iosBundleId: 'com.example.groceryApp',
  );

  // macOS (often same values as iOS if you registered a macOS app)

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCZ4OWTpWHQXOQL6zkxdRXiqYHTCfnjIxQ',
    appId: '1:359417093829:web:159231974a5626d9919aac',
    messagingSenderId: '359417093829',
    projectId: 'grocery-to-do-list-app',
    authDomain: 'grocery-to-do-list-app.firebaseapp.com',
    storageBucket: 'grocery-to-do-list-app.firebasestorage.app',
    measurementId: 'G-37NSB4SWZW',
  );

  // Windows (desktop)
}