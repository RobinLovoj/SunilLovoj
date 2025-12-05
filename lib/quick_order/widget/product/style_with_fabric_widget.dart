// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order/widget/fabric_dailoge/change_fabric_dailoge.dart';

class ProductStyleWithFabricWidget extends HookWidget {
  ProductStyleWithFabricWidget(
      {Key? key,
      required this.onRemove,
      required this.title,
      required this.type,
      required this.image,
      this.fabricImage,
      this.onChangeFabric,
      this.hideClose = false});
  final VoidCallback onRemove;
  final String title;
  final String type;
  final String image;
  final String? fabricImage;
  final bool hideClose;
  final ValueChanged<String>? onChangeFabric;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.w),
        border: Border.all(
          width: 1.w,
          color: Color(0xffe8e6ea),
        ),
        color: Color(0xffF6F6F9),
      ),
      child: Container(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 10.w,
            ),
            Expanded(
              flex: 4,
              child: Container(
                height: 70.w,
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.start,
                  alignment: WrapAlignment.center,
                  direction: Axis.vertical,
                  children: [
                    ReusableText(
                      text: title,
                      fontSize: 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 3.h,
                    ),
                    SizedBox(
                      width: 120.w,
                      child: ReusableText(
                        text: '"${type}"',
                        fontSize: 14.sp,
                        color: AppColor.pinkButton,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 20.w),
            Expanded(
              flex: 2,
              child: Container(
                height: 70.w,
                child: Center(
                  child: ReusableImage(
                    imageUrl: image,
                    reusableImageType: ReusableImageType.Network,
                    width: 82.w,
                    height: 56.w,
                    boxFit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 2,
              child: Container(
                height: 70.w,
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      ChangeFabric(
                        title.toString(),
                        context: context,
                        onSave: (image) {
                          if (image.imageUrl.isNotEmpty) {
                            onChangeFabric!(image.imageUrl);
                          }
                        },
                      ).change();
                    },
                    child: Container(
                      height: fabricImage != "No" ? 60.w : 40.w,
                      decoration: fabricImage != "No"
                          ? null
                          : BoxDecoration(
                              border: Border.all(
                                width: 1.w,
                                color: AppColor.pinkButton,
                              ),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                      child: fabricImage == 'No'
                          ? Center(
                              child: SizedBox(
                                width: 60.w,
                                child: ReusableText(
                                  text: "Change Fabric",
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10.sp,
                                  color: AppColor.pinkButton,
                                ),
                              ),
                            )
                          : ReusableImage(
                              imageUrl: fabricImage,
                              reusableImageType: ReusableImageType.Network,
                              boxFit: BoxFit.cover,
                              width: 60.w,
                              height: 60.w,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: !hideClose ? 32.w : 12.w,
              height: 32.w,
              alignment: Alignment.topRight,
              child: !hideClose
                  ? GestureDetector(
                      onTap: () {
                        onRemove();
                      },
                      child: Image.asset(
                        "assets/icon/cancel.png",
                        width: 36.w,
                        height: 36.w,
                        fit: BoxFit.cover,
                      ),
                    )
                  : SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class FabricImage {
  String imageUrl;
  ReusableImageType imageType;
  FabricImage({
    required this.imageUrl,
    this.imageType = ReusableImageType.File,
  });
}
