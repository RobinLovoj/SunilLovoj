import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/3dmodel/mock_data/3d_mock_data.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ThreeDCateogryPage extends HookWidget {
  ValueNotifier<String> gender = ValueNotifier('');
  ValueNotifier<String> productCategory = ValueNotifier('');
  ValueNotifier<bool> isLoading = ValueNotifier(false);
  ValueNotifier<List<String>> makingList = ValueNotifier([]);
  final TextEditingController? controller;
  ThreeDCateogryPage(
      {super.key,
      required this.makingList,
      required this.gender,
      required this.isLoading,
      this.controller,
      required this.productCategory});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          //   child: ReusableTextField(
          //     isRequired: false,
          //     textFormFiledHeight: 47.h,
          //     textStyle: TextStyle(
          //       fontSize: tablet.value ? 18.sp : 14.sp,
          //       fontFamily: AppFont.poppins,
          //     ),
          //     isLabelExcluded: true,
          //     excludedLabelText: "Webview URL",
          //     excludedLabelStyle: TextStyle(
          //       fontSize: tablet.value ? 18.sp : 14.sp,
          //       fontFamily: AppFont.poppins,
          //     ),
          //     controller: controller,
          //   ),
          // ),
          // SizedBox(height: 15.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReusableButton(
                onPressed: () {
                  gender.value = 'Men';
                  gender.notifyListeners();
                },
                prefixIcon: Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: ReusableSvg(
                    imageName: gender.value.toString() == 'Men' ? SvgImages.men_inactive : SvgImages.men_active,
                    width: tablet.value ? 26.sp : 20.w,
                    height: tablet.value ? 26.sp : 20.w,
                    fit: BoxFit.contain,
                  ),
                ),
                width: tablet.value ? 180.w : 123.w,
                hight: tablet.value ? 47.h : 45.h,
                text: getTranslated('Men', context),
                fontSize: tablet.value ? 26.sp : 20.sp,
                borderSideColor: AppColor.pinkButton,
                boderWidth: 1.w,
                buttonBackgroundColor: gender.value.toString() == 'Men' ? AppColor.pinkButton : AppColor.white,
                borderRadius: 7.8.r,
                textColor: gender.value.toString() == 'Men' ? AppColor.white : AppColor.pinkButton,
                fontFamily: AppFont.jost,
                fontWeight: FontWeight.w500,
              ),
              SizedBox(
                width: tablet.value ? 14.w : 11.w,
              ),
              ReusableButton(
                onPressed: () {
                  gender.value = 'Women';
                  gender.notifyListeners();
                },
                prefixIcon: Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: ReusableSvg(
                    imageName: gender.value.toString() == 'Women' ? SvgImages.women_inactive : SvgImages.women_active,
                    width: tablet.value ? 26.sp : 20.w,
                    height: tablet.value ? 26.sp : 20.w,
                    fit: BoxFit.contain,
                  ),
                ),
                text: getTranslated('Women', context),
                width: tablet.value ? 180.w : 123.w,
                hight: tablet.value ? 47.h : 45.h,
                buttonBackgroundColor: gender.value.toString() == 'Women' ? AppColor.pinkButton : AppColor.white,
                boderWidth: 1.w,
                borderSideColor: AppColor.pinkButton,
                fontSize: tablet.value ? 26.sp : 20.sp,
                borderRadius: 7.8.r,
                textColor: gender.value.toString() == 'Women' ? AppColor.white : AppColor.pinkButton,
                fontFamily: AppFont.jost,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          gender.value.isNotEmpty
              ?
              // SizedBox(
              //     width: MediaQuery.sizeOf(context).width - 40.w,
              //     height:
              //         (((gender.value == "Men" ? menCategories : womenCategories)
              //                             .length /
              //                         3)
              //                     .round() *
              //                 185.h)
              //             .h,
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: GridView.count(
                    padding: EdgeInsets.symmetric(
                      vertical: 10.h,
                    ),
                    shrinkWrap: true,
                    mainAxisSpacing: tablet.value ? 18.w : 15.w,
                    crossAxisSpacing: tablet.value ? 18.h : 15.h,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    children: (gender.value == "Men" ? menCategories : womenCategories).map<Widget>((catItem) {
                      return GestureDetector(
                        onTap: () {
                          String category = catItem.name.replaceAll("\n", " ");
                          if (makingList.value.contains(category)) {
                            productCategory.value = catItem.name;
                            productCategory.notifyListeners();
                            isLoading.value = true;
                            isLoading.notifyListeners();
                          } else {
                            ReusableSnackbar(
                              message: 'This Product is not Available in Your Store',
                              backgroundColor: AppColor.pinkButton,
                            ).showSnackMessage();
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            border: Border.all(
                              width: productCategory.value == catItem.name ? 2.5.w : 1.w,
                              color: Colors.green,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  ReusableImage(
                                    assetsImageName: catItem.image,
                                    reusableImageType: ReusableImageType.Assets,
                                    boxFit: BoxFit.contain,
                                    height: tablet.value ? 79.w : 55.w,
                                    width: tablet.value ? 79.w : 55.w,
                                  ),
                                  ReusableText(
                                    text: catItem.name,
                                    fontSize: tablet.value ? 16.sp : 14.sp,
                                    textAlign: TextAlign.center,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
