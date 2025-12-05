import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

Future<void> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String description,
  String yesText = "Yes",
  String noText = "No",
  VoidCallback? onYes,
  VoidCallback? onNo,
  bool dismissible = true,
}) {
  return showDialog(
    barrierDismissible: dismissible,
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32.r),
        ),
        child: Container(
          width: 380.w,
          padding: EdgeInsets.all(24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Title Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableText(
                    text: title,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                  ),
                  InkWell(
                    child: Icon(
                      AntDesign.closecircle,
                      color: AppColor.pinkButton,
                      size: 24.sp,
                    ),
                    onTap: () => Navigator.pop(context),
                  )
                ],
              ),

              SizedBox(height: 20.h),

              /// Description
              ReusableText(
                text: description,
                fontFamily: AppFont.poppins,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xff242424),
                maxLines: 3,
                textAlign: TextAlign.start,
              ),

              SizedBox(height: 20.h),

              /// Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ReusableButton(
                      onPressed: () {
                        Navigator.pop(context);
                        if (onNo != null) onNo();
                      },
                      text: noText,
                      hight: 40.h,
                    ),
                  ),
                  SizedBox(width: 20.w),
                  Expanded(
                    child: ReusableButton(
                      onPressed: () {
                        Navigator.pop(context);
                        if (onYes != null) onYes();
                      },
                      text: yesText,
                      hight: 40.h,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
