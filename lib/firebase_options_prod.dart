// File generated manually to bypass flutterfire configure bug.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options_prod.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptionsProd.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptionsProd {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptionsProd have not been configured for web - '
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
          'DefaultFirebaseOptionsProd have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptionsProd have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptionsProd are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBWeifGSsldb0BI69jlYpvHd2UY0QLGH18',
    appId: '1:522260288896:android:f63a86f2c068bdccea9d65',
    messagingSenderId: '522260288896',
    projectId: 'uniconfess-prod',
    storageBucket: 'uniconfess-prod.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDuwOs7oLCpNT7peAFTX_vv92-zgQtY8Ls',
    appId: '1:522260288896:ios:f4987adf05357581ea9d65',
    messagingSenderId: '522260288896',
    projectId: 'uniconfess-prod',
    storageBucket: 'uniconfess-prod.firebasestorage.app',
    iosBundleId: 'com.uniconfess.uc',
    iosClientId: '522260288896-0fbot5ul30goj591j2epshpd03qhogn4.apps.googleusercontent.com',
  );

  static const FirebaseOptions macos = ios;
}
