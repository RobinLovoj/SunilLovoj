import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/category_selection/model/image.dart';
import 'package:lovoj/localization/app_localization.dart';

class RoleCards extends HookWidget {
  RoleCards({
    super.key,
    required this.title,
    required this.image,
    required this.subtexts,
    required this.isLeft,
    this.imageList,
    required this.isInitial,
    required this.isExpended,
    required this.index,
  });
  final String title;
  final String image;
  final String subtexts;
  final bool isLeft;
  final int index;
  final bool isExpended;
  final bool isInitial;
  final List<Images?>? imageList;
  // final ValueNotifier<int> _index = ValueNotifier(0);
  final List<String?> palaceHolderImage = [
    PngImages.designer,
    PngImages.fabric,
    PngImages.factory,
    PngImages.accessoriesImg
  ];

  @override
  Widget build(BuildContext context) => Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 40.h,
            child: Container(
              width: 163.w,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32.r),
                color: Color(0xFFFFFFFF),
                border: Border.all(
                  width: 1.w,
                  color: Color(
                    0xFFA9A9A9,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 89.h,
                  ),
                  ReusableText(
                    text:
                        getTranslated(title.toLowerCase().toString(), context),
                    fontSize: 18.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF000000),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  ReusableText(
                    text: getTranslated(
                        subtexts.toLowerCase().trim().replaceAll('/', '_'),
                        context),
                    maxLines: 2,
                    fontFamily: AppFont.roboto,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF5A5A5A),
                    overflow: TextOverflow.visible,
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  ReusableButton(
                    isBoxDecoration: true,
                    boxShadowColor: AppColor.pinkButton.withAlpha(30),
                    spreadRadius: 0,
                    blurRadius: 60.r,
                    elevation: WidgetStatePropertyAll(0),
                    onPressed: () {
                      // if (title == 'Stylist') {
                      //   context.push('${AppRouteName.stylistPage}/stylish');
                      // } else {
                      //   ShowDataAlert.showDataAlert(
                      //     context: context,
                      //     title: title,
                      //     imageList: imageList,
                      //     subtexts: subtexts,
                      //     index: _index,
                      //   );
                      // }
                    },
                    text: getTranslated('continue', context),
                    borderRadius: 15.r,
                    style: TextStyle(fontFamily: AppFont.poppins),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    hight: 47.h,
                    width: 125.w,
                  ),
                  SizedBox(
                    height: 20.h,
                  )
                ],
              ),
            ),
          ),
          Positioned(
            top: -0,
            child: AnimatedContainer(
              duration: Duration(microseconds: 300),
              alignment: Alignment.center,
              height: 101.h,
              width: 163.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: ReusableImage(
                  assetsImageName: image,
                  reusableImageType: ReusableImageType.Assets,
                  boxFit: BoxFit.cover,
                  placeholder: palaceHolderImage[index],
                  width: 101.w,
                  height: 101.w,
                ),
              ),
            ),
          ),
        ],
      );
}
