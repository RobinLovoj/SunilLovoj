import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ProductDeletePopup {
  final BuildContext context;
  final VoidCallback? onDelete;
  final String title;
  final String description;

  const ProductDeletePopup({
    Key? key,
    required this.context,
    required this.onDelete,
    this.title = "Delete Fabric",
    this.description = "Are you sure you want to delete this fabric?\nBy deleting, you will lose this fabric forever.",
  });

  deletePopup() {
    ReusableDailog(
      context: context,
      alertActions: [
        HookBuilder(builder: (context) {
          final tablet = useListenable(isTablet);
          return ReusableButton(
            onPressed: () {
              Navigator.pop(context);
            },
            width: tablet.value ? 120.w : 80.w,
            hight: 36.h,
            buttonBackgroundColor: Colors.white,
            borderSideColor: AppColor.pinkButton,
            fontSize: tablet.value ? 18.sp : 14.sp,
            textColor: AppColor.black,
            text: "No",
          );
        }),
        HookBuilder(
          builder: (context) {
            var isDeleting = useState<bool>(false);
            final tablet = useListenable(isTablet);
            return ReusableButton(
              onPressed: () async {
                if (!isDeleting.value) {
                  isDeleting.value = true;
                  try {
                    onDelete?.call();
                    Navigator.pop(context);
                  } finally {
                    isDeleting.value = false;
                  }
                }
              },
              isLoading: isDeleting.value,
              loadingColorLeftDot: AppColor.white,
              loadingColorRightDot: AppColor.white,
              width: tablet.value ? 120.w : 80.w,
              hight: 36.h,
              fontSize: tablet.value ? 18.sp : 14.sp,
              text: "Yes",
            );
          },
        ),
      ],
      titlePadding: EdgeInsets.only(left: 12.w, right: 12.w, top: 12.h),
      alertTitle: HookBuilder(builder: (context) {
        final tablet = useListenable(isTablet);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: title,
              fontSize: tablet.value ? 24.sp : 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColor.black,
            ),
            InkWell(
              child: Icon(
                AntDesign.closecircle,
                color: AppColor.pinkButton,
                size: tablet.value ? 28.sp : 24.sp,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      }),
      borderRadius: 12.r,
      barrierDismiss: true,
      alertContent: HookBuilder(builder: (context) {
        final tablet = useListenable(isTablet);
        return ReusableText(
          text: description,
          fontSize: tablet.value ? 18.sp : 14.sp,
          maxLines: 6,
          fontWeight: FontWeight.w400,
          color: Color.fromARGB(255, 143, 143, 143),
        );
      }),
    ).alert();
  }
}
