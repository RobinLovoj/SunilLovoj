import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

class FirebaseAnalyticsServices {
  static final FirebaseAnalytics firebaseAnalytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver firebaseAnalyticsObserver = FirebaseAnalyticsObserver(
    analytics: firebaseAnalytics,
  );

  Future<void> setScreenTag({required String screenName, required String className}) async {
    await firebaseAnalytics
        .logScreenView(
      screenName: screenName,
      screenClass: className,
    )
        .then((_) {
      if (kDebugMode) {
        debugPrint("Logging Firebase Analytics --> Screen Tag $screenName is Set");
      }
    }).catchError((e) {
      if (kDebugMode) {
        debugPrint("Logging Firebase Analytics --> Screen Tag $screenName is Failed");
      }
    });
  }
}
