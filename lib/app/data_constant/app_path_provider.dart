import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart' as pp;

class AppPathProvider {
  AppPathProvider._();

  static String? _path;

  static String get path {
    if (_path != null) {
      return _path!;
    } else {
      throw Exception('path not initialized');
    }
  }

  static Future<void> initPath() async {
    final dir = await pp.getApplicationDocumentsDirectory();
    _path = dir.path;
  }
}

class NetworktoBase64 {
  Future<String?> networkImageToBase64(String imageUrl) async {
    try {
      Dio dio = Dio();
      Response<Uint8List> response = await dio.get<Uint8List>(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.statusCode == 200 && response.data != null) {
        String base64String = base64Encode(response.data!.toList());
        return base64String;
      } else {
        debugPrint("Failed to load image: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Error converting image to base64: $e");
      return null;
    }
  }
}
