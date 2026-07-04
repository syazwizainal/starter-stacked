// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// StackedLocatorGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs, implementation_imports, depend_on_referenced_packages

import 'package:stacked_services/src/bottom_sheet/bottom_sheet_service.dart';
import 'package:stacked_services/src/dialog/dialog_service.dart';
import 'package:stacked_services/src/navigation/navigation_service.dart';
import 'package:stacked_shared/stacked_shared.dart';

import '../services/analytics_service.dart';
import '../services/api/api_service.dart';
import '../services/connectivity_service.dart';
import '../services/local_storage_service.dart';
import '../services/push_notification_service.dart';
import '../services/remote_config_service.dart';

final locator = StackedLocator.instance;

Future<void> setupLocator(
    {String? environment, EnvironmentFilter? environmentFilter}) async {
// Register environments
  locator.registerEnvironment(
      environment: environment, environmentFilter: environmentFilter);

// Register dependencies
  locator.registerLazySingleton(() => BottomSheetService());
  locator.registerLazySingleton(() => DialogService());
  locator.registerLazySingleton(() => NavigationService());
  final localStorageService = LocalStorageService();
  await localStorageService.init();
  locator.registerSingleton(localStorageService);

  locator.registerLazySingleton(() => AnalyticsService());
  final pushNotificationService = PushNotificationService();
  await pushNotificationService.init();
  locator.registerSingleton(pushNotificationService);

  final remoteConfigService = RemoteConfigService();
  await remoteConfigService.init();
  locator.registerSingleton(remoteConfigService);

  locator.registerLazySingleton(() => ConnectivityService());
  locator.registerLazySingleton(() => ApiService());
}
