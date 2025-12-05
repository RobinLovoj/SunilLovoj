// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:lovoj/app/app_dynamic_links/app_dynamic_links.dart';

class AppNavigatorObserver extends NavigatorObserver {
  @override
  void didStartUserGesture(Route route, Route? previousRoute) {
    debugPrint("User Gesture Detatected to Navigate: ${route.settings.name} ${previousRoute?.settings.name}");
    route_history.value = route.settings.name;
    route_history.notifyListeners();
    super.didStartUserGesture(route, previousRoute);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    debugPrint("On Route Replace to:  ${newRoute?.settings.name} ${oldRoute?.settings.name}");
    route_history.value = newRoute?.settings.name;
    route_history.notifyListeners();
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    route_history.value = route.settings.name;
    route_history.notifyListeners();
    debugPrint('did push route to: ${route.settings.name}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    route_history.value = route.settings.name;
    route_history.notifyListeners();
    debugPrint('did pop route to: ${route.settings.name}');
  }
}
