// File generated manually to bypass flutterfire configure bug.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options_stag.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptionsStag.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptionsStag {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptionsStag have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptionsStag have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptionsStag have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptionsStag are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBdR9WuIpqVWanC-Sh_OMfG73eJe0YJMIg',
    appId: '1:601793985992:android:61bbed346f96e1326b14fd',
    messagingSenderId: '601793985992',
    projectId: 'uniconfess-stag',
    storageBucket: 'uniconfess-stag.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDUb5dibFUr_pmxzZGdBXQ17R47VAnjDvY',
    appId: '1:601793985992:ios:48bba1bbd4457d1b6b14fd',
    messagingSenderId: '601793985992',
    projectId: 'uniconfess-stag',
    storageBucket: 'uniconfess-stag.firebasestorage.app',
    iosBundleId: 'com.uniconfess.staging',
    iosClientId: '601793985992-c05q4f8t7oklvu0ac0tafquor5gqkjvr.apps.googleusercontent.com',
  );

  static const FirebaseOptions macos = ios;
}
