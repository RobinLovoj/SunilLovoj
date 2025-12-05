import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/auth/presentation/sign_up/presentation/widgets/sign_up_authentication_box.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'widgets/authentication_box.dart';

class FlipCardPage extends HookWidget with ValidationMixin {
  final String storeName;

  const FlipCardPage({
    Key? key,
    required this.storeName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = useFlipCardController();
    final tablet = useListenable(isTablet);

    final backgroundImage = useMemoized(
      () => DecorationImage(
        fit: BoxFit.cover,
        image: AssetImage(PngImages.loginBackground),
      ),
      [PngImages.loginBackground],
    );

    return Scaffold(
      body: SafeArea(
        child: DecoratedBox(
          decoration: BoxDecoration(image: backgroundImage),
          child: Column(
            children: [
              Expanded(
                flex: 9,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 27.h),
                      _buildHeader(isTablet: tablet.value),
                      SizedBox(height: 37.h),
                      _buildFlipCard(controller, isTablet: tablet.value),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 22.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader({bool isTablet = false}) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w),
      child: SizedBox(
        height: 50.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReusablebackButton(
              height: 44.h,
              width: 44.w,
            ),
            Padding(
              padding: EdgeInsets.only(left: 65.w),
              child: SvgPicture.asset(
                SvgImages.appLogo,
                height: 50.h,
                fit: BoxFit.fitHeight,
              ),
            ),
            isTablet
                ? SizedBox(
                    width: 120.w,
                  )
                : Spacer()
          ],
        ),
      ),
    );
  }

  Widget _buildFlipCard(FlipCardController controller, {bool isTablet = false}) {
    return FlipCard(
      key: const ValueKey('main_flip_card'),
      direction: Axis.horizontal,
      initialSide: CardSide.front,
      controller: controller,
      flipOnTouch: false,
      duration: const Duration(milliseconds: 1500),
      fill: Fill.none,
      alignment: Alignment.center,
      front: AuthenticationBox(
        key: const ValueKey('auth_box'),
        label: 'welcomeback',
        storeType: storeName,
        storeName: storeName,
        isTablet: isTablet,
        onTap: () => controller.flip(),
      ),
      back: SignUpAuthenticationBox(
        key: const ValueKey('signup_auth_box'),
        storeType: storeName,
        isTablet: isTablet,
        onTap: () => controller.flip(),
      ),
    );
  }
}
