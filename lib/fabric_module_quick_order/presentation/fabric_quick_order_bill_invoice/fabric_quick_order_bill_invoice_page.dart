// ignore_for_file: must_be_immutable, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/fabric_module_quick_order/mock_data/fabric_mock_data.dart';

class FabricQuickOrderBillInvoicePage extends HookWidget {
  FabricQuickOrderBillInvoicePage();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        onPressed: () {
          Navigator.pop(context);
        },
        title: ReusableText(
          text: 'Bill & Invoice',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: SvgPicture.asset(
          SvgImages.appBarCategory,
          fit: BoxFit.none,
        ),
      ),
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => SizedBox(
                        height: 20.h,
                      ),
                      itemCount: fabricExpandedList.length,
                      itemBuilder: (context, index) {
                        return HookBuilder(
                          builder: (context) {
                            final _animationController = useAnimationController(
                                duration: Duration(milliseconds: 300),
                                initialValue: 0);
                            var _isStyleCustomerDetails =
                                useState<bool>(index == 0);
                            useEffect(() {
                              if (index == 0) {
                                _animationController.forward();
                              }
                              return () {};
                            }, []);
                            return Theme(
                                data: Theme.of(context)
                                    .copyWith(dividerColor: Colors.transparent),
                                child: Container(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w),
                                  width: double.maxFinite,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Color(0xffCBCBCB), width: 1.w),
                                      borderRadius:
                                          BorderRadius.circular(23.w)),
                                  child: ExpansionTile(
                                    childrenPadding: EdgeInsets.zero,
                                    initiallyExpanded: index == 0,
                                    onExpansionChanged: (value) {
                                      _isStyleCustomerDetails.value =
                                          !_isStyleCustomerDetails.value;
                                      if (_isStyleCustomerDetails.value) {
                                        _animationController.forward();
                                      } else {
                                        _animationController.reverse();
                                      }
                                    },
                                    title: ReusableText(
                                      text: fabricExpandedList[index].title,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff0E0E0E),
                                      fontFamily: AppFont.poppins,
                                    ),
                                    trailing: AnimatedBuilder(
                                      animation: _animationController,
                                      builder: (context, child) =>
                                          Transform.rotate(
                                        angle: _animationController.value * 1.6,
                                        child: Icon(
                                          Icons.keyboard_arrow_right_outlined,
                                          color: AppColor.pinkText,
                                        ),
                                      ),
                                    ),
                                    expandedCrossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // _childrens[index]
                                      fabricExpandedList[index].child
                                    ],
                                  ),
                                ));
                          },
                        );
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          child: Container(
                            margin: EdgeInsets.all(10),
                            height: 52.h,
                            width: 52.w,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1.w, color: Color(0xffE8E6EA)),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Image.asset(
                              PngImages.pdfImg,
                              alignment: Alignment.topRight,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),
                        Container(
                          child: Container(
                            margin: EdgeInsets.all(10),
                            height: 52.h,
                            width: 52.w,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1.w, color: Color(0xffE8E6EA)),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.share_outlined,
                                  color: AppColor.pinkButton,
                                )),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReusableButton(
                    width: 161.w,
                    hight: 52.h,
                    onPressed: () {},
                    text: 'Incomplete',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    textColor: AppColor.pinkText,
                    fontFamily: AppFont.poppins,
                    borderSideColor: AppColor.pinkButtonShadowColor,
                    buttonBackgroundColor: AppColor.whiteText,
                  ),
                  ReusableButton(
                    isBoxDecoration: true,
                    width: 161.w,
                    hight: 52.h,
                    onPressed: () {},
                    text: 'Complete',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    textColor: AppColor.whiteText,
                    borderSideColor: AppColor.pinkButtonShadowColor,
                    fontFamily: AppFont.poppins,
                  ),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
