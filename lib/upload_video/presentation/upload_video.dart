// // ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
// import 'dart:async';

// import 'package:camera/camera.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/upload_video/widget/show_record_timer.dart';
// import 'package:lovoj/upload_video/widget/video_album_page.dart';
// import 'package:lovoj/upload_video/widget/video_page_side_options.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:photo_manager/photo_manager.dart';

// class UploadCameraWidget extends HookWidget {
//   const UploadCameraWidget();

//   @override
//   Widget build(BuildContext context) {
//     final isLoading = useState<bool>(true);
//     final isRecording = useState<bool>(false);
//     final haveCamera = useState<bool>(false);
//     final cameraController = useState<CameraController?>(null);
//     final recentVideoThumbnail = useState<Uint8List?>(null);
//     final maxRecordingDuration = useState<int>(15);
//     final currentSeconds = useState<int>(15);
//     final vSync = useSingleTickerProvider();
//     final animationController = useAnimationController(
//       vsync: vSync,
//       duration: Duration(milliseconds: 1000),
//       lowerBound: 0.9,
//       upperBound: 2.1,
//       reverseDuration: Duration(milliseconds: 1000),
//     );

//     void permissionPopup(String title, {required List<String> permisionName}) {
//       showCupertinoDialog<void>(
//         context: context,
//         barrierDismissible: false,
//         builder: (BuildContext context) => CupertinoAlertDialog(
//           title: Text(title),
//           content: Text('Allow access to ${permisionName.join(' and ')}'),
//           actions: <CupertinoDialogAction>[
//             CupertinoDialogAction(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text('Cancel'),
//             ),
//             CupertinoDialogAction(
//               isDefaultAction: true,
//               onPressed: () {
//                 openAppSettings();
//                 Navigator.of(context).pop();
//               },
//               child: Text('Settings'),
//             ),
//           ],
//         ),
//       );
//     }

//     Future<bool> _requestPermission(Permission permission) async {
//       if (await permission.isGranted) {
//         return true;
//       } else {
//         try {
//           final status = await permission.request();
//           debugPrint("Camera permission ${status}");
//           return status.isGranted;
//         } catch (e) {
//           permissionPopup('Camera Permission Denied',
//               permisionName: ['Camera']);
//           debugPrint("Error Requsting permission ${e}");
//           return false;
//         }
//       }
//     }

//     Future<void> _fetchRecentVideoThumbnail() async {
//       debugPrint("Fecting Recent Videos...");
//       try {
//         var permission = await PhotoManager.requestPermissionExtend();
//         debugPrint("Has Permission: $permission");
//         if (permission.hasAccess) {
//           List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
//             type: RequestType.video,
//             onlyAll: false,
//             hasAll: false,
//           );
//           if (albums.isNotEmpty) {
//             final filteredAlbum = await Future.wait(albums.map((a) async {
//               final mediaCount = await a.assetCountAsync;
//               // var assets = await a.getAssetListRange(start: 0, end: 100);
//               // assets = assets.where((m) => m.duration <= 30).toList();
//               return (mediaCount > 0) ? a : null;
//             }).toList())
//                 .then((al) => al.whereType<AssetPathEntity>().toList());
//             if (filteredAlbum.length > 0) {
//               List<AssetEntity> recentVideos =
//                   await filteredAlbum.first.getAssetListPaged(page: 0, size: 1);
//               if (recentVideos.isNotEmpty) {
//                 Uint8List? thumbnail = await recentVideos
//                     .where((e) => e.duration <= 300)
//                     .first
//                     .thumbnailData;
//                 if (context.mounted) {
//                   recentVideoThumbnail.value = thumbnail;
//                 }
//               }
//             }
//           }
//         } else {
//           // Handle permission denial
//           debugPrint("No Permission Allowed");
//         }
//       } catch (e) {
//         debugPrint("$e");
//       }
//     }

//     _initCamera() async {
//       if (await _requestPermission(Permission.camera)) {
//         final cameras = await availableCameras();

//         if (cameras.isNotEmpty) {
//           haveCamera.value = true;

//           final front = cameras.firstWhere(
//               (camera) => camera.lensDirection == CameraLensDirection.back);
//           CameraController _controller = CameraController(
//             front,
//             ResolutionPreset.max,
//             enableAudio: true,
//           );

//           try {
//             await _controller.initialize().then((_) {
//               cameraController.value = _controller;
//               isLoading.value = false;
//             });
//           } on CameraException catch (e) {
//             debugPrint("Camera Error $e");
//           }
//         } else {
//           debugPrint("No Camera found");
//         }
//       } else {
//         permissionPopup('Camera Permission Denied', permisionName: ['Camera']);
//       }
//     }

//     _recordVideo() async {
//       if (isRecording.value) {
//         if (cameraController.value != null) {
//           try {
//             // XFile file = await cameraController.value!.stopVideoRecording();
//             animationController.reset();

//             isRecording.value = false;
//             // Navigator.push(
//             //     context,
//             //     MaterialPageRoute(
//             //       fullscreenDialog: true,
//             //       barrierDismissible: false,
//             //       builder: (context) {
//             //         return RecordedVideoPage(
//             //           file: file,
//             //         );
//             //       },
//             //     ));

