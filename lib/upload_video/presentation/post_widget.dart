// // ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

// import 'dart:io';

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/upload_video/widget/custom_crop_image.dart';
// import 'package:lovoj/upload_video/widget/custom_crop_widget.dart';
// import 'package:photo_manager/photo_manager.dart';

// class PostWidget extends HookWidget {
//   const PostWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var albumList = useState<List<AssetPathEntity>>([]);
//     var filteredAlbumList = useState<List<AssetPathEntity>>([]);
//     var mediaList = useState<List<AssetEntity>>([]);
//     var selectedAlbum = useState<String>('');
//     var selectedMedia = useState<File?>(null);

//     // Cropping
//     var cropKey = useState<GlobalKey<CustomCropState>>(GlobalKey());
//     var multiSelectionMode = useState<bool>(false);
//     var expandImage = useState<bool>(false);
//     var expandHeight = useState<double>(0.0);
//     var expandImageView = useState<bool>(false);
//     var enableVerticalTapping = useState<bool>(false);
//     var noDuration = useState<bool>(false);

//     // Loader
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
//       try {
//         var permission = await PhotoManager.requestPermissionExtend();
//         if (permission.hasAccess) {
//           albumList.value = List.from(await PhotoManager.getAssetPathList(
//             type: RequestType.image,
//           ));
//           // Filter albums that contain media
//           filteredAlbumList
//               .value = await Future.wait(albumList.value.map((album) async {
//             final mediaCount = await album.assetCountAsync;
//             return mediaCount > 0 ? album : null;
//           }).toList())
//               .then((albums) => albums.whereType<AssetPathEntity>().toList());

//           if (filteredAlbumList.value.isNotEmpty) {
//             selectedAlbum.value = filteredAlbumList.value[0].name;
//             selectedAlbum.notifyListeners();
//             mediaList.value = List.from(
//               await filteredAlbumList.value[0].getAssetListRange(
//                 start: 0,
//                 end: 100,
//               ),
//             );
//             selectedMedia.value = await mediaList.value[0].file;
//             selectedMedia.notifyListeners();
//           }
//           isLoading.value = false;
//         } else {
//           debugPrint("No Permission Allowed");
//           permissionPopup('Media Access Permission Denied',
//               permisionName: ['Media, Photos, Library']);
//         }
//       } catch (e) {
//         debugPrint("$e");
//       }
//     }

