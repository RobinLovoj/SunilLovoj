// import 'dart:io';

// import 'package:video_player/video_player.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
// import 'package:lovoj/app/app_color/app_color.dart';

// class VideoPreviewPage extends HookWidget {
//   final String filePath;
//   final bool isNetwork;
//   const VideoPreviewPage({
//     super.key,
//     this.isNetwork = false,
//     required this.filePath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     var _controller = useState<VideoPlayerController?>(null);

//     useEffect(() {
//       Future.microtask(() async {
//         VideoPlayerController ctrl = isNetwork
//             ? VideoPlayerController.networkUrl(Uri.parse(filePath))
//             : VideoPlayerController.file(File(filePath));

//         await ctrl.setVolume(10.0);
//         await ctrl.setLooping(true);
//         await ctrl.initialize().then((_) async {
//           await ctrl.play();
//           _controller.value = ctrl;
//         }).catchError((e) {
//           debugPrint("Error Initializing Controlelr $e");
//         });
//       });
//       return () {
//         if (_controller.value != null) {
//           if (_controller.value!.value.isPlaying) {
//             _controller.value!.pause();
//           }
//           _controller.value?.dispose();
//         }
//       };
//     }, const []);
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       extendBody: true,
//       backgroundColor: Colors.black54,
//       appBar: AppBar(
//         backgroundColor: Colors.black.withValues(alpha: 0.0),
//         elevation: 0,
//         titleSpacing: 0,
//         leading: GestureDetector(
//           onTap: () {
//             context.pop();
//           },
//           child: Icon(
//             AntDesign.close,
//             color: AppColor.white,
//             size: 24.sp,
//           ),
//         ),
//         title: _controller.value != null
//             ? SizedBox(
//                 width: 300.w,
//                 height: 10.h,
//                 child: VideoProgressIndicator(
//                   _controller.value!,
//                   allowScrubbing: true,
//                   colors: VideoProgressColors(
//                     playedColor: AppColor.pinkButton,
//                     backgroundColor: AppColor.white,
//                     bufferedColor: AppColor.greyText.withAlpha(58),
//                   ),
//                 ),
//               )
//             : SizedBox.shrink(),
//       ),
//       body: _controller.value != null
//           ? GestureDetector(
//               onTap: () {
//                 if (_controller.value != null) {
//                   if (_controller.value!.value.isPlaying) {
//                     _controller.value!.pause();
//                   } else {
//                     _controller.value!.play();
//                   }
//                 }
//               },
//               child: Center(
//                 child: AspectRatio(
//                   aspectRatio: _controller.value!.value.aspectRatio,
//                   child: VideoPlayer(
//                     _controller.value!,
//                   ),
//                 ),
//               ),
//             )
//           : Center(
//               child: ReusableCircularProgress.circularProgressIndicator(),
//             ),
//     );
//   }
// }
