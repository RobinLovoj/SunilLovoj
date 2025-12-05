// import 'dart:io';
// import 'dart:typed_data';

// import 'package:flutter/material.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:lovoj/app/aap_widgets/auto_reszable/auto_resizable_textfield.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/widget_to_image/widget_to_image.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/app_routes_name/app_route_name.dart';
// import 'package:lovoj/app/video_trimmer/video_trimmer.dart';
// import 'package:lovoj/upload_video/widget/video_recorded_options.dart';
// import 'package:video_compress/video_compress.dart';

// class RecordedVideoPage extends HookWidget {
//   RecordedVideoPage({
//     required this.file,
//   });

//   final XFile file;

//   @override
//   Widget build(BuildContext context) {
//     final widgetController = WidgetsToImageController();
//     final textController = useTextEditingController();
//     var trimmer = useState<Trimmer?>(null);
//     var startValue = useState<double>(0.0);
//     var endValue = useState<double>(0.0);
//     var isPlaying = useState<bool>(false);
//     var progressVisibility = useState<bool>(false);
//     var currentFileDuration = useState<int>(0);
//     var audioUrl = useState<String?>(null);
//     var showTextVideo = useState<bool>(false);
//     var textOverlayColor = useState<Color>(Colors.white);
//     var textPosition = useState<Offset>(Offset(
//         (MediaQuery.sizeOf(context).width / 3).truncateToDouble(),
//         (MediaQuery.sizeOf(context).height / 2).truncateToDouble()));
//     var textFontSize = useState<double>(36.sp);
//     // var isCompressing = useState<bool>(false);
//     // var compressFile = useState<File?>

//     Future<void> trimVideo(String? videopath, Function(String path) onComplete,
//         {bool isAudioVideo = false}) async {
//       await trimmer.value!
//           .saveTrimmedVideo(
//         startValue: startValue.value,
//         endValue: endValue.value,
//         videoFolderName: 'LovojShorts',
//         isAudioVideo: isAudioVideo,
//         videoUrl: videopath,
//         outputFormat: FileFormat.mp4,
//         storageDir: StorageDir.temporaryDirectory,
//         onSave: (outputPath) async {
//           if (outputPath != null) {
//             onComplete(outputPath);
//           } else {
//             debugPrint("Trimmed Video Path not Found");
//           }
//         },
//       )
//           .catchError((e) {
//         debugPrint("Error Exporting Video $e");
//         progressVisibility.value = false;
//       });
//     }

//     Future<void> replaceAudio(
//         String videoPath, Function(String path) onComplete) async {
//       await trimmer.value!.replaceAudio(
//         videoPath: videoPath,
//         audioUrl: audioUrl.value!,
//         onReplace: (path) async {
//           if (path != null) {
//             debugPrint("After Replacing audio trimming Video");
//             await trimVideo(path, onComplete, isAudioVideo: true);
//           } else {
//             debugPrint("Audio Video path not found");
//           }
//         },
//       );
//     }

//     Future<void> addOverlaytoVideo(
//         String videoPath, Function(String path) onComplete) async {
//       Uint8List? imageInUnit8List = await widgetController.capture();

//       await trimmer.value!
//           .addTextToVideo(
//         videoPath: videoPath,
//         textImagePath: imageInUnit8List,
//         position: textPosition.value,
//         onAdded: (textVideopath) async {
//           if (textVideopath != null) {
//             debugPrint("TextOverlay Added for Video");
//             if (audioUrl.value != null) {
//               debugPrint("After Adding Overlay Audio found for Video");
//               await replaceAudio(textVideopath, onComplete);
//             } else {
//               debugPrint("Trimming Video after adding Overlay");
//               await trimVideo(textVideopath, onComplete, isAudioVideo: true);
//             }
//           } else {
//             debugPrint("Text Overlay Video Path not Found");
//           }
//         },
//       )
//           .catchError((e) {
//         debugPrint("Error Adding Overlay to Video");
//       });
//     }

//     Future<String?> _saveVideo() async {
//       if (trimmer.value != null) {
//         progressVisibility.value = true;
//         String? _value;
//         debugPrint("Exporting Video");