//     useEffect(() {
//       Future.microtask(() async {
//         fetchNewMedia();
//       });
//       return () {};
//     }, const []);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12.w),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               GestureDetector(
//                 onTap: () {
//                   context.pop();
//                 },
//                 child: Container(
//                   width: 30.w,
//                   height: 30.w,
//                   child: Icon(
//                     AntDesign.close,
//                     color: AppColor.black,
//                     size: 24.sp,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10.w),
//               ReusableText(
//                 text: "New Post",
//                 textStyle: TextStyle(
//                   fontSize: 18.sp,
//                   color: Color(0xff252836),
//                   fontFamily: AppFont.poppins,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(
//           height: 10.h,
//         ),
//         selectedMedia.value != null
//             ? CropImageView(
//                 multiSelectionMode: multiSelectionMode,
//                 clearMultiImages: () {},
//                 enableVerticalTapping: enableVerticalTapping,
//                 expandHeight: expandHeight,
//                 expandImage: expandImage,
//                 expandImageView: expandImageView,
//                 noDuration: noDuration,
//                 selectedImage: selectedMedia,
//                 cropKey: cropKey,
//                 whiteColor: Colors.white,
//               )
//             : SizedBox.shrink(),
//         filteredAlbumList.value.isNotEmpty
//             ? Container(
//                 margin: EdgeInsets.symmetric(horizontal: 20.w),
//                 child: Theme(
//                   data: Theme.of(context),
//                   child: DropdownButtonFormField(
//                     decoration: InputDecoration.collapsed(hintText: ''),
//                     items: filteredAlbumList.value
//                         .map(
//                           (e) => DropdownMenuItem(
//                             value: e.name,
//                             child: ReusableText(
//                               text: e.name,
//                               fontSize: 20.sp,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                         )
//                         .toList(),
//                     focusColor: Colors.transparent,
//                     isExpanded: false,
//                     padding: EdgeInsets.zero,
//                     borderRadius: BorderRadius.circular(12.r),
//                     icon: Icon(
//                       Feather.chevron_down,
//                       color: AppColor.black,
//                     ),
//                     isDense: false,
//                     iconSize: 24.w,
//                     alignment: Alignment.centerLeft,
//                     menuMaxHeight: 300.h,
//                     value: selectedAlbum.value,
//                     onChanged: (value) async {
//                       selectedAlbum.value = value ?? '';
//                       mediaList.value = List.from(await filteredAlbumList.value
//                           .firstWhere((e) => e.name == value)
//                           .getAssetListPaged(page: 0, size: 20));
//                       selectedMedia.value = await mediaList.value[0].file;
//                     },
//                   ),
//                 ),
//               )
//             : SizedBox.shrink(),
//         Expanded(
//           child: mediaList.value.isNotEmpty
//               ? GridView.builder(
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 3,
//                     crossAxisSpacing: 4.w,
//                     mainAxisSpacing: 4.h,
//                   ),
//                   padding: EdgeInsets.symmetric(horizontal: 2.w),
//                   itemCount: mediaList.value.length,
//                   itemBuilder: (context, index) {
//                     AssetEntity item = mediaList.value[index];
//                     return HookBuilder(builder: (context) {
//                       var itemFile = useMemoized(() => item.file, [item]);
//                       var snapshot = useFuture(itemFile);
//                       var isSelected = useState<bool>(false);
//                       useEffect(() {
//                         Future.microtask(() async {
//                           isSelected.value = selectedMedia.value != null &&
//                                   snapshot.data != null
//                               ? selectedMedia.value!.path == snapshot.data!.path
//                               : false;
//                         });
//                         return () {};
//                       }, [selectedMedia.value]);

//                       if (snapshot.connectionState == ConnectionState.done &&
//                           snapshot.hasData) {
//                         return Stack(
//                           children: [
//                             GestureDetector(
//                               onTap: () async {
//                                 selectedMedia.value = snapshot.data;
//                               },
//                               child: snapshot.data != null
//                                   ? ReusableImage(
//                                       imagePath: snapshot.data!.path,
//                                       reusableImageType: ReusableImageType.File,
//                                       boxFit: BoxFit.fill,
//                                       width: 350.w,
//                                       height: 350.w,
//                                       cacheImage: false,
//                                       borderRadius: BorderRadius.zero,
//                                     )
//                                   : ImageSkeleton(
//                                       width: 350.w,
//                                       height: 350.w,
//                                       borderRadius: BorderRadius.zero,
//                                     ),
//                             ),
//                             isSelected.value
//                                 ? Positioned(
//                                     top: 0,
//                                     right: 0,
//                                     child: Icon(
//                                       Ionicons.checkmark_circle,
//                                       size: 18.sp,
//                                       color: AppColor.pinkButton,
//                                     ),
//                                   )
//                                 : SizedBox.shrink(),
//                           ],
//                         );
//                       }
//                       return ImageSkeleton(
//                         width: 120.w,
//                         height: 120.w,
//                         borderRadius: BorderRadius.zero,
//                       );
//                     });
//                   },
//                 )
//               : isLoading.value
//                   ? GridView.builder(
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 3,
//                         crossAxisSpacing: 4.w,
//                         mainAxisSpacing: 4.h,
//                       ),
//                       itemCount: 20,
//                       itemBuilder: (context, index) {
//                         return ImageSkeleton(
//                           width: 120.w,
//                           height: 120.w,
//                           borderRadius: BorderRadius.zero,
//                         );
//                       },
//                     )
//                   : Center(
//                       child: ReusableText(
//                         text: "No Photos",
//                         fontSize: 16.sp,
//                       ),
//                     ),
//         ),
//       ],
//     );
//   }
// }
