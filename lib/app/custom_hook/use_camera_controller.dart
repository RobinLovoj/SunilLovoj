// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';

// List<CameraDescription>? useAvailableCameras() {
//   final cameras = useState<List<CameraDescription>?>(null);

//   useEffect(() {
//     Future<void> fetchCameras() async {
//       try {
//         cameras.value = await availableCameras();
//       } catch (e) {
//         debugPrint('Failed to get available cameras: $e');
//       }
//     }

//     fetchCameras();

//     return null;
//   }, []);

//   return cameras.value;
// }

// /// Custom Hook to manage a CameraController.
// CameraController? useCameraController({
//   ResolutionPreset resolutionPreset = ResolutionPreset.medium,
//   bool enableAudio = true,
// }) {
//   final cameras = useAvailableCameras(); // Get available cameras
//   final cameraController = useState<CameraController?>(null);

//   useEffect(() {
//     // Check if cameras are available
//     if (cameras != null && cameras.isNotEmpty) {
//       final cameraDescription = cameras.first; // Auto-select the first camera
//       Future<void> initializeController() async {
//         try {
//           final controller = CameraController(
//             cameraDescription,
//             resolutionPreset,
//             enableAudio: enableAudio,
//           );

//           await controller.initialize();
//           cameraController.value = controller;
//         } catch (e) {
//           debugPrint('Camera initialization failed: $e');
//           cameraController.value = null;
//         }
//       }

//       initializeController();
//     }

//     // Dispose of the controller when the effect is cleaned up.
//     return () {
//       cameraController.value?.dispose();
//     };
//   }, [cameras, resolutionPreset, enableAudio]); // Run effect when cameras change

//   return cameraController.value;
// }
