// // import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/app_font/app_font.dart';

// class VideoPageSideOptions extends HookWidget {
//   final ValueNotifier<dynamic> controller;
//   const VideoPageSideOptions({super.key, required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     final isFront = useState<bool>(false);
//     final cameraOptionsHide = useState<bool>(false);
//     final isFlashOn = useState<bool>(false);

//     void toggleFlash() {
//       WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//         if (controller.value != null) {
//           if (isFlashOn.value) {
//             controller.value!.setFlashMode(FlashMode.off);
//             isFlashOn.value = false;
//           } else {
//             controller.value!.setFlashMode(FlashMode.torch);
//             isFlashOn.value = true;
//           }
//         }
//       });
//     }

//     useEffect(() {
//       Future.microtask(() {
//         Future.delayed(Duration(seconds: 5), () {
//           if (context.mounted) {
//             cameraOptionsHide.value = true;
//           }
//         });
//       });
//       return null;
//     }, const []);
//     return Positioned(
//       top: (MediaQuery.sizeOf(context).height - MediaQuery.of(context).padding.top) / 3.5,
//       right: 20.w,
//       child: Row(
//         children: [
//           cameraOptionsHide.value == false
//               ? Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: 4.w,
//                     vertical: 20.h,
//                   ),
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         height: 35.h,
//                         child: Center(
//                           child: ReusableText(
//                             text: 'Flip',
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: AppFont.poppins,
//                             color: Color(0xffffffff),
//                           ),
//                         ),
//                       ),
//                       // SizedBox(
//                       //   height: 15.h,
//                       // ),
//                       // SizedBox(
//                       //   height: 35.h,
//                       //   child: Center(
//                       //     child: ReusableText(
//                       //       text: 'Timer',
//                       //       fontSize: 14.sp,
//                       //       fontWeight: FontWeight.w600,
//                       //       fontFamily: AppFont.poppins,
//                       //       color: Color(0xffffffff),
//                       //     ),
//                       //   ),
//                       // ),
//                       // SizedBox(
//                       //   height: 15.h,
//                       // ),
//                       // SizedBox(
//                       //   height: 35.h,
//                       //   child: Center(
//                       //     child: ReusableText(
//                       //       text: 'Speed',
//                       //       fontSize: 14.sp,
//                       //       fontWeight: FontWeight.w600,
//                       //       fontFamily: AppFont.poppins,
//                       //       color: Color(0xffffffff),
//                       //     ),
//                       //   ),
//                       // ),
//                       // SizedBox(
//                       //   height: 15.h,
//                       // ),
//                       // SizedBox(
//                       //   height: 35.h,
//                       //   child: Center(
//                       //     child: ReusableText(
//                       //       text: 'Efects',
//                       //       fontSize: 14.sp,
//                       //       fontWeight: FontWeight.w600,
//                       //       fontFamily: AppFont.poppins,
//                       //       color: Color(0xffffffff),
//                       //     ),
//                       //   ),
//                       // ),
//                       SizedBox(
//                         height: 15.h,
//                       ),
//                       SizedBox(
//                         height: 35.h,
//                         child: Center(
//                           child: ReusableText(
//                             text: 'Flash',
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: AppFont.poppins,
//                             color: Color(0xffffffff),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               : SizedBox.shrink(),
//           SizedBox(
//             width: 10.w,
//           ),
//           Container(
//             padding: EdgeInsets.symmetric(
//               horizontal: 4.w,
//               vertical: 20.h,
//             ),
//             decoration: BoxDecoration(
//               color: Color(0xff272727).withValues(alpha: 0.6),
//               borderRadius: BorderRadius.circular(32.r),
//             ),
//             child: Column(
//               children: [
//                 IconButton(
//                     icon: Icon(
//                       Ionicons.camera_reverse_outline,
//                       size: 24.sp,
//                       color: Colors.white,
//                     ),
//                     onPressed: () async {
//                       final cameras = await availableCameras();

//                       if (controller.value != null) {
//                         if (cameras.isNotEmpty) {
//                           if (isFront.value) {
//                             final back =
//                                 cameras.firstWhere((camera) => camera.lensDirection == CameraLensDirection.back);
//                             controller.value!.setDescription(back);

//                             isFront.value = false;
//                             isFront.value = false;
//                           } else {
//                             final front =
//                                 cameras.firstWhere((camera) => camera.lensDirection == CameraLensDirection.front);
//                             controller.value!.setDescription(front);

//                             isFront.value = true;
//                             isFront.value = false;
//                           }
//                         }
//                       }
//                     }),
//                 // IconButton(
//                 //   icon: Icon(
//                 //     Ionicons.timer_outline,
//                 //     color: Colors.white,
//                 //     size: 24.sp,
//                 //   ),
//                 //   onPressed: () {
//                 //     // Handle Timer
//                 //   },
//                 // ),
//                 // IconButton(
//                 //   icon: Icon(
//                 //     Ionicons.speedometer_outline,
//                 //     color: const Color.fromRGBO(255, 255, 255, 1),
//                 //     size: 24.sp,
//                 //   ),
//                 //   onPressed: () {
//                 //     // Handle Speed
//                 //   },
//                 // ),
//                 // IconButton(
//                 //   icon: Icon(
//                 //     Ionicons.star_outline,
//                 //     color: Colors.white,
//                 //     size: 24.sp,
//                 //   ),
//                 //   onPressed: () {
//                 //     // Handle Effects
//                 //   },
//                 // ),
//                 IconButton(
//                   icon: Icon(
//                     isFlashOn.value ? Ionicons.flash_outline : Ionicons.flash_off_outline,
//                     color: Colors.white,
//                     size: 24.sp,
//                   ),
//                   onPressed: () {
//                     toggleFlash();
//                   },
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
