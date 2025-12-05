import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/about_us.dart/about_us_mock_data/about_us_mock_data.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/html_view/html_viewer.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AboutUsListPage extends HookWidget {
  const AboutUsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        centerTitle: true,
        title: ReusableText(
          text: "About Us",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 18.sp,
            color: Color(0xff252836),
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          children: [
            ListView.separated(
              itemCount: aboutUsList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: tablet.value ? 10.h : 5.h),
                  decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xffE8E6EA),
                      ),
                      borderRadius: BorderRadius.circular(15.r)),
                  child: ListTile(
                    onTap: () {
                      switch (index) {
                        case 0:
                          context.push(AppRouteName.aboutUsPage);
                          break;
                        case 1:
                          context.push(AppRouteName.html_viewer, extra: HtmlType.TERMS_OF_USE);
                          break;
                        case 2:
                          context.push(AppRouteName.html_viewer, extra: HtmlType.TERMS_OF_USE);
                          break;
                        case 3:
                          GoRouter.of(context).push(AppRouteName.supportPage);
                          break;
                        default:
                      }
                    },
                    contentPadding: EdgeInsets.zero,
                    title: ReusableText(
                      text: aboutUsList[index].title,
                      fontSize: tablet.value ? 16.sp : 14.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                      color: Color(0xff000000),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColor.pinkButton,
                      size: 20.w,
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(
                height: 20.h,
              ),
            )
          ],
        ),
      ),
    );
  }
}
