// import 'dart:math' as math;

// import 'package:three_js/three_js.dart' as three;
// import 'package:three_js_core/three_js_core.dart' as three_core;

// class Lights {
//   static final LightBounds bounds = LightBounds(
//     min: Dimension(x: -30.8, y: 90.2, z: -14.78),
//     max: Dimension(x: 29.87, y: 167.45, z: 16.11),
//   );

//   static final Dimension center = Dimension(
//     x: (bounds.min.x + bounds.max.x) / 2,
//     y: (bounds.min.y + bounds.max.y) / 2,
//     z: (bounds.min.z + bounds.max.z) / 2,
//   );

//   static final double scaleFactor = [
//     (bounds.max.x - bounds.min.x),
//     (bounds.max.y - bounds.min.y),
//     (bounds.max.z - bounds.min.z),
//   ].reduce(math.max);

//   final Map<String, three_core.Light> lights = {};

//   Lights();

//   void init({required three.Scene scene}) {
//     _setKeyLight(scene);
//     _setFillLight(scene);
//     _setBackLight(scene);
//     _setAmbientLight(scene);
//   }

//   void _setKeyLight(three.Scene scene) {
//     var keyLight = three_core.DirectionalLight(0xffffff, 2);
//     keyLight.name = 'Dir. Light';
//     keyLight.position.setValues(
//       center.x + scaleFactor * 2,
//       center.y + scaleFactor * 2,
//       center.z + scaleFactor * 2,
//     );
//     // keyLight.castShadow = true;
//     _setupShadow(keyLight, scene);
//     lights['keyLight'] = keyLight;
//   }

//   void _setFillLight(three.Scene scene) {
//     var fillLight = three_core.DirectionalLight(0xffffff, 2);
//     fillLight.name = 'Dir. Light';
//     fillLight.position.setValues(
//       center.x - scaleFactor * 1.5,
//       center.y + scaleFactor,
//       center.z + scaleFactor,
//     );
//     scene.add(fillLight);
//     lights['fillLight'] = fillLight;
//   }

//   void _setBackLight(three.Scene scene) {
//     var backLight = three_core.DirectionalLight(0xffffff, 2);
//     backLight.position.setValues(
//       center.x,
//       center.y + scaleFactor * 2,
//       center.z - scaleFactor * 2,
//     );
//     scene.add(backLight);
//     _setupShadow(backLight, scene);
//     lights['backLight'] = backLight;
//   }

//   void _setAmbientLight(three.Scene scene) {
//     var ambientLight = three_core.AmbientLight(0xffffff, 0.45);
//     scene.add(ambientLight);
//     lights['ambientLight'] = ambientLight;
//   }

//   void _setupShadow(three_core.DirectionalLight light, three.Scene scene) {
//     light.shadow!.bias = -0.001;
//     light.shadow!.camera!.left = -bounds.max.x;
//     light.shadow!.camera!.right = bounds.max.x;
//     light.shadow!.camera!.top = bounds.max.y;
//     light.shadow!.camera!.far = scaleFactor * 5;
//     light.shadow!.mapSize.width = 1024;
//     light.shadow!.mapSize.height = 1024;
//     light.shadow!.camera!.updateProjectionMatrix();
//     scene.add(light);
//   }
// }

// class LightBounds {
//   final Dimension min;
//   final Dimension max;

//   LightBounds({required this.min, required this.max});
// }

// class Dimension {
//   final double x;
//   final double y;
//   final double z;
//   Dimension({required this.x, required this.y, required this.z});
// }