//             // _file = file;
//             currentSeconds.value = maxRecordingDuration.value;
//           } on CameraException catch (e) {
//             debugPrint("Camera Error $e");
//           }
//         } else {
//           try {
//             await cameraController.value!
//                 .prepareForVideoRecording()
//                 .then((_) async {
//               await cameraController.value!.startVideoRecording().then((_) {
//                 animationController.repeat(reverse: true);

//                 isRecording.value = true;
//               }).catchError((e) {
//                 debugPrint("Eror in Recording... $e");
//               });
//             }).catchError((e) {
//               debugPrint("Error Preparing Camera .... $e");
//             });
//           } on CameraException catch (e) {
//             debugPrint("Camera Error $e");
//           }
//         }
//       }
//     }

//     useEffect(() {
//       Future.microtask(() {
//         if (context.mounted) {
//           debugPrint("Video Page is Mounted");
//           _fetchRecentVideoThumbnail();
//           _initCamera();
//         } else {
//           debugPrint("Video Page is Un-Mounted");
//           if (cameraController.value != null) {
//             cameraController.value!.dispose();
//           }
//         }
//       });
//       return () {};
//     }, [context.mounted]);

//     return Scaffold(
//       backgroundColor: Colors.black54,
//       extendBodyBehindAppBar: true,
//       extendBody: true,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: AppColor.black.withValues(alpha: 0),
//         leading: GestureDetector(
//           onTap: () {
//             context.pop();
//           },
//           child: Icon(
//             AntDesign.close,
//             color: AppColor.black,
//             size: 24.sp,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           isRecording.value
//               ? RecordTimerWidget(
//                   timerMx: maxRecordingDuration.value,
//                   onTimer: (value) {
//                     Future.microtask(() {
//                       currentSeconds.value = value;
//                       if (value == 0 && isRecording.value) {
//                         _recordVideo();
//                       }
//                     });
//                   },
//                 )
//               : GestureDetector(
//                   onTap: () {
//                     Future.microtask(() {
//                       maxRecordingDuration.value =
//                           maxRecordingDuration.value == 15 ? 30 : 15;
//                     });
//                   },
//                   child: Container(
//                     width: 40.w,
//                     height: 40.w,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: AppColor.white, width: 2.w),
//                     ),
//                     child: Center(
//                       child: ReusableText(
//                         text: "${maxRecordingDuration.value}s",
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColor.white,
//                       ),
//                     ),
//                   ),
//                 ),
//           SizedBox(
//             width: 13.w,
//           )
//         ],
//       ),
//       body: Stack(
//         children: [
//           Center(
//             child: isLoading.value
//                 ? ReusableCircularProgress.circularProgressIndicator()
//                 : SizedBox(
//                     height: MediaQuery.sizeOf(context).height,
//                     width: MediaQuery.sizeOf(context).width,
//                     child: CameraPreview(cameraController.value!),
//                   ),
//           ),
//           VideoPageSideOptions(controller: cameraController),
//           Positioned(
//             bottom: 60.h,
//             left: 10.w,
//             child: SizedBox(
//               width: 360.w,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   recentVideoThumbnail.value != null
//                       ? GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) {
//                                   return VideoAlbumPage();
//                                 },
//                                 fullscreenDialog: true,
//                                 barrierDismissible: false,
//                               ),
//                             );
//                           },
//                           child: Column(
//                             children: [
//                               Container(
//                                 padding: EdgeInsets.all(8.0),
//                                 width: 80.w,
//                                 height: 90.w,
//                                 alignment: Alignment.center,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   image: DecorationImage(
//                                     image: MemoryImage(
//                                         recentVideoThumbnail.value!),
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 2.h,
//                               ),
//                               ReusableText(
//                                 text: 'Add',
//                                 fontSize: 14.sp,
//                                 fontFamily: AppFont.poppins,
//                                 fontWeight: FontWeight.w500,
//                                 color: AppColor.white,
//                               )
//                             ],
//                           ),
//                         )
//                       : SizedBox(
//                           width: 80.w,
//                         ),
//                   AnimatedBuilder(
//                     animation: animationController,
//                     builder: (context, child) {
//                       final scaleValue =
//                           animationController.value.clamp(0.9, 2.1);
//                       return Transform.scale(
//                         scale: scaleValue,
//                         child: GestureDetector(
//                           onTapDown: (details) {
//                             if (currentSeconds.value != 0) {
//                               _recordVideo();
//                             }
//                           },
//                           onTapUp: (details) {
//                             if (currentSeconds.value != 0) {
//                               _recordVideo();
//                             }
//                           },
//                           child: Container(
//                             padding: EdgeInsets.all(8.0),
//                             width: 58.w,
//                             height: 58.w,
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                               color: isRecording.value
//                                   ? Colors.transparent
//                                   : Colors.red,
//                               borderRadius: BorderRadius.circular(100),
//                               border: Border.all(
//                                 color: isRecording.value
//                                     ? Colors.red
//                                     : AppColor.white,
//                                 width: 2.w,
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   GestureDetector(
//                     onTap: () {},
//                     child: Column(
//                       children: [
//                         Container(
//                           padding: EdgeInsets.all(8.0),
//                           width: 80.w,
//                           height: 90.w,
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(
//                             color: AppColor.black,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         SizedBox(
//                           height: 2.h,
//                         ),
//                         ReusableText(
//                           text: 'Draft',
//                           fontSize: 14.sp,
//                           fontFamily: AppFont.poppins,
//                           fontWeight: FontWeight.w500,
//                           color: AppColor.white,
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
