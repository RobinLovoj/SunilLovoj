import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/my_order_screens/widget/show_special_instruction_popup.dart' show VideoThumbnailWidget; // reuse thumbnail widget
import 'package:lovoj/root/root_presentation/root_page.dart';

void showWorkerMediaBottomSheet(
  BuildContext context, {
  required String title,
  required List<String> photos,
  required List<String> videos,
}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return _WorkerMediaSheet(title: title, photos: photos, videos: videos);
    },
  );
}

class _WorkerMediaSheet extends HookWidget {
  final String title;
  final List<String> photos;
  final List<String> videos;

  const _WorkerMediaSheet({required this.title, required this.photos, required this.videos});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final selectedTab = useState(1); // 0 for Photos, 1 for Videos (default)
    
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: Column(
        children: [
          SizedBox(height: 8.h),
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2.r)),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: ReusableText(
                    text: title, 
                    fontSize: tablet.value ? 20.sp : 18.sp, 
                    fontWeight: FontWeight.w600
                  ),
                ),
                ReusableCloseIcon(iconColor: AppColor.pinkButton, onTap: () => context.pop()),
              ],
            ),
          ),
          
          // Tab Bar for Photos/Videos (default on Videos)
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => selectedTab.value = 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: selectedTab.value == 0 ? AppColor.pinkButton : Colors.transparent,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: ReusableText(
                          text: 'Photos (${photos.length})',
                          fontSize: tablet.value ? 16.sp : 14.sp,
                          fontWeight: FontWeight.w600,
                          color: selectedTab.value == 0 ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => selectedTab.value = 1,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: selectedTab.value == 1 ? AppColor.pinkButton : Colors.transparent,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: ReusableText(
                          text: 'Videos (${videos.length})',
                          fontSize: tablet.value ? 16.sp : 14.sp,
                          fontWeight: FontWeight.w600,
                          color: selectedTab.value == 1 ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 16.h),
          
          // Media Content
          Expanded(
            child: Builder(builder: (context) {
              if (photos.isEmpty && videos.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        size: tablet.value ? 80.sp : 60.sp,
                        color: Colors.grey[400],
                      ),
                      SizedBox(height: 16.h),
                      ReusableText(
                        text: 'No media found',
                        fontSize: tablet.value ? 18.sp : 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                      SizedBox(height: 8.h),
                      ReusableText(
                        text: 'No photos or videos available for this step',
                        fontSize: tablet.value ? 14.sp : 12.sp,
                        color: Colors.grey[500],
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }
              
              // Show all media if only one type exists, otherwise show based on selected tab
              final shouldShowAll = photos.isEmpty || videos.isEmpty;
              final currentPhotos = shouldShowAll ? photos : (selectedTab.value == 0 ? photos : []);
              final currentVideos = shouldShowAll ? videos : (selectedTab.value == 1 ? videos : []);
              
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Photos Section
                    if (currentPhotos.isNotEmpty) ...[
                      if (shouldShowAll) ...[
                        ReusableText(
                          text: 'Photos (${photos.length})', 
                          fontSize: tablet.value ? 18.sp : 16.sp, 
                          fontWeight: FontWeight.w600
                        ),
                        SizedBox(height: 12.h),
                      ],
                      _buildMediaGrid(
                        context: context,
                        mediaList: currentPhotos.cast<String>(),
                        isVideo: false,
                        tablet: tablet.value,
                      ),
                      SizedBox(height: 20.h),
                    ],
                    
                    // Videos Section
                    if (currentVideos.isNotEmpty) ...[
                      ReusableText(
                        text: 'Videos (${videos.length})', 
                        fontSize: tablet.value ? 18.sp : 16.sp, 
                        fontWeight: FontWeight.w600
                      ),
                      SizedBox(height: 12.h),
                      _buildMediaGrid(
                        context: context,
                        mediaList: currentVideos.cast<String>(),
                        isVideo: true,
                        tablet: tablet.value,
                      ),
                    ],
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
  
  Widget _buildMediaGrid({
    required BuildContext context,
    required List<String> mediaList,
    required bool isVideo,
    required bool tablet,
  }) {
    final crossAxisCount = tablet ? 4 : 3;
    final aspectRatio = 1.0;
    
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: aspectRatio,
      ),
      itemCount: mediaList.length,
      itemBuilder: (context, index) {
        final mediaUrl = mediaList[index];
        
        return GestureDetector(
          onTap: () => displayLargeImage(
            context, 
            path: mediaUrl, 
            type: isVideo ? FullScreenType.VIDEO : FullScreenType.IMAGE
          ),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Stack(
                children: [
                  // Media Content
                  if (isVideo)
                    VideoThumbnailWidget(
                      videoUrl: mediaUrl,
                      onTap: () => displayLargeImage(
                        context, 
                        path: mediaUrl, 
                        type: FullScreenType.VIDEO
                      ),
                      width: double.infinity,
                      height: double.infinity,
                      showBorder: false,
                      radius: 0,
                    )
                  else
                    ReusableImage(
                      imageUrl: mediaUrl,
                      reusableImageType: ReusableImageType.Network,
                      width: double.infinity,
                      height: double.infinity,
                      boxFit: BoxFit.cover,
                    ),
                  
                  // Play Icon overlay removed; VideoThumbnailWidget already draws one
                  
                  // Media Counter Badge
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColor.pinkButton,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: ReusableText(
                        text: '${index + 1}',
                        fontSize: tablet ? 12.sp : 10.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        );
      },
    );
  }
} 