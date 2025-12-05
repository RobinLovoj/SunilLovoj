import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/quick_order_setup/mockdata/mock_data.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class QuickOrderSetupPage extends HookWidget {
  const QuickOrderSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Quick Order Setup",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 18.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        width: double.maxFinite,
        child: ListView.separated(
            padding: EdgeInsets.only(top: 20.h),
            separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
            shrinkWrap: true,
            itemCount: quickOrderList.length,
            physics: BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                alignment: Alignment.center,
                height: tablet.value ? 80.h : 70.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.w),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff0000000d),
                      blurRadius: 60,
                      spreadRadius: 0,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  onTap: () {
                    switch (index) {
                      case 0:
                        GoRouter.of(context).push(AppRouteName.setOrderNumber);
                        break;
                      case 1:
                        GoRouter.of(context).push(AppRouteName.quickOrderSetupSelectProduct);
                        break;
                      case 2:
                        GoRouter.of(context).push(AppRouteName.quickOrderSetupMeasurementCategory);
                        break;
                      case 3:
                        GoRouter.of(context).push(AppRouteName.addButtonSetupPage);
                        break;
                      case 4:
                        GoRouter.of(context).push(AppRouteName.fontSetupPage);
                        break;

                      default:
                    }
                  },
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: Color.fromARGB(21, 184, 184, 184)),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  leading: quickOrderList[index].image,
                  title: ReusableText(
                    text: quickOrderList[index].title,
                    textStyle: TextStyle(
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.poppins,
                      color: AppColor.black,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_outlined,
                    color: AppColor.pinkButton,
                    size: tablet.value ? 24.sp : 20.sp,
                  ),
                ),
              );
            }),
      )),
    );
  }
}
