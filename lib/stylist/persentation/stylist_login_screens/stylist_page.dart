import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/flip_card/flip_card.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/persentation/stylist_login_screens/stylist_login_page.dart';
import 'package:lovoj/stylist/persentation/stylist_login_screens/stylist_sign_up_page.dart';

late FlipCardController _controller;

class StylistPage extends HookWidget with ValidationMixin {
  final String? storeType;

  StylistPage({
    this.storeType,
  });

  @override
  Widget build(BuildContext context) {
    var _createTogle = useState<bool>(false);
    var _loginTogle = useState<bool>(false);
    var _isFrontLogin = useState<bool>(true);
    var _isSelected = useState<bool>(true);
    var _stylistType = useState<String>('Lovoj');
    final _scrollController = useScrollController();
    final tablet = useListenable(isTablet);

    useEffect(() {
      _controller = FlipCardController();
      return () {};
    }, []);

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                PngImages.loginBackground,
              ),
            ),
          ),
          child: Column(
            children: [
              Expanded(
                flex: 9,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: _isFrontLogin.value ? NeverScrollableScrollPhysics() : ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ReusablebackButton(
                              iconSize: 38.sp,
                              height: 48.w,
                              width: 48.w,
                              onPress: () {
                                // if (_isSelected.value) {
                                //   if (_stylistType.value.isEmpty) {
                                //     _isSelected.value = false;
                                //   } else if (_stylistType.value == 'Lovoj') {
                                //     _isSelected.value = false;
                                //     _stylistType.value = '';
                                //   } else {
                                //     if (_stylistType.value == 'Freelancer' && _createTogle.value == false) {
                                //       _isSelected.value = false;
                                //       _stylistType.value = '';
                                //     } else {
                                //       _isSelected.value = false;
                                //       _createTogle.value = false;
                                //       _stylistType.value = '';
                                //     }
                                //   }
                                // } else {
                                //   if (context.canPop()) {
                                //     context.pop();
                                //   } else {
                                //     context.go(AppRouteName.defaultRoute);
                                //   }
                                // }
                                context.pop();
                              },
                            ),
                            SizedBox(
                              height: 40.h,
                              child: FittedBox(
                                child: ReusableSvg(
                                  imageName: SvgImages.appLogo,
                                  fit: BoxFit.fitHeight,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 20.w,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      !_createTogle.value && !_loginTogle.value
                          ? ReusableText(
                              text: "Stylist",
                              color: AppColor.black,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              fontSize: _stylistType.value == 'Lovoj' ? 20.sp : 50.sp,
                            )
                          : SizedBox.shrink(),
                      !_createTogle.value
                          ? Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _stylistType.value == 'Lovoj' ? Colors.transparent : Color(0xffD9D9D9),
                                  width: 2.w,
                                ),
                                color: _stylistType.value == 'Lovoj' ? Colors.transparent : Colors.white,
                                borderRadius: BorderRadius.circular(
                                  20.r,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 10.r,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                              padding: EdgeInsets.symmetric(
                                  vertical: _stylistType.value == 'Lovoj' ? 40.h : 79.h,
                                  horizontal: _stylistType.value == 'Lovoj' ? 0 : 23.w),
                              margin: EdgeInsets.symmetric(
                                horizontal: tablet.value ? 64.w : 24.w,
                                vertical: _stylistType.value == 'Lovoj' ? 20.h : 80.h,
                              ),
                              child: _isSelected.value
                                  ? _stylistType.value == 'Freelancer'
                                      ? Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            ReusableButton(
                                              onPressed: () {
                                                _createTogle.value = true;
                                                _isFrontLogin.value = false;
                                              },
                                              text: "Create New Account",
                                              textColor: AppColor.black,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16.sp,
                                              buttonBackgroundColor: AppColor.white,
                                              boxShadowColor: AppColor.pinkButton.withValues(alpha: 0.3),
                                              blurRadius: 50,
                                              spreadRadius: 1.r,
                                              isBoxDecoration: true,
                                            ),
                                            SizedBox(
                                              height: 20.h,
                                            ),
                                            ReusableButton(
                                              onPressed: () {
                                                _createTogle.value = true;
                                                _loginTogle.value = true;
                                                _isFrontLogin.value = true;
                                              },
                                              text: "Login to Existing Account",
                                              textColor: AppColor.white,
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16.sp,
                                              spreadRadius: 1.r,
                                              isBoxDecoration: true,
                                            ),
                                          ],
                                        )
                                      : StylistLoginPage(
                                          isLovoj: true,
                                          onTap: () {},
                                        )
                                  : Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ReusableButton(
                                          onPressed: () {
                                            _isSelected.value = true;
                                            _stylistType.value = 'Freelancer';
                                          },
                                          text: "Freelancer",
                                          textColor: AppColor.black,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16.sp,
                                          buttonBackgroundColor: AppColor.white,
                                          boxShadowColor: AppColor.pinkButton.withValues(alpha: 0.3),
                                          blurRadius: 50,
                                          spreadRadius: 1.r,
                                          isBoxDecoration: true,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ReusableButton(
                                          onPressed: () {
                                            _isSelected.value = true;
                                            _stylistType.value = 'Lovoj';
                                          },
                                          text: "Lovoj",
                                          textColor: AppColor.white,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16.sp,
                                          spreadRadius: 1.r,
                                          isBoxDecoration: true,
                                        ),
                                      ],
                                    ),
                            )
                          : Column(
                              children: [
                                SizedBox(
                                  height: 20.h,
                                ),
                                FlipCard(
                                  alignment: Alignment.topCenter,
                                  controller: _controller,
                                  duration: Duration(milliseconds: 1500),
                                  flipOnTouch: false,
                                  back: _loginTogle.value
                                      ? Padding(
                                          padding: EdgeInsets.only(top: 30.h),
                                          child: StylitSignUpPage(
                                            onTap: () {
                                              _controller.flip();
                                              _isFrontLogin.value = true;
                                              _scrollController.animateTo(0,
                                                  curve: Curves.linear, duration: Duration(milliseconds: 500));
                                            },
                                            storeType: storeType ?? 'stylish',
                                          ),
                                        )
                                      : StylistLoginPage(
                                          onTap: () {
                                            _controller.flip();
                                            _isFrontLogin.value = false;
                                            _scrollController.animateTo(0,
                                                curve: Curves.linear, duration: Duration(milliseconds: 500));
                                          },
                                        ),
                                  front: _loginTogle.value
                                      ? StylistLoginPage(
                                          onTap: () {
                                            _controller.flip();
                                            _isFrontLogin.value = true;
                                            _isFrontLogin.value = false;
                                            _scrollController.animateTo(0,
                                                curve: Curves.linear, duration: Duration(milliseconds: 500));
                                          },
                                        )
                                      : Padding(
                                          padding: EdgeInsets.only(top: 30.h),
                                          child: StylitSignUpPage(
                                            onTap: () {
                                              _controller.flip();
                                              _isFrontLogin.value = true;
                                              _scrollController.animateTo(0,
                                                  curve: Curves.linear, duration: Duration(milliseconds: 500));
                                            },
                                            storeType: storeType ?? 'stylish',
                                          ),
                                        ),
                                ),
                              ],
                            )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 22.h,
              )
            ],
          ),
        ),
      ),
    );
  }
}
