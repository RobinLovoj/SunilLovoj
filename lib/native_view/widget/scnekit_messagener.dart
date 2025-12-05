import 'package:flutter/services.dart';

class SceneKitController {
  static const MethodChannel _channel = MethodChannel('scene_kit_view/0');

  static void listenForLogs() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == "logMessage") {
        print("🔵 Native Log: ${call.arguments}");
      }
    });
  }

  static String getSelectedModel() {
    String selectedModel = "";
    _channel.setMethodCallHandler((call) async {
      if (call.method == "selectedModel") {
        selectedModel = call.arguments;
      }
    });
    return selectedModel;
  }

  Future<void> updateTiling(double tileX, double tileY, double rotation) async {
    print("Arguments received from Flutter: $tileX, $tileY, $rotation");
    await _channel.invokeMethod('updateTiling', {
      'tileX': tileX,
      'tileY': tileY,
      'rotation': rotation,
    }).catchError((e) {
      print("Arguments received from Flutter: $e");
    });
  }
}
