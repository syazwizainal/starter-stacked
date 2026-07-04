import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  FirebaseAnalyticsObserver getAnalyticsObserver() =>
      FirebaseAnalyticsObserver(analytics: _analytics);

  Future<void> logLogin() async {
    await _analytics.logLogin();
  }

  Future<void> logSignUp() async {
    await _analytics.logSignUp(signUpMethod: 'email');
  }

  Future<void> logPostCreated({bool hasImage = false}) async {
    await _analytics.logEvent(
      name: 'post_created',
      parameters: {'has_image': hasImage},
    );
  }

  Future<void> setUserProperties({required String userId}) async {
    await _analytics.setUserId(id: userId);
  }
}
