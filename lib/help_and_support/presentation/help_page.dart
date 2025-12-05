
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/help_and_support/mock_data/help_support_mock_data.dart';
import 'package:lovoj/localization/app_localization.dart';

class HelpPage extends HookWidget {
  HelpPage();
  List<String> helpTabItem = ['All', 'Services', 'General', 'Account'];
  @override
  Widget build(BuildContext context) {
    var _isTabSelected = useState<String>(helpTabItem[0]);
    return Scaffold(
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          fontSize: 18.sp,
          color: Color(0xff252836),
          fontFamily: AppFont.poppins,
          fontWeight: FontWeight.w500,
          text: getTranslated('help', context),
        ),
        actions: [
          ReusableSvg(
            onTap: () {
              context.push(AppRouteName.chatPage);
            },
            imageName: SvgImages.supportChat,
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ReusableSearchBox(
                searchHint: 'Search',
                onSearchTap: (query) {},
                onSearchQuery: (value) {},
              ),
              SizedBox(
                height: 5.h,
              ),
              ReusableText(
                text: 'FAQ',
                fontFamily: AppFont.poppins,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: Color(0xff0000000),
              ),
              SizedBox(
                height: 15.h,
              ),
              Container(
                height: 32.h,
                width: double.maxFinite,
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(width: 10.w),
                  itemCount: helpTabItem.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        _isTabSelected.value = helpTabItem[index];
                        _isTabSelected.notifyListeners();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 19.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: _isTabSelected.value == helpTabItem[index] ? Color(0xffF603D0) : Color(0xffEDEDED),
                          borderRadius: BorderRadiusDirectional.circular(
                            10.w,
                          ),
                        ),
                        child: ReusableText(
                          textAlign: TextAlign.center,
                          text: helpTabItem[index],
                          fontFamily: AppFont.poppins,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: _isTabSelected.value == helpTabItem[index] ? Color(0xffFFFFFF) : Color(0xff636363),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                flex: 8,
                child: ListView.separated(
                  padding: EdgeInsets.only(bottom: 20.h, top: 20.h),
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => SizedBox(
                    height: 20.h,
                  ),
                  itemCount: helpItemList.length,
                  itemBuilder: (context, index) {
                    return HookBuilder(
                      builder: (context) {
                        final _animationController =
                            useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
                        var _isStyleCustomerDetails = useState<bool>(false);

                        return Theme(
                            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                            child: Container(
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xffCBCBCB), width: 1.w),
                                  borderRadius: BorderRadius.circular(12.w)),
                              child: ExpansionTile(
                                onExpansionChanged: (value) {
                                  _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
                                  if (_isStyleCustomerDetails.value) {
                                    _animationController.forward();
                                  } else {
                                    _animationController.reverse();
                                  }
                                },
                                title: ReusableText(
                                  text: helpItemList[index].title,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff0E0E0E),
                                  fontFamily: AppFont.poppins,
                                  maxLines: 2,
                                ),
                                trailing: AnimatedBuilder(
                                  animation: _animationController,
                                  builder: (context, child) => Transform.rotate(
                                    angle: _animationController.value * 1.5,
                                    child: Icon(
                                      Icons.keyboard_arrow_right_outlined,
                                      color: AppColor.pinkText,
                                    ),
                                  ),
                                ),
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                                    width: double.maxFinite,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          children: [
                                            Divider(
                                              height: 2.h,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            ReusableText(
                                              text: helpItemList[index].subTitle,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xff000000).withValues(alpha: 0.7),
                                              fontFamily: AppFont.poppins,
                                              maxLines: 100,
                                              textAlign: TextAlign.start,
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ));
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
