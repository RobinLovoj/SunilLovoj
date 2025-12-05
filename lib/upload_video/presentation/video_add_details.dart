// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
// import 'package:lovoj/app/service_locator/service_locator.dart';
// import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
// import 'package:lovoj/root/root_infrastructure/network_exception/network_exceptions.dart';
// import 'package:lovoj/upload_video/repo/upload_shorts_repo.dart';
// import 'package:lovoj/upload_video/widget/video_full_view.dart';
// // import 'package:video_compress/video_compress.dart';

// class VideoAddDetails extends HookWidget {
//   final ShortVideoDetails videoMeta;
//   const VideoAddDetails({super.key, required this.videoMeta});

//   @override
//   Widget build(BuildContext context) {
//     var isUploading = useState<bool>(false);
//     var isUploaded = useState<bool>(false);
//     final decriptionController = useTextEditingController();
//     var progress = useState<int>(0);
//     var previousProgress = useState<int>(0);
//     // var duration = useState<int>(0);

//     // String _formatDuration(int duration) {
//     //   Duration dur = Duration(milliseconds: duration);
//     //   if (dur.inHours > 0) {
//     //     return "${dur.inHours}hr${dur.inMinutes.remainder(60)}min${dur.inSeconds.remainder(60)}s";
//     //   } else if (dur.inMinutes > 0) {
//     //     return "${dur.inMinutes}m${dur.inSeconds.remainder(60)}s";
//     //   } else {
//     //     return "${dur.inSeconds}s";
//     //   }
//     // }

