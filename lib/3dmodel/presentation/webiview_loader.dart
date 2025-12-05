import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class WebViewLoaderWidget extends HookWidget {
  ValueNotifier<int> progress = ValueNotifier(0);
  WebViewLoaderWidget({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withValues(alpha: 0.6),
      width: double.maxFinite,
      height: 600.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LoadingAnimationWidget.inkDrop(
            color: AppColor.pinkButton,
            size: 60.sp,
          ),
          SizedBox(
            height: 15.h,
          ),
          ReusableText(
            text: 'Loading... ${progress.value}%',
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          )
        ],
      ),
    );
  }
}
