import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class Logout {
  static void showLogoutConfirmationPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: HookBuilder(builder: (context) {
            final tablet = useListenable(isTablet);
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r), // Rounded corners
              ),
              insetAnimationDuration: const Duration(milliseconds: 300), // Animation
              insetAnimationCurve: Curves.easeInOut,
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.all(18.w),
                      decoration: BoxDecoration(
                        color: AppColor.pinkText.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(18.r),
                      ),
                      child: Icon(
                        Icons.logout,
                        size: tablet.value ? 48.sp : 32.sp,
                        color: AppColor.pinkText,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    ReusableText(
                      text: "Logout Confirmation",
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w600,
                      fontSize: tablet.value ? 26.sp : 20.sp,
                      color: AppColor.black,
                    ),
                    SizedBox(height: 0.8),
                    ReusableText(
                      text: "Are you sure you want to logout?",
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w400,
                      fontSize: tablet.value ? 22.sp : 16.sp,
                      color: AppColor.greyText,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close dialog
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.white,
                            side: BorderSide(color: AppColor.pinkText),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: tablet.value ? 24.w : 20.w, vertical: 10.h),
                          ),
                          child: ReusableText(
                            text: "Cancel",
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: tablet.value ? 24.sp : 18.sp,
                            color: AppColor.pinkText,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close dialog

                            // Logout functionality
                            SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                            SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                            SecureStorage().deleteSecureData(StorageKey.TOKEN).then((res) {
                              context.read<HomeBloc>().stores?.clear();
                              context.read<DrawerCubit>().currentIndex = 0;
                              context.read<DrawerCubit>().isHome = true;
                              context.read<GlobalDataCubit>().clear();
                              QuickOrderFormState().clearALl();
                              context.go(AppRouteName.categorySectionRouteName);
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.pinkText,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: tablet.value ? 24.w : 20.w, vertical: 10.h),
                          ),
                          child: ReusableText(
                            text: "Logout",
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w600,
                            fontSize: tablet.value ? 24.sp : 18.sp,
                            color: AppColor.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