//         if (textController.text.isNotEmpty) {
//           debugPrint("TextOverlay Found for Video");
//           await addOverlaytoVideo(
//             trimmer.value!.currentVideoFile!.path,
//             (path) {
//               _value = path;
//               progressVisibility.value = false;
//               debugPrint("Trimmed Video $path Duration ${endValue.value}");
//               context.push(AppRouteName.videoAddDetails, extra: File(path));
//             },
//           );
//         } else {
//           if (audioUrl.value != null) {
//             debugPrint("Audio Found For Video");
//             await replaceAudio(
//               trimmer.value!.currentVideoFile!.path,
//               (path) {
//                 _value = path;
//                 progressVisibility.value = false;
//                 debugPrint("Trimmed Video $path Duration ${endValue.value}");
//                 context.push(AppRouteName.videoAddDetails, extra: File(path));
//               },
//             );
//           } else {
//             await trimVideo(
//               trimmer.value!.currentVideoFile!.path,
//               (path) {
//                 _value = path;
//                 progressVisibility.value = false;
//                 debugPrint("Trimmed Video $path Duration ${endValue.value}");
//                 context.push(AppRouteName.videoAddDetails, extra: File(path));
//               },
//             );
//             debugPrint("Video Trimmed");
//           }
//         }

//         return _value;
//       }
//       return null;
//     }

//     Future<void> _loadVideo() async {
//       MediaInfo? info = await VideoCompress.getMediaInfo(file.path);
//       if (info.duration != null) {
//         currentFileDuration.value = info.duration?.toInt() ?? 0;
//       }
//       trimmer.value = Trimmer();
//       trimmer.value!.loadVideo(videoFile: File(file.path));
//     }

//     useEffect(() {
//       void _initVideoPlayer() async {
//         try {
//           _loadVideo();
//         } catch (e) {
//           debugPrint("Error Initializing Video Player: $e");
//         }
//       }

//       _initVideoPlayer();
//       return () {};
//     }, []);

