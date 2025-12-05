// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/extension/next_focus_textfield.dart';
// import 'package:photo_manager/photo_manager.dart';

// class VideoAlbumPage extends HookWidget {
//   const VideoAlbumPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var albumList = useState<List<AssetPathEntity>>([]);
//     var filteredAlbumList = useState<List<AssetPathEntity>>([]);
//     var isLoading = useState<bool>(false);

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
//                 PhotoManager.openSetting();
//                 Navigator.of(context).pop();
//               },
//               child: Text('Settings'),
//             ),
//           ],
//         ),
//       );
//     }

//     fetchNewMedia() async {
//       isLoading.value = true;
//       var permission = await PhotoManager.requestPermissionExtend();
//       if (permission.hasAccess) {
//         albumList.value = List.from(
//           await PhotoManager.getAssetPathList(
//             type: RequestType.video,
//             onlyAll: false,
//             hasAll: false,
//           ),
//         );

//         // Filter albums that contain media
//         filteredAlbumList.value = await Future.wait(albumList.value.map((album) async {
//           final mediaCount = await album.assetCountAsync;
//           // var assets = await album.getAssetListRange(start: 0, end: 100);
//           // assets = assets.where((m) => m.duration <= 30).toList();
//           return (mediaCount > 0) ? album : null;
//         }).toList())
//             .then((albums) => albums.whereType<AssetPathEntity>().toList());

//         isLoading.value = false;
//       } else {
//         debugPrint("No Permission Allowed");
//         permissionPopup('Media Access Permission Denied', permisionName: ['Media', 'Photos', 'Library']);
//       }
//     }

//     useEffect(() {
//       Future.microtask(() async {
//         fetchNewMedia();
//       });
//       return () {};
//     }, const []);

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColor.white,
//         elevation: 1,
//         centerTitle: false,
//         leading: GestureDetector(
//           onTap: () => Navigator.of(context).pop(),
//           child: Container(
//             width: 30.w,
//             height: 30.w,
//             child: Icon(
//               AntDesign.close,
//               color: AppColor.black,
//               size: 24.sp,
//             ),
//           ),
//         ),
//         title: ReusableText(
//           text: "Videos",
//           fontSize: 18.sp,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
//           child: isLoading.value
//               ? SizedBox(
//                   height: 250.h,
//                   child: GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 3,
//                       crossAxisSpacing: 4.w,
//                       mainAxisSpacing: 4.h,
//                     ),
//                     itemCount: 6,
//                     itemBuilder: (context, index) {
//                       return ImageSkeleton(
//                         width: 120.w,
//                         height: 120.h,
//                         borderRadius: BorderRadius.zero,
//                       );
//                     },
//                   ),
//                 )
//               : filteredAlbumList.value.isNotEmpty
//                   ? ListView.separated(
//                       shrinkWrap: true,
//                       separatorBuilder: (context, index) => SizedBox(
//                         height: 0.h,
//                       ),
//                       itemCount: filteredAlbumList.value.length,
//                       itemBuilder: (context, index) {
//                         AssetPathEntity item = filteredAlbumList.value[index];
//                         return HookBuilder(
//                           builder: (context) {
//                             var mediaList = useState<List<AssetEntity>>([]);
//                             var isMediaLoading = useState<bool>(false);

//                             fetchMediaList() async {
//                               isMediaLoading.value = true;
//                               var assets = await item.getAssetListRange(start: 0, end: 100);
//                               assets = assets.where((asset) => asset.duration <= 30).toList();
//                               if (context.mounted) {
//                                 mediaList.value = List.from(assets);
//                                 isMediaLoading.value = false;
//                               }
//                             }

//                             String _formatDuration(int duration) {
//                               Duration dur = Duration(seconds: duration);
//                               if (dur.inHours > 0) {
//                                 return "${dur.inHours}hr${dur.inMinutes.remainder(60)}min${dur.inSeconds.remainder(60)}s";
//                               } else if (dur.inMinutes > 0) {
//                                 return "${dur.inMinutes}m${dur.inSeconds.remainder(60)}s";
//                               } else {
//                                 return "${dur.inSeconds}s";
//                               }
//                             }

//                             useEffect(() {
//                               Future.microtask(() {
//                                 fetchMediaList();
//                               });
//                               return () {};
//                             }, []);

