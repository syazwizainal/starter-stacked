import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uniconfess/app/app.bottomsheets.dart';
import 'package:uniconfess/app/app.dialogs.dart';
import 'package:uniconfess/app/app.locator.dart';
import 'package:uniconfess/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:uniconfess/services/analytics_service.dart';
import 'package:safe_device/safe_device.dart';
import 'package:provider/provider.dart';
import 'package:uniconfess/enums/connectivity_status.dart';
import 'package:uniconfess/services/connectivity_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'flavors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  F.appFlavor = Flavor.values.firstWhere(
    (e) => e.name == const String.fromEnvironment('FLAVOR'),
    orElse: () => Flavor.staging, // Default flavor if not provided
  );

  String envFile = F.appFlavor == Flavor.staging ? '.env.staging' : '.env.production';
  await dotenv.load(fileName: envFile);

  // Initialize Firebase
  await Firebase.initializeApp(
    options: F.firebaseOptions,
  );

  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await setupLocator();
  setupDialogUi();
  setupBottomSheetUi();

  bool jailbroken = false;
  try {
    jailbroken = await SafeDevice.isJailBroken;
  } catch (e) {
    jailbroken = true;
  }

  if (jailbroken) {
    runApp(const JailbrokenApp());
    return;
  }

  runApp(
    StreamProvider<ConnectivityStatus>(
      create: (context) => locator<ConnectivityService>().connectivityStream,
      initialData: ConnectivityStatus.offline,
      child: const MainApp(),
    ),
  );
}

class JailbrokenApp extends StatelessWidget {
  const JailbrokenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'Aplikasi ini tidak boleh dijalankan di peranti Jailbreak atau Root atas faktor keselamatan.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: F.title,
      initialRoute: Routes.bottomNavbarView,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorKey: StackedService.navigatorKey,
      navigatorObservers: [
        StackedService.routeObserver,
        locator<AnalyticsService>().getAnalyticsObserver(),
      ],
    );
  }
}
