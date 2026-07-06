import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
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
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyASBZE-anBfkVawHqm-qf1AxWbpy1UEHHg',
    appId: '1:398617597709:web:a11f957f1b0c6084068244',
    messagingSenderId: '398617597709',
    projectId: 'aurimelis-dfd0d',
    authDomain: 'aurimelis-dfd0d.firebaseapp.com',
    storageBucket: 'aurimelis-dfd0d.appspot.com',
    measurementId: 'G-7ZTT3ZP76W',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyASBZE-anBfkVawHqm-qf1AxWbpy1UEHHg',
    appId: '1:398617597709:android:a11f957f1b0c6084068244', // Placeholder, usually different
    messagingSenderId: '398617597709',
    projectId: 'aurimelis-dfd0d',
    storageBucket: 'aurimelis-dfd0d.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyASBZE-anBfkVawHqm-qf1AxWbpy1UEHHg',
    appId: '1:398617597709:ios:a11f957f1b0c6084068244', // Placeholder, usually different
    messagingSenderId: '398617597709',
    projectId: 'aurimelis-dfd0d',
    storageBucket: 'aurimelis-dfd0d.appspot.com',
    iosBundleId: 'com.auris.auris_basketball_app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyASBZE-anBfkVawHqm-qf1AxWbpy1UEHHg',
    appId: '1:398617597709:ios:a11f957f1b0c6084068244', // Placeholder
    messagingSenderId: '398617597709',
    projectId: 'aurimelis-dfd0d',
    storageBucket: 'aurimelis-dfd0d.appspot.com',
    iosBundleId: 'com.auris.auris_basketball_app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyASBZE-anBfkVawHqm-qf1AxWbpy1UEHHg',
    appId: '1:398617597709:web:a11f957f1b0c6084068244',
    messagingSenderId: '398617597709',
    projectId: 'aurimelis-dfd0d',
    authDomain: 'aurimelis-dfd0d.firebaseapp.com',
    storageBucket: 'aurimelis-dfd0d.appspot.com',
    measurementId: 'G-7ZTT3ZP76W',
  );
}
