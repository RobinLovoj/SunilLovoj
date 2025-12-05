import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class QuickOrderSetupSelectProductPage extends HookWidget {
  QuickOrderSetupSelectProductPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Quick Order Setup",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 18.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w400,
          ),
        ),
        leading: ReusablebackButton(),
        actions: [
          GestureDetector(
            onTap: () {
              context.pop();
              context.pop();
              BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
            },
            child: Container(
              width: tablet.value ? 22.w : 18.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: tablet.value ? 16.w : 12.w,
          ),
          GestureDetector(
            onTap: () {
              // Back To Setting
              context.pop();
              context.pop();
            },
            child: Container(
              width: tablet.value ? 22.w : 18.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
          child: Container(
        color: Color(0xffFAFAFA),
        width: double.maxFinite,
        padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: double.maxFinite,
              height: tablet.value ? 412.h : 289.h,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  width: 0.5.w,
                  color: Color(0xffe0e0e0),
                ),
                borderRadius: BorderRadius.circular(32.w),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff0000000d),
                    blurRadius: 60,
                    spreadRadius: 0,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  ReusableSvg(
                    imageName: SvgImages.stack_vector,
                    height: tablet.value ? 85.h : 55.h,
                    width: tablet.value ? 85.w : 55.w,
                    fit: BoxFit.contain,
                  ),
                  Container(
                    child: Column(
                      children: [
                        ReusableText(
                          text: "Add Product From Library",
                          fontSize: tablet.value ? 18.sp : 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: tablet.value ? 20.h : 15.sp,
                        ),
                        ReusableButton(
                          isBoxDecoration: true,
                          spreadRadius: 0,
                          blurRadius: 60,
                          elevation: WidgetStatePropertyAll(0),
                          boxShadowColor: Color.fromARGB(30, 246, 3, 208),
                          onPressed: () {
                            GoRouter.of(context).push(AppRouteName.quickOrderAddLibraryProductCat);
                          },
                          text: "Continue",
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: tablet.value ? 10.sp : 8.sp,
                  ),
                ],
              ),
            ),
            Container(
              width: double.maxFinite,
              height: tablet.value ? 412.h : 289.h,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  width: 0.5.w,
                  color: Color(0xffE0E0E0),
                ),
                borderRadius: BorderRadius.circular(32.w),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff0000000d),
                    blurRadius: 60,
                    spreadRadius: 0,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 15.h,
                  ),
                  ReusableSvg(
                    imageName: SvgImages.cubit_vector,
                    height: tablet.value ? 85.h : 55.h,
                    width: tablet.value ? 85.w : 55.w,
                    fit: BoxFit.contain,
                  ),
                  Container(
                    child: Column(
                      children: [
                        ReusableText(
                          text: "Add Your Own Product",
                          fontSize: tablet.value ? 18.sp : 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                        ),
                        SizedBox(
                          height: tablet.value ? 20.h : 15.sp,
                        ),
                        ReusableButton(
                          isBoxDecoration: true,
                          spreadRadius: 0,
                          blurRadius: 60,
                          elevation: WidgetStatePropertyAll(0),
                          boxShadowColor: Color.fromARGB(30, 246, 3, 208),
                          onPressed: () {
                            GoRouter.of(context).push(AppRouteName.quickOrderAddOwnProduct);
                          },
                          text: "Continue",
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: tablet.value ? 10.sp : 8.sp,
                  ),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
