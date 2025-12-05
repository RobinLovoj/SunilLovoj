import 'package:flutter/foundation.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class OneSignalNoti {
  Future<void> initPlatformState() async {
    OneSignal.Debug.setLogLevel(kDebugMode ? OSLogLevel.error : OSLogLevel.none);
    OneSignal.initialize(AppConstData.ONESIGNAL_APP_ID);
    OneSignal.User.pushSubscription.addObserver((state) async {
      await SecureStorage().writeSecureData(key: StorageKey.ONE_SIGNAL_PLAYER_ID, value: state.current.id!);
      await SecureStorage().writeSecureData(key: StorageKey.ONE_SIGNAL_TOKEN, value: state.current.token!);
    });

    OneSignal.Notifications.addForegroundWillDisplayListener((noti) {
      debugPrint("Notification Recieved ${noti.notification}");
    });
    OneSignal.Notifications.addClickListener((noti) {
      debugPrint("Notification Clicked ${noti.notification}");
    });
    OneSignal.Notifications.addPermissionObserver((permission) async {
      if (!permission) {
        debugPrint("User Disabled Notification");
        final status = await [Permission.notification].request();
        debugPrint("Re-requested Notification Persmission: $status");
      }
    });

  }



  void addEmailandPhone({String? email, String? phone}) {
    if (email != null &&
        email.toString().trim().isNotEmpty &&
        RegExp(
          r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$',
        ).hasMatch(email)) {
      try {
        OneSignal.User.addEmail(email);
        print("Adding Email : $email");
      } catch (e) {
        debugPrint("OneSingalError $e");
      }
    }
    if (phone != null && phone.toString().trim().isNotEmpty) {
      try {
        OneSignal.User.addSms(phone);
        print("Adding Phone : $phone");
      } catch (e) {
        debugPrint("OneSingalError $e");
      }
    }
  }

  void Login({
    String? userId,
    String? username,
    String? role,
  }) {
    if (userId != null) {
      try {
        OneSignal.login(userId);
        print("Login OneSingal : $userId");
      } catch (e) {
        debugPrint("OneSingalError $e");
      }
    }
    if (username != null && role != null) {
      try {
        OneSignal.User.addAlias(role, username);
        print("Adding Alias {$role : $username}");
      } catch (e) {
        debugPrint("OneSingalError $e");
      }
    }
  }
}
