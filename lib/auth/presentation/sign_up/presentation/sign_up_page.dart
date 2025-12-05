// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/auth/presentation/sign_up/presentation/widgets/sign_up_authentication_box.dart';
import '../../../../app/aap_widgets/reusable_text/reusable_text.dart';
import '../../../../app/app_color/app_color.dart';
import '../../../../app/app_png_images/png_images.dart';
import '../../../../app/app_routes_name/app_route_name.dart';
import '../../../../app/app_svg_images/svg_images.dart';

// ignore: must_be_immutable
class SignUpPage extends StatelessWidget {
  const SignUpPage({this.storeType, super.key, required this.onTap});
  final String? storeType;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) => SafeArea(
        child: Scaffold(
          // resizeToAvoidBottomInset: false,
          // backgroundColor: AppColor.pinkAuthBackground,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                left: 0,
                top: 0,
                right: 0,
                height: MediaQuery.sizeOf(context).height,
                child: Image.asset(
                  PngImages.loginBackground,
                  alignment: Alignment.topRight,
                  color: Colors.white,
                  fit: BoxFit.none,
                ),
              ),

              Positioned(
                top: 90.h,
                left: 10.w,
                right: 5.w,
                child: InkWell(
                  child: SignUpAuthenticationBox(
                    onTap: onTap,
                    storeType: storeType ?? '',
                  ),
                ),
              ),
              // ),
              Positioned(
                top: 32.h,
                right: 20.w,
                child: SvgPicture.asset(
                  SvgImages.appLogo,
                  height: 30.h,
                  fit: BoxFit.fitHeight,
                ),
              ),
              Positioned(
                bottom: 20.h,
                left: 20.w,
                child: InkWell(
                  onTap: () {
                    GoRouter.of(context).push(AppRouteName.supportPage);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.arrow_right,
                        color: AppColor.whiteText,
                        size: 30,
                      ),
                      ReusableText(
                        text: 'Need Help?',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColor.whiteText,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 20,
                left: 10,
                child: IconButton(
                  onPressed: () {
                    GoRouter.of(context).go(AppRouteName.categorySectionRouteName);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
