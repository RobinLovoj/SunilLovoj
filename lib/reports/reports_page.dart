import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/reports/reports_list.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Reports',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              ListView.separated(
                  padding: EdgeInsets.only(top: 20.h),
                  separatorBuilder: (context, index) => SizedBox(
                        height: 20,
                      ),
                  shrinkWrap: true,
                  itemCount: reportsList.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Card(
                      elevation: 0,
                      child: ListTile(
                        onTap: () {
                          if (index == 0) {
                            GoRouter.maybeOf(context)
                                ?.push(AppRouteName.reportCustomerRouteName);
                          }
                        },
                        shape: RoundedRectangleBorder(
                          side: BorderSide(width: 2, color: Color(0xffE8E6EA)),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        title: ReusableText(
                          text: reportsList[index].title,
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_sharp,
                          color: AppColor.pinkButton,
                          size: 15,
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
