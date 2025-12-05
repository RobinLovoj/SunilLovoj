// // ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/data_constant/data_constant.dart';
// import 'package:lovoj/upload_video/presentation/post_widget.dart';
// import 'package:lovoj/upload_video/presentation/upload_video.dart';
// import 'package:ve_sdk_flutter/export_result.dart';
// import 'package:ve_sdk_flutter/ve_sdk_flutter.dart';

// final veSdkFlutterPlugin = VeSdkFlutter();

// class UploadShortPage extends HookWidget {
//   const UploadShortPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var currentIndex = useState<int>(0);

//     void _handleExportResult(ExportResult? result) {
//       if (result == null) {
//         debugPrint('No export result! The user has closed video editor before export');
//         return;
//       }
//       debugPrint('Exported video files = ${result.videoSources}');
//       debugPrint('Exported preview file = ${result.previewFilePath}');
//       debugPrint('Exported meta file = ${result.metaFilePath}');
//     }

//     void _handlePlatformException(PlatformException exception) {
//       debugPrint("Error: code = ${exception.code}, message = ${exception.message ?? 'unknown error'}");
//     }

//     Future<void> _startVideoEditorInCameraMode() async {
//       try {
//         dynamic exportResult = await veSdkFlutterPlugin.openCameraScreen(AppConstData.VideoSDK_Token);
//         _handleExportResult(exportResult);
//       } on PlatformException catch (e) {
//         _handlePlatformException(e);
//       }
//     }

//     return Scaffold(
//       body: SafeArea(
//         bottom: false,
//         child: SizedBox(
//           width: double.maxFinite,
//           height: MediaQuery.sizeOf(context).height,
//           child: Stack(
//             alignment: Alignment.bottomCenter,
//             children: [
//               IndexedStack(
//                 index: currentIndex.value,
//                 children: [
//                   PostWidget(),
//                   UploadCameraWidget(),
//                 ],
//               ),
//               Container(
//                 margin: EdgeInsets.only(bottom: 10.h),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(50.r),
//                   color: Colors.black.withValues(alpha: 0.6),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         currentIndex.value = 0;
//                       },
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 24.w,
//                           vertical: 10.h,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.transparent,
//                           borderRadius: BorderRadius.circular(40.r),
//                         ),
//                         child: Text(
//                           'POST',
//                           style: TextStyle(
//                             color: currentIndex.value == 0 ? Colors.white : Colors.white.withValues(alpha: 0.5),
//                             fontSize: 16.sp,
//                             fontFamily: AppFont.poppins,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         _startVideoEditorInCameraMode();
//                         // currentIndex.value = 1;
//                       },
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 20.w,
//                           vertical: 10.h,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.transparent,
//                           borderRadius: BorderRadius.circular(20.r),
//                         ),
//                         child: Text(
//                           'VIDEO',
//                           style: TextStyle(
//                             color: currentIndex.value == 1 ? Colors.white : Colors.white.withValues(alpha: 0.5),
//                             fontSize: 16.sp,
//                             fontFamily: AppFont.poppins,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
