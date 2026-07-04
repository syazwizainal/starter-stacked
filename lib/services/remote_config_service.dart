import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;

  Future<void> init() async {
    try {
      await _remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(hours: 1), // Use Duration.zero during dev
      ));

      await _remoteConfig.setDefaults(const {
        "show_new_feature": false,
      });

      await _remoteConfig.fetchAndActivate();
    } catch (e) {
      debugPrint('Unable to fetch remote config. Cached or default values will be used');
      debugPrint(e.toString());
    }
  }

  bool get showNewFeature => _remoteConfig.getBool('show_new_feature');
}