//                             return !isMediaLoading.value && mediaList.value.isNotEmpty
//                                 ? Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       ReusableText(
//                                         text: item.name.toTitleCase(),
//                                         fontSize: 20.sp,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                       SizedBox(
//                                         height: 2.h,
//                                       ),
//                                       SizedBox(
//                                         height: (mediaList.value.length / 3).ceil() * 120.h,
//                                         child: GridView.builder(
//                                           shrinkWrap: true,
//                                           physics: NeverScrollableScrollPhysics(),
//                                           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                                             crossAxisCount: 3,
//                                             crossAxisSpacing: 4.w,
//                                             mainAxisSpacing: 4.h,
//                                           ),
//                                           itemCount: mediaList.value.length,
//                                           itemBuilder: (context, mIndex) {
//                                             AssetEntity media = mediaList.value[mIndex];
//                                             return HookBuilder(builder: (context) {
//                                               var mediaFile = useMemoized(() => media.thumbnailData, [media]);
//                                               var filePath = useMemoized(() => media.file, [media]);
//                                               var snapshot = useFuture(mediaFile);
//                                               var snapshotFile = useFuture(filePath);
//                                               var isSelected = useState<bool>(false);

//                                               if (snapshot.connectionState == ConnectionState.done &&
//                                                   snapshot.hasData) {
//                                                 return Stack(
//                                                   children: [
//                                                     GestureDetector(
//                                                       onTap: () async {
//                                                         if (snapshotFile.data != null) {
//                                                           Navigator.pop(context);
//                                                           // Navigator.push(
//                                                           //   context,
//                                                           //   MaterialPageRoute(
//                                                           //     builder:
//                                                           //         (context) {
//                                                           //       return RecordedVideoPage(
//                                                           //           file: XFile(snapshotFile
//                                                           //                   .data
//                                                           //                   ?.path ??
//                                                           //               ''));
//                                                           //     },
//                                                           //     fullscreenDialog:
//                                                           //         true,
//                                                           //     barrierDismissible:
//                                                           //         false,
//                                                           //   ),
//                                                           // );
//                                                         }
//                                                       },
//                                                       child: snapshot.data != null
//                                                           ? ReusableImage(
//                                                               memoryImage: snapshot.data!,
//                                                               reusableImageType: ReusableImageType.Memory,
//                                                               boxFit: BoxFit.cover,
//                                                               width: 120.w,
//                                                               height: 120.h,
//                                                               borderRadius: BorderRadius.zero,
//                                                             )
//                                                           : ImageSkeleton(
//                                                               width: 120.w,
//                                                               height: 120.h,
//                                                               borderRadius: BorderRadius.zero,
//                                                             ),
//                                                     ),
//                                                     if (isSelected.value)
//                                                       Positioned(
//                                                         top: 0,
//                                                         right: 0,
//                                                         child: Icon(
//                                                           Ionicons.checkmark_circle,
//                                                           size: 18.sp,
//                                                           color: AppColor.pinkButton,
//                                                         ),
//                                                       ),
//                                                     Positioned(
//                                                       top: 5,
//                                                       right: 5,
//                                                       child: Container(
//                                                         decoration: BoxDecoration(
//                                                             color: Colors.black54,
//                                                             borderRadius: BorderRadius.circular(5.r)),
//                                                         padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
//                                                         child: ReusableText(
//                                                           text: _formatDuration(media.duration),
//                                                           color: Colors.white,
//                                                           fontSize: 10.sp,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 );
//                                               }
//                                               return ImageSkeleton(
//                                                 width: 120.w,
//                                                 height: 120.h,
//                                                 borderRadius: BorderRadius.zero,
//                                               );
//                                             });
//                                           },
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         height: 15.h,
//                                       ),
//                                     ],
//                                   )
//                                 : isMediaLoading.value
//                                     ? SizedBox(
//                                         height: 250.h,
//                                         child: GridView.builder(
//                                           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                                             crossAxisCount: 3,
//                                             crossAxisSpacing: 4.w,
//                                             mainAxisSpacing: 4.h,
//                                           ),
//                                           itemCount: 6,
//                                           itemBuilder: (context, index) {
//                                             return ImageSkeleton(
//                                               width: 120.w,
//                                               height: 120.h,
//                                               borderRadius: BorderRadius.zero,
//                                             );
//                                           },
//                                         ),
//                                       )
//                                     : SizedBox.shrink();
//                           },
//                         );
//                       },
//                     )
//                   : SizedBox(
//                       child: Center(
//                         child: ReusableText(
//                           text: "No Video Albums Found",
//                           fontSize: 20.sp,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//         ),
//       ),
//     );
//   }
// }
