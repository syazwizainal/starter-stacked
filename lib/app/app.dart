import 'package:uniconfess/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:uniconfess/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:uniconfess/ui/views/home/home_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:uniconfess/ui/views/bottom_navbar/bottom_navbar_view.dart';
import 'package:uniconfess/services/local_storage_service.dart';
import 'package:uniconfess/services/analytics_service.dart';
import 'package:uniconfess/services/push_notification_service.dart';
import 'package:uniconfess/services/remote_config_service.dart';
import 'package:uniconfess/services/connectivity_service.dart';
import 'package:uniconfess/services/api/api_service.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: BottomNavbarView, initial: true),
    MaterialRoute(page: HomeView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    InitializableSingleton(classType: LocalStorageService),
    LazySingleton(classType: AnalyticsService),
    InitializableSingleton(classType: PushNotificationService),
    InitializableSingleton(classType: RemoteConfigService),
    LazySingleton(classType: ConnectivityService),
    LazySingleton(classType: ApiService),
// @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
  logger: StackedLogger(),
)
class App {}
