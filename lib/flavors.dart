import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'firebase_options_stag.dart';
import 'firebase_options_prod.dart';

enum Flavor {
  staging,
  production,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.staging:
        return 'UniConfess Staging';
      case Flavor.production:
        return 'UniConfess';
    }
  }

  static String get baseUrl {
    return dotenv.env['BASE_URL'] ?? '';
  }

  static FirebaseOptions get firebaseOptions {
    switch (appFlavor) {
      case Flavor.staging:
        return DefaultFirebaseOptionsStag.currentPlatform;
      case Flavor.production:
        return DefaultFirebaseOptionsProd.currentPlatform;
    }
  }
}
