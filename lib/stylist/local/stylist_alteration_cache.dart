import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';

class StylistAlterationCache {
  static const String _prefix = 'stylist_alteration_';

  static Future<void> saveAlterations({required String orderId, required List<OrderAlterationProduct> items}) async {
    if (orderId.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final key = '$_prefix$orderId';
    final data = items.map((e) => e.toJson()).toList();
    await prefs.setString(key, jsonEncode(data));
  }

  static Future<List<OrderAlterationProduct>> loadAlterations({required String orderId}) async {
    if (orderId.isEmpty) return <OrderAlterationProduct>[];
    final prefs = await SharedPreferences.getInstance();
    final key = '$_prefix$orderId';
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return <OrderAlterationProduct>[];
    try {
      final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
      return list.map((e) => OrderAlterationProduct.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    } catch (_) {
      return <OrderAlterationProduct>[];
    }
  }

  static Future<void> clear({required String orderId}) async {
    if (orderId.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final key = '$_prefix$orderId';
    await prefs.remove(key);
  }
} 