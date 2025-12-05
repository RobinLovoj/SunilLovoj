import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppConstData {
  static const String defaultImageUrl = 'https://lovoj.s3.amazonaws.com/LOVOJ.png';
  static const String defaultDescription = 'LOVOJ is Bespoke Clothing Aggregator Platform.';

  static const String authDataBaseName = 'authDataBase_box';
  static const String homeDataBaseName = 'homeDataBase_box';
  static const String ONESIGNAL_APP_ID = '094653a8-2bfa-49fa-8c17-08feb5d61e91';
  static const int CACHE_PERIODE = 7;
  static const String DYNAMIC_LINK_URI = 'https://lovojb2b.onelink.me/M4D5/qqhy9d1b';
  static const String GOOGLE_MAP_KEY = 'AIzaSyA5CS2ICUS6xlQiUYfrnqvY6u0qliSyGKA';

  static const String APP_RESTORE_STATE_ID = 'lovoj_business_restore_id';

  static Future<bool> isTablet(BuildContext context) async {
    bool isTab = false;
    if (Platform.isIOS) {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      if (iosInfo.model.toLowerCase() == "ipad") {
        isTab = true;
      } else {
        isTab = false;
      }
      return isTab;
    } else {
      var shortestSide = MediaQuery.of(context).size.shortestSide;
      if (shortestSide > 550) {
        isTab = true;
      } else {
        isTab = false;
      }
      return isTab;
    }
  }

  static String formatIndianCurrency(double amount) {
    final format = NumberFormat.decimalPattern('en_IN');
    return '₹${format.format(amount)}';
  }
}

extension IterableExtension<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    for (var element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}
