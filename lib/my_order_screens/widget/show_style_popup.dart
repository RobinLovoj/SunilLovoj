import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

Future<void> showStyleBottomSheet(BuildContext context, {required List<Category> styles}) async {
  final validStyles = styles.where((style) => style.styles != null && style.styles!.isNotEmpty).toList();

  if (validStyles.isEmpty) return;

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) => _StyleBottomSheetContent(styles: validStyles),
  );
}

class _StyleBottomSheetContent extends StatelessWidget {
  final List<Category> styles;

  const _StyleBottomSheetContent({required this.styles});

  @override
  Widget build(BuildContext context) {
    // Calculate dynamic height based on content
    final maxHeight = MediaQuery.of(context).size.height * 0.8;
    final minHeight = MediaQuery.of(context).size.height * 0.3;

    return Container(
      constraints: BoxConstraints(
        maxHeight: maxHeight,
        minHeight: minHeight,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            margin: EdgeInsets.only(top: 8.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: "Styles",
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
                ReusableCloseIcon(
                  iconColor: AppColor.pinkButton,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),

          // Divider
          Divider(
            height: 1.h,
            color: Colors.grey[200],
          ),

          // Grid content
          Flexible(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 0.85, // Adjust based on your content
                ),
                itemCount: styles.length,
                itemBuilder: (context, index) {
                  return _StyleGridItem(
                    category: styles[index],
                  );
                },
              ),
            ),
          ),

          // Bottom safe area
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}

class _StyleGridItem extends StatelessWidget {
  final Category category;

  const _StyleGridItem({required this.category});

  @override
  Widget build(BuildContext context) {
    // Safety check
    if (category.styles == null || category.styles!.isEmpty) {
      return const SizedBox.shrink();
    }

    final style = category.styles!.first;

    return GestureDetector(
      onTap: () => _onImageTap(context),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xff979797)),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(8.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: ReusableImage(
                    imageUrl: style.styleImage,
                    width: double.infinity,
                    boxFit: BoxFit.contain,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
            ),

            // Text content
            Expanded(
              flex: 2,
              child: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ReusableText(
                      text: category.name ?? '',
                      maxLines: 2,
                      fontFamily: AppFont.jost,
                      textAlign: TextAlign.center,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 2.h),
                    ReusableText(
                      text: style.styleType ?? '',
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      fontFamily: AppFont.jost,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.pinkButton,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onImageTap(BuildContext context) {
    final style = category.styles?.first;
    if (style?.styleImage != null) {
      displayLargeImage(
        context,
        path: style!.styleImage.toString(),
        imageType: ReusableImageType.Network,
      );
    }
  }
}

// Alternative usage with more customization options
Future<void> showStyleBottomSheetCustom(
  BuildContext context, {
  required List<Category> styles,
  int crossAxisCount = 2,
  double childAspectRatio = 0.85,
  bool isDismissible = true,
  bool enableDrag = true,
}) async {
  final validStyles = styles.where((style) => style.styles != null && style.styles!.isNotEmpty).toList();

  if (validStyles.isEmpty) return;

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    builder: (BuildContext context) => _CustomStyleBottomSheet(
      styles: validStyles,
      crossAxisCount: crossAxisCount,
      childAspectRatio: childAspectRatio,
    ),
  );
}

class _CustomStyleBottomSheet extends StatelessWidget {
  final List<Category> styles;
  final int crossAxisCount;
  final double childAspectRatio;

  const _CustomStyleBottomSheet({
    required this.styles,
    required this.crossAxisCount,
    required this.childAspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            children: [
              // Drag handle
              Container(
                margin: EdgeInsets.only(top: 8.h),
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),

              // Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: "Styles",
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    ReusableCloseIcon(
                      iconColor: AppColor.pinkButton,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),

              Divider(height: 1.h, color: Colors.grey[200]),

              // Grid content with scroll controller
              Expanded(
                child: GridView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.all(16.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: childAspectRatio,
                  ),
                  itemCount: styles.length,
                  itemBuilder: (context, index) {
                    return _StyleGridItem(category: styles[index]);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