//     return Scaffold(
//       backgroundColor: Colors.black54,
//       extendBodyBehindAppBar: true,
//       extendBody: true,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: AppColor.black.withValues(alpha: 0),
//         leading: GestureDetector(
//           onTap: () {
//             if (!showTextVideo.value) {
//               context.pop();
//             } else {
//               textController.clear();
//               showTextVideo.value = false;
//               textOverlayColor.value = Colors.white;
//             }
//           },
//           child: Icon(
//             AntDesign.close,
//             color: AppColor.white,
//             size: 24.sp,
//           ),
//         ),
//         centerTitle: true,
//         title: !showTextVideo.value
//             ? GestureDetector(
//                 onTap: () {
//                   if (audioUrl.value != null) {
//                     audioUrl.value = null;
//                   } else {
//                     audioUrl.value =
//                         'https://www2.cs.uic.edu/~i101/SoundFiles/BabyElephantWalk60.wav';
//                   }
//                 },
//                 child: Container(
//                   padding:
//                       EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
//                   decoration: BoxDecoration(
//                     color: Color(0xff272727).withValues(alpha: 0.7),
//                     borderRadius: BorderRadius.circular(32.r),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         audioUrl.value != null
//                             ? AntDesign.close
//                             : Feather.music,
//                         size: 20.sp,
//                         color: AppColor.white,
//                       ),
//                       SizedBox(width: 10.w),
//                       ReusableText(
//                         text: audioUrl.value != null
//                             ? ("${Uri.parse(audioUrl.value!).pathSegments.isNotEmpty ? Uri.parse(audioUrl.value!).pathSegments.last : "Audio"}"
//                                     .substring(0, 7) +
//                                 "..mp3")
//                             : "Add Sound",
//                         fontSize: 14.sp,
//                         color: AppColor.white,
//                         fontFamily: AppFont.poppins,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       textOverlayColor.value = Colors.white;
//                     },
//                     child: Container(
//                       width: 24.w,
//                       height: 24.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: AppColor.white,
//                         border: Border.all(
//                           color: textOverlayColor.value == Colors.white
//                               ? AppColor.pinkButton
//                               : Colors.transparent,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 13.w,
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       textOverlayColor.value = Colors.greenAccent;
//                     },
//                     child: Container(
//                       width: 24.w,
//                       height: 24.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.greenAccent,
//                         border: Border.all(
//                           color: textOverlayColor.value == Colors.greenAccent
//                               ? AppColor.pinkButton
//                               : Colors.transparent,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 13.w,
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       textOverlayColor.value = Colors.amber;
//                     },
//                     child: Container(
//                       width: 24.w,
//                       height: 24.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.amber,
//                         border: Border.all(
//                           color: textOverlayColor.value == Colors.amber
//                               ? AppColor.pinkButton
//                               : Colors.transparent,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 13.w,
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       textOverlayColor.value = Colors.deepPurpleAccent;
//                     },
//                     child: Container(
//                       width: 24.w,
//                       height: 24.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.deepPurpleAccent,
//                         border: Border.all(
//                           color:
//                               textOverlayColor.value == Colors.deepPurpleAccent
//                                   ? AppColor.pinkButton
//                                   : Colors.transparent,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 13.w,
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       textOverlayColor.value = Colors.deepOrangeAccent;
//                     },
//                     child: Container(
//                       width: 24.w,
//                       height: 24.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.deepOrangeAccent,
//                         border: Border.all(
//                           color:
//                               textOverlayColor.value == Colors.deepOrangeAccent
//                                   ? AppColor.pinkButton
//                                   : Colors.transparent,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 13.w,
//                   ),
//                 ],
//               ),
//         actions: [
//           Container(
//             width: 60.w,
//             height: 50.h,
//             padding: EdgeInsets.symmetric(vertical: 10.h),
//             child: GestureDetector(
//               onTap: () async {
//                 if (!progressVisibility.value) {
//                   if (trimmer.value != null && !showTextVideo.value) {
//                     await _saveVideo();
//                   } else if (showTextVideo.value) {
//                     showTextVideo.value = false;
//                   }
//                 }
//               },
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: AppColor.white,
//                   borderRadius: BorderRadius.circular(4.r),
//                 ),
//                 child: Center(
//                   child: ReusableText(
//                     text: !showTextVideo.value ? 'Next' : 'Done',
//                     color: AppColor.pinkButton,
//                     fontSize: 16.sp,
//                     fontFamily: AppFont.poppins,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             width: 13.w,
//           )
//         ],
//       ),
//       body: Stack(
//         children: [
//           SizedBox(
//             width: MediaQuery.sizeOf(context).width,
//             height: MediaQuery.sizeOf(context).height,
//             child: Stack(
//               fit: StackFit.expand,
//               children: [
//                 trimmer.value != null
//                     ? GestureDetector(
//                         onTap: () async {
//                           bool playbackState =
//                               await trimmer.value!.videoPlaybackControl(
//                             startValue: startValue.value,
//                             endValue: endValue.value,
//                             autoLoop: true,
//                           );
//                           isPlaying.value = playbackState;
//                         },
//                         child: VideoViewer(
//                           aspectRatio: MediaQuery.sizeOf(context).width /
//                               (MediaQuery.sizeOf(context).height),
//                           trimmer: trimmer.value!,
//                         ),
//                       )
//                     : SizedBox.shrink(),
//                 textController.text.isNotEmpty && !showTextVideo.value
//                     ? Positioned(
//                         left: textPosition.value.dx,
//                         top: textPosition.value.dy,
//                         child: GestureDetector(
//                           onPanUpdate: (details) {
//                             textPosition.value = Offset(
//                               (textPosition.value.dx + details.delta.dx).clamp(
//                                   -50.0,
//                                   MediaQuery.sizeOf(context).width - 210.w),
//                               (textPosition.value.dy + details.delta.dy).clamp(
//                                   10.0,
//                                   MediaQuery.sizeOf(context).height - 80.h),
//                             );
//                           },
//                           child: SizedBox(
//                             width: MediaQuery.sizeOf(context).width -
//                                 ((24.w + 40.w) * 2),
//                             child: WidgetsToImage(
//                               controller: widgetController,
//                               child: Container(
//                                 child: ReusableText(
//                                   text: textController.text,
//                                   maxLines: 12,
//                                   textAlign: TextAlign.center,
//                                   textStyle: TextStyle(
//                                     fontSize: textFontSize.value.sp,
//                                     color: textOverlayColor.value ==
//                                             Colors.white
//                                         ? Colors.black
//                                         : textOverlayColor.value == Colors.black
//                                             ? Colors.white
//                                             : textOverlayColor.value ==
//                                                     Colors.deepPurpleAccent
//                                                 ? Colors.white
//                                                 : Colors.white,
//                                     backgroundColor: textOverlayColor.value,
//                                     fontWeight: FontWeight.w500,
//                                     fontFamily: AppFont.poppins,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       )
//                     : SizedBox.shrink(),
//                 trimmer.value != null && !showTextVideo.value
//                     ? Positioned(
//                         right: 10.w,
//                         top: (MediaQuery.sizeOf(context).height -
//                                 MediaQuery.of(context).padding.top) /
//                             3.5,
//                         child: RecordedVideoOptions(
//                           onFiltersOption: () {},
//                           onQAOption: () {},
//                           onTextOption: () {
//                             showTextVideo.value = !showTextVideo.value;
//                           },
//                           onTrimOption: () {},
//                           onVoiceoverOption: () {},
//                           size: Size(120.w, 150.h),
//                         ))
//                     : SizedBox.shrink(),
//                 trimmer.value != null
//                     ? Positioned(
//                         bottom: 14.h,
//                         right: 0,
//                         left: 0,
//                         child: TrimViewer(
//                           maxVideoLength: Duration(seconds: 30),
//                           trimmer: trimmer.value!,
//                           showDuration: false,
//                           viewerHeight: 50.h,
//                           editorProperties: TrimEditorProperties(
//                             borderPaintColor: AppColor.pinkButton,
//                             circlePaintColor: AppColor.pinkButton,
//                             circleSize: 6.r,
//                             scrubberPaintColor: AppColor.pinkButton,
//                           ),
//                           areaProperties: TrimAreaProperties(
//                             thumbnailFit: BoxFit.cover,
//                             blurEdges: true,
//                             startIcon: Icon(
//                               Feather.arrow_left,
//                               size: 12.sp,
//                             ),
//                             endIcon: Icon(
//                               Feather.arrow_right,
//                               size: 12.sp,
//                             ),
//                           ),
//                           autoLoop: true,
//                           viewerWidth: MediaQuery.of(context).size.width,
//                           onChangeStart: (value) {
//                             startValue.value = value;
//                           },
//                           onChangeEnd: (value) {
//                             endValue.value = value;
//                           },
//                           onChangePlaybackState: (value) {
//                             isPlaying.value = value;
//                           },
//                         ),
//                       )
//                     : SizedBox.shrink(),
//               ],
//             ),
//           ),
//           progressVisibility.value && !showTextVideo.value
//               ? Container(
//                   width: MediaQuery.sizeOf(context).width,
//                   height: MediaQuery.sizeOf(context).height,
//                   color: Colors.black.withValues(alpha: 0.5),
//                   child: Center(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         ReusableText(
//                           text: "Exporting Video",
//                           color: AppColor.white,
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         SizedBox(
//                           width: 10.w,
//                         ),
//                         SizedBox(
//                           width: 30.w,
//                           height: 30.w,
//                           child: CircularProgressIndicator(
//                             color: AppColor.white,
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 )
//               : SizedBox.shrink(),
//           showTextVideo.value
//               ? Container(
//                   width: MediaQuery.sizeOf(context).width,
//                   height: MediaQuery.sizeOf(context).height,
//                   color: Colors.black.withValues(alpha: 0.5),
//                   padding:
//                       EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       SizedBox(
//                         height: 20.h,
//                       ),
//                       AutoSizeTextField(
//                         autofocus: true,
//                         cursorColor: AppColor.pinkButton,
//                         minLines: 1,
//                         maxLines: 12,
//                         textAlign: TextAlign.center,
//                         textAlignVertical: TextAlignVertical.center,
//                         style: TextStyle(
//                           fontSize: 36.sp,
//                           decorationColor: textOverlayColor.value,
//                           backgroundColor: textOverlayColor.value,
//                           fontWeight: FontWeight.w500,
//                           fontFamily: AppFont.poppins,
//                           color: textOverlayColor.value == Colors.white
//                               ? Colors.black
//                               : textOverlayColor.value == Colors.black
//                                   ? Colors.white
//                                   : textOverlayColor.value ==
//                                           Colors.deepPurpleAccent
//                                       ? Colors.white
//                                       : Colors.white,
//                         ),
//                         controller: textController,
//                         decoration: InputDecoration(
//                           contentPadding:
//                               EdgeInsets.symmetric(horizontal: 40.w),
//                           border: InputBorder.none,
//                         ),
//                         showCursor: true,
//                         wrapWords: true,
//                         maxFontSize: 36.sp,
//                         minFontSize: 16.sp,
//                         onFontSizeChange: (size) {
//                           Future.microtask(() {
//                             textFontSize.value = size;
//                           });
//                         },
//                       ),
//                       SizedBox(
//                         height: 30.h,
//                       )
//                     ],
//                   ),
//                 )
//               : SizedBox.shrink()
//         ],
//       ),
//     );
//   }
// }
