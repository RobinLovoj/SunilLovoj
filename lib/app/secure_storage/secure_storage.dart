import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SecureStorage {
  Future<void> writeSecureData({required String key, required String value}) async {
    final SharedPreferences storage = await SharedPreferences.getInstance();

    await storage.setString(key, value);
    debugPrint("Data stored");
  }

  Future<void> writeListSecureData({required String key, required List<String> value}) async {
    final SharedPreferences storage = await SharedPreferences.getInstance();

    await storage.setStringList(key, value);
    debugPrint("Data stored");
  }

  Future<String?> readSecureData({required String key}) async {
    final SharedPreferences storage = await SharedPreferences.getInstance();
    final encryptedValue = storage.getString(key);

    if (encryptedValue == null) {
      return null;
    }

    return encryptedValue;
  }

  Future<List<String>?> readListSecureData({required String key}) async {
    final SharedPreferences storage = await SharedPreferences.getInstance();
    final encryptedValue = storage.getStringList(key);

    if (encryptedValue == null) {
      return null;
    }

    return encryptedValue;
  }

  Future<void> deleteSecureData(String key) async {
    final SharedPreferences storage = await SharedPreferences.getInstance();
    await storage.remove(key);
  }
}

class StorageKey {
  static const TOKEN = 'token';
  static const USER_TYPE = 'user';
  static const ONBOARDING = 'onboarding';
  static const ONE_SIGNAL_PLAYER_ID = 'player_id';
  static const ONE_SIGNAL_TOKEN = 'onesignal_token';
  static const PROFILE_SKIP = 'profile_skip';
  static const PRODUCT_SETUP_LIST = 'product_setup_list';
  static const SETUP_COMPLETED = 'setup_completed';
  static const DEEP_HISTORY = 'deep_histoiry';
  static const CURRENT_APPOINTMENT = 'current_appointment';
}
