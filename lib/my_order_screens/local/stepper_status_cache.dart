import 'package:shared_preferences/shared_preferences.dart';

class StepperStatusCache {
  static String _key(String storeId, String orderNumber, String productId) =>
      'stepper:${storeId}:${orderNumber}:${productId}';

  static Future<void> saveStep({
    required String storeId,
    required String orderNumber,
    required String productId,
    required int step,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_key(storeId, orderNumber, productId), step);
    } catch (_) {}
  }

  static Future<int?> getStep({
    required String storeId,
    required String orderNumber,
    required String productId,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getInt(_key(storeId, orderNumber, productId));
    } catch (_) {
      return null;
    }
  }

  static Future<void> clearStep({
    required String storeId,
    required String orderNumber,
    required String productId,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key(storeId, orderNumber, productId));
    } catch (_) {}
  }
} 