import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order_setup/factory/mock_data/factory_mock_data.dart';

class SeeDetailsPage extends HookWidget {
  SeeDetailsPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'See Details',
          fontSize: ScreenUtil().setSp(18),
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(24)),
          child: Column(
            children: [
              ListView.separated(
                  padding: EdgeInsets.only(top: ScreenUtil().setHeight(20)),
                  separatorBuilder: (context, index) => SizedBox(
                        height: 20,
                      ),
                  shrinkWrap: true,
                  itemCount: seeDetailsList.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 18.h,
                        horizontal: 20.w,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(
                          width: 1.w,
                          color: Color(0xffE8E6EA),
                        ),
                      ),
                      child: InkWell(
                        onTap: () {},
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 42.w,
                                  height: 42.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: AppColor.pinkButton,
                                  ),
                                  child: Center(
                                    child: seeDetailsList[index].image,
                                  ),
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                ReusableText(
                                  text: seeDetailsList[index].title,
                                  textStyle: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppFont.poppins,
                                    color: Color(0xff000000),
                                  ),
                                ),
                              ],
                            ),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColor.pinkButton,
                              size: 18.sp,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ],
          ),
        ),
      )),
    );
  }
}
