import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class UploadedDesignImageContainer extends HookWidget {
  final String imageSrc;
  final VoidCallback? onRemove;
  final bool disableRemove;
  const UploadedDesignImageContainer({
    required this.imageSrc,
    this.onRemove,
    this.disableRemove = false,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Container(
      height: tablet.value ? 90.h : 87.h,
      width: tablet.value ? 120.w : 87.w,
      decoration: BoxDecoration(
          border: Border.all(
            color: AppColor.pinkButton,
          ),
          borderRadius: BorderRadius.circular(10.r)),
      child: Stack(
        children: [
          ReusableImage(
            fullScreen: true,
            imageUrl: imageSrc,
            boxFit: BoxFit.cover,
            height: tablet.value ? 90.h : 87.h,
            width: tablet.value ? 120.w : 87.w,
            borderRadius: BorderRadius.circular(10.r),
          ),
          if (!disableRemove)
            Positioned(
              right: 0.w,
              top: 0.w,
              child: ReusableCloseIcon(
                size: tablet.value ? 24.sp : 18.sp,
                onTap: () {
                  if (!disableRemove && onRemove != null) {
                    onRemove!();
                  }
                },
              ),
            )
        ],
      ),
    );
  }
}
