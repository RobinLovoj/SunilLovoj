// import 'dart:async';
// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:lovoj/three_js/model_light.dart';
// import 'package:three_js/three_js.dart' as three;
// import 'package:three_js_advanced_loaders/three_js_advanced_loaders.dart';
// import 'package:three_js_controls/three_js_controls.dart';
// import 'package:three_js_core/three_js_core.dart' as three_core;

// class GlbListClass {
//   final String modelName;
//   final String src;
//   final bool isNetwork;
//   final String? texture;

//   GlbListClass({
//     required this.modelName,
//     required this.src,
//     this.isNetwork = false,
//     this.texture,
//   });
// }

// class WebglModifierSimplifier extends StatefulHookWidget {
//   final String selected;
//   final double width;
//   final double height;
//   final double tileX;
//   final double tileY;
//   final double rotation;
//   final List<GlbListClass> glbList;

//   WebglModifierSimplifier({
//     super.key,
//     required this.selected,
//     required this.width,
//     required this.height,
//     required this.tileX,
//     required this.tileY,
//     required this.rotation,
//     required this.glbList,
//   });

//   @override
//   createState() => _State();
// }

// class _State extends State<WebglModifierSimplifier> {
//   late three_core.ThreeJS threeJs;
//   late OrbitControls controls;
//   final textureLoader = three.TextureLoader();
//   List<three_core.MeshPhongMaterial> materials = [];

//   void setCamera() {
//     // Set Scene
//     threeJs.scene = three_core.Scene();
//     threeJs.camera = three_core.PerspectiveCamera(
//       40,
//       widget.width / widget.height,
//       1,
//       1000,
//     );

//     // Set Background COlOr
//     threeJs.gl.clearColor(255, 255, 255, 1);

//     // Initial camera position (will be updated after model load).
//     threeJs.camera.position.setValues(15, 15, 150);

//     // Set up OrbitControls.
//     controls = OrbitControls(threeJs.camera, threeJs.globalKey);
//     controls
//       ..enableDamping = true
//       ..enabled = true
//       ..dampingFactor = 1.0
//       ..rotateSpeed = 0.95
//       ..minPolarAngle = math.pi / 3
//       ..maxPolarAngle = math.pi / 1.7
//       ..panSpeed = 0.5;
//     threeJs.camera.updateProjectionMatrix();
//     threeJs.camera.updateMatrixWorld();

//     final predefinedCenter = three.Vector3(
//       -0.4679718017578125,
//       89.10683250427246,
//       -2.203965187072754,
//     );

//     final predefinedDistance = 240.74413392122597;

//     // Position the camera in front of the model by adding the distance along the Z-axis.
//     final newCameraPosition = three.Vector3.copy(predefinedCenter).add(three.Vector3(0, 0, predefinedDistance));

//     threeJs.camera.position.copyFromUnknown(newCameraPosition);
//     threeJs.camera.lookAt(predefinedCenter);

//     // Update OrbitControls target to the predefined center.
//     controls.target.copyFromUnknown(predefinedCenter);
//     controls.update();
//     var lights = Lights();
//     lights.init(scene: threeJs.scene);
//     threeJs.scene.add(threeJs.camera);
//   }

//   Future<three.Texture?> applyTexture(String texture) async {
//     final loadedTexture = await textureLoader.fromAsset(texture);

//     if (loadedTexture != null) {
//       loadedTexture.wrapS = three.RepeatWrapping;
//       loadedTexture.wrapT = three.RepeatWrapping;
//       loadedTexture.repeat.setValues(widget.tileX, widget.tileY);
//       loadedTexture.colorSpace = "srgb";
//       loadedTexture.rotation = three.MathUtils.degToRad(widget.rotation);
//       loadedTexture.center.setValues(0.5, 0.5);
//     }

//     return loadedTexture;
//   }

//   Future<void> loadModel({
//     required GlbListClass item,
//     GLTFData? gltf,
//   }) async {
//     final model = gltf!.scene;

//     threeJs.scene.add(model);

//     if (item.texture != null) {
//       final skinTexture = await applyTexture(item.texture!);
//       int index = widget.glbList.indexOf(item);
//       if (index != -1) {
//         model.traverse((child) {
//           child.receiveShadow = true;
//           materials[index].roughness = 0.9;
//           materials[index].metalness = 0.0;
//           materials[index].sheen = 0.5;
//           materials[index].sheenColor = three.Color.fromHex32(0x333333);
//           materials[index].sheenRoughness = 0.8;
//           materials[index].reflectivity = 0.2;
//           materials[index].side = 2;
//           child.material = materials[index];
//           child.material!.map = skinTexture;
//           child.material!.side = 2;
//         });
//       }
//     }
//   }

//   Future<void> setup() async {
//     setCamera();
//     for (var glbItem in widget.glbList) {
//       if (glbItem.isNetwork) {
//         await GLTFLoader().fromNetwork(Uri.parse(glbItem.src)).then((GLTFData? gltf) async {
//           loadModel(item: glbItem, gltf: gltf);
//         }).catchError((e) {
//           debugPrint("Error loading GLTF: $e");
//         });
//       } else {
//         await GLTFLoader().fromAsset(glbItem.src).then((gltf) async {
//           loadModel(item: glbItem, gltf: gltf);
//         }).catchError((e) {
//           debugPrint("Error loading GLTF: $e");
//         });
//       }
//     }
//     threeJs.addAnimationEvent((dt) {
//       controls.update();
//     });
//   }

//   @override
//   void initState() {
//     materials = List.generate(widget.glbList.length, (int index) => three_core.MeshPhongMaterial());
//     threeJs = three_core.ThreeJS(
//       onSetupComplete: () {
//         setState(() {});
//       },
//       setup: setup,
//     );
//     super.initState();
//   }

//   @override
//   void dispose() {
//     controls.dispose();
//     threeJs.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     void updateTiling() {
//       if (threeJs.mounted) {
//         int index = widget.glbList.indexWhere(
//             (e) => e.modelName == widget.selected || e.src.split("/").last.replaceAll(".glb", "") == widget.selected);
//         if (index != -1 && materials[index].map != null) {
//           var loadedTexture = materials[index].map!;
//           loadedTexture.repeat.setValues(widget.tileX, widget.tileY);
//           loadedTexture.rotation = three.MathUtils.degToRad(widget.rotation);
//           loadedTexture.center.setValues(0.5, 0.5);
//         } else {
//           materials.forEach((e) {
//             var loadedTexture = e.map!;
//             loadedTexture.repeat.setValues(widget.tileX, widget.tileY);
//             loadedTexture.rotation = three.MathUtils.degToRad(widget.rotation);
//             loadedTexture.center.setValues(0.5, 0.5);
//           });
//         }
//       }
//     }

//     useEffect(() {
//       Future.microtask(() {
//         updateTiling();
//       });
//       return null;
//     }, [widget.tileX, widget.tileY, widget.rotation]);
//     return threeJs.build();
//   }
// }