//     // useEffect(() {
//     //   Future.microtask(() async {
//     //     // MediaInfo? info = await VideoCompress.getMediaInfo(videoFile.path);
//     //     // duration.value = info.duration?.toInt() ?? 0;
//     //     // debugPrint("Video Duration --> ${duration.value}");
//     //   });
//     //   return null;
//     // }, const []);
//     return Scaffold(
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 AppBar(
//                   backgroundColor: AppColor.white,
//                   elevation: 1,
//                   centerTitle: false,
//                   leading: GestureDetector(
//                     onTap: () => Navigator.of(context).pop(),
//                     child: Container(
//                       width: 30.w,
//                       height: 30.w,
//                       child: Icon(
//                         AntDesign.close,
//                         color: AppColor.black,
//                         size: 24.sp,
//                       ),
//                     ),
//                   ),
//                   title: ReusableText(
//                     text: "Add Details",
//                     fontSize: 18.sp,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   actions: [
//                     Container(
//                       width: 60.w,
//                       height: 50.h,
//                       padding: EdgeInsets.symmetric(vertical: 10.h),
//                       child: GestureDetector(
//                         onTap: () async {
//                           if (!isUploading.value && !isUploaded.value) {
//                             UploadShortsRepo repo = sl<UploadShortsRepo>();
//                             progress.value = 0;
//                             previousProgress.value = 0;
//                             isUploading.value = true;
//                             final result = await repo.uploadShort(
//                               videoPath: videoMeta.videoPaths.first,
//                               storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId!,
//                               storeNumber: context.read<GlobalDataCubit>().loginModel!.user!.storeNumber!,
//                               storeName: context.read<GlobalDataCubit>().loginModel!.user!.name!,
//                               storeImage: context.read<GlobalDataCubit>().storeImage,
//                               description: decriptionController.text,
//                               onUpload: (p) {
//                                 progress.value = p;
//                               },
//                             );
//                             result.whenOrNull(
//                               failure: (error) {
//                                 isUploading.value = false;
//                                 ReusableSnackbar(
//                                         message: NetworkExceptions.getErrorMessage(error),
//                                         isDefault: false,
//                                         isError: true)
//                                     .showSnackMessage();
//                               },
//                               success: (data) {
//                                 isUploading.value = false;

//                                 if (data) {
//                                   isUploaded.value = true;
//                                   ReusableSnackbar(
//                                     message: 'Short Uploaded Successfully',
//                                     isDefault: false,
//                                   ).showSnackMessage();
//                                 } else {
//                                   isUploaded.value = false;
//                                   ReusableSnackbar(message: 'Short Uploading Failed', isDefault: false, isError: true)
//                                       .showSnackMessage();
//                                 }
//                               },
//                               noInterNet: () {
//                                 isUploading.value = false;
//                                 ReusableSnackbar(message: 'No Internet Connection', isDefault: false, isError: true)
//                                     .showSnackMessage();
//                               },
//                             );
//                           } else if (isUploaded.value) {
//                             context.pop();
//                           }
//                         },
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: AppColor.white,
//                             borderRadius: BorderRadius.circular(4.r),
//                           ),
//                           child: Center(
//                             child: ReusableText(
//                               text: isUploaded.value
//                                   ? 'Done'
//                                   : isUploading.value
//                                       ? '${progress.value}%'
//                                       : 'Upload',
//                               color: AppColor.pinkButton,
//                               fontSize: 16.sp,
//                               fontFamily: AppFont.poppins,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: 13.w,
//                     )
//                   ],
//                 ),
//                 Padding(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: 20.w,
//                     vertical: 20.h,
//                   ),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           Stack(
//                             children: [
//                               // thumbnail.value != null
//                               //     ?
//                               GestureDetector(
//                                 onTap: () async {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       fullscreenDialog: true,
//                                       barrierDismissible: false,
//                                       builder: (context) {
//                                         return VideoPreviewPage(
//                                           filePath: videoMeta.videoPaths.first,
//                                         );
//                                       },
//                                     ),
//                                   );
//                                 },
//                                 child: ReusableImage(
//                                   imagePath: videoMeta.thumbnailPath,
//                                   reusableImageType: ReusableImageType.File,
//                                   boxFit: BoxFit.cover,
//                                   width: 120.w,
//                                   height: 120.w,
//                                   borderRadius: BorderRadius.circular(6.r),
//                                 ),
//                               )
//                               // : SizedBox.shrink(),
//                               // Positioned(
//                               //   top: 3,
//                               //   left: 2,
//                               //   child: Container(
//                               //     height: 28.h,
//                               //     width: 28.w,
//                               //     decoration: BoxDecoration(
//                               //         borderRadius:
//                               //             BorderRadiusDirectional.circular(24.r),
//                               //         color: Color(0xff000000).withValues(alpha: 0.3)),
//                               //     child: Icon(
//                               //       MaterialIcons.edit,
//                               //       size: 18.sp,
//                               //       color: AppColor.white,
//                               //     ),
//                               //   ),
//                               // ),
//                               // Positioned(
//                               //   bottom: 5,
//                               //   right: 5,
//                               //   child: Container(
//                               //     decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(5.r)),
//                               //     padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//                               //     child: ReusableText(
//                               //       text: '${_formatDuration(duration.value)}',
//                               //       color: Colors.white,
//                               //       fontSize: 10.sp,
//                               //     ),
//                               //   ),
//                               // ),
//                             ],
//                           ),
//                           SizedBox(
//                             width: 10.w,
//                           ),
//                           SizedBox(
//                             width: 220.w,
//                             height: 120.h,
//                             child: ReusableTextField(
//                               width: 220.w,
//                               controller: decriptionController,
//                               textAlign: TextAlign.start,
//                               textFormFiledWidth: 220.w,
//                               textFormFiledHeight: 120.h,
//                               maxLine: 20,
//                               contentPadding: EdgeInsets.symmetric(
//                                 horizontal: 10.w,
//                                 vertical: 10.h,
//                               ),
//                               focusedBorderColor: Colors.transparent,
//                               enableBorderColor: Colors.transparent,
//                               disabledBorderColor: Colors.transparent,
//                               hintText: 'Caption Your Shorts',
//                             ),
//                           ),
//                           // ReusableText(
//                           //   text: 'Caption your Short',
//                           //   color: Color(0xff919090),
//                           //   fontSize: 16.sp,
//                           // ),
//                         ],
//                       ),
//                       SizedBox(
//                         height: 10.h,
//                       ),
//                       Divider(
//                         color: Color(0xffEFEFEF),
//                         thickness: 2,
//                       ),
//                       ListTile(
//                         trailing: Icon(Feather.chevron_right),
//                         leading: Icon(
//                           Ionicons.earth_outline,
//                           size: 24.sp,
//                         ),
//                         title: ReusableText(
//                           text: 'Public',
//                           color: Color(0xff000000),
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w500,
//                           fontFamily: AppFont.poppins,
//                         ),
//                       ),
//                       SizedBox(
//                         height: 10.h,
//                       ),
//                       ListTile(
//                         trailing: Icon(Feather.chevron_right),
//                         leading: Icon(
//                           EvilIcons.location,
//                           size: 24.sp,
//                         ),
//                         title: ReusableText(
//                           text: 'Location',
//                           color: Color(0xff000000),
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w500,
//                           fontFamily: AppFont.poppins,
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             isUploading.value
//                 ? Container(
//                     color: Colors.black.withValues(alpha: 0.7),
//                     width: double.maxFinite,
//                     height: double.maxFinite,
//                     alignment: Alignment.center,
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         TweenAnimationBuilder(
//                           tween: Tween<double>(begin: previousProgress.value / 100, end: progress.value / 100),
//                           duration: Duration(milliseconds: 300),
//                           builder: (context, value, child) {
//                             return SizedBox(
//                               width: 150.w,
//                               height: 150.w,
//                               child: CircularProgressIndicator(
//                                 value: value,
//                                 backgroundColor: AppColor.white,
//                                 valueColor: AlwaysStoppedAnimation(AppColor.pinkButton),
//                               ),
//                             );
//                           },
//                         ),
//                         SizedBox(
//                           width: 130.w,
//                           height: 130.w,
//                           child: Center(
//                             child: ReusableText(
//                               text: 'Uploading Short ${progress.value}%',
//                               fontSize: 16.sp,
//                               maxLines: 2,
//                               textAlign: TextAlign.center,
//                               fontWeight: FontWeight.bold,
//                               color: AppColor.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 : SizedBox.shrink(),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class ShortVideoDetails {
//   final List<String> videoPaths;
//   final String? thumbnailPath;

//   ShortVideoDetails({required this.videoPaths, required this.thumbnailPath});

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'videoPaths': videoPaths,
//       'thumbnailPath': thumbnailPath,
//     };
//   }

//   factory ShortVideoDetails.fromMap(Map<String, dynamic> map) {
//     return ShortVideoDetails(
//       videoPaths: List<String>.from(map['videoPaths']),
//       thumbnailPath: map['thumbnailPath'] as String,
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory ShortVideoDetails.fromJson(String source) =>
//       ShortVideoDetails.fromMap(json.decode(source) as Map<String, dynamic>);
// }
