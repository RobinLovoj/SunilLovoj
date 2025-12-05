import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/on_bording/widget/show_notification_dailoge.dart';
import 'package:lovoj/permissions/persentation/permission_page.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:permission_handler/permission_handler.dart';

class OnBoardingPage extends HookWidget {
  OnBoardingPage({super.key});

  final List<String> imageData = [
    SvgImages.onBoarding01,
    SvgImages.onBoarding02,
    SvgImages.onBoarding03,
  ];

  final List<String> titleList = ['apparel_eco_system', 'creadit_limit', 'fast_delivery'];

  final List<String> subTitle = ['welcome_aboard', 'through_parrallel', 'get_your_fabric'];

  Future<void> _checkAndShowNotificationDialog() async {
    final status = await Permission.notification.status;
    if (!status.isGranted) {
      NotificationDailog.showNotificationDialog();
    }
  }

  Widget _buildPageIndicator(int currentIndex, int pageIndex, {bool isTablet = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Icon(
        Icons.circle,
        size: isTablet ? 12.sp : 10.sp,
        color: currentIndex == pageIndex ? AppColor.pinkAuthBackground : Colors.grey.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildOnboardingPage(BuildContext context, int index, {bool isTablet = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: isTablet ? 380.h : 260.h,
          width: isTablet ? 380.w : 260.w,
          child: ReusableSvg(
            fit: BoxFit.contain,
            height: isTablet ? 320.h : 260.h,
            width: isTablet ? 320.w : 260.w,
            imageName: imageData[index],
          ),
        ),
        SizedBox(height: 40.h),
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ReusableText(
            text: getTranslated(titleList[index], context),
            fontFamily: AppFont.poppins,
            fontSize: isTablet ? 32.sp : 22.sp,
            fontWeight: FontWeight.w700,
            textAlign: TextAlign.center,
            color: const Color(0xff000000),
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: ReusableText(
            text: getTranslated(subTitle[index], context),
            maxLines: 10,
            fontFamily: AppFont.poppins,
            fontSize: isTablet ? 18.sp : 14.sp,
            fontWeight: FontWeight.w400,
            textAlign: TextAlign.center,
            color: const Color(0xff323755),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final currentIndex = useState<int>(0);
    final tablet = useListenable(isTablet);

    useEffect(() {
      Future.delayed(Durations.extralong1, _checkAndShowNotificationDialog);
      return null;
    }, []);

    void _handleNext() {
      if (currentIndex.value < imageData.length - 1) {
        pageController.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeIn,
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            fullscreenDialog: true,
            builder: (_) => const PermissionPage(),
          ),
        ).then((_) async {
          await SecureStorage().writeSecureData(
            key: StorageKey.ONBOARDING,
            value: 'false',
          );
          if (context.mounted) {
            context.go(AppRouteName.categorySectionRouteName);
          }
        });
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Text.rich(
            TextSpan(
              text: getTranslated('already_have_an', context),
              style: TextStyle(
                fontSize: tablet.value ? 16.sp : 14.sp,
                fontWeight: FontWeight.w400,
                fontFamily: AppFont.poppins,
                color: AppColor.black,
              ),
              children: [
                TextSpan(
                  text: " ${getTranslated('signin', context)}",
                  style: TextStyle(
                    color: const Color(0xffF603D0),
                    fontWeight: FontWeight.w700,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () => context.go(AppRouteName.categorySectionRouteName),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) => didPop ? null : showExitPopup(context),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: tablet.value ? 570.h : 440.h,
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: (i) => currentIndex.value = i,
                    itemCount: imageData.length,
                    itemBuilder: (_, index) => _buildOnboardingPage(context, index, isTablet: tablet.value),
                  ),
                ),
                SizedBox(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    imageData.length,
                    (i) => _buildPageIndicator(currentIndex.value, i, isTablet: tablet.value),
                  ),
                ),
                SizedBox(height: 24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: tablet.value ? 67.w : 47.w),
                  child: ReusableButton(
                    hight: 50.h,
                    width: double.infinity,
                    onPressed: _handleNext,
                    text: getTranslated('next', context),
                    fontSize: tablet.value ? 20.sp : 16.sp,
                    textColor: Colors.white,
                    borderRadius: 15.r,
                    buttonBackgroundColor: const Color(0xffF603D0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
