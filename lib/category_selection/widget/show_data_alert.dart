import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ShowDataAlert {
  static showDataAlert({
    required BuildContext context,
    required title,
    required subtexts,
    required ValueNotifier<int> index,
    required List<String?>? imageList,
    VoidCallback? handleWhenClose,
  }) {
    showDialog(
        context: context,
        builder: (context) {
          return HookBuilder(builder: (context) {
            var _cIndex = useState<int>(index.value);
            final _pageController = usePageController();
            final tablet = useListenable(isTablet);
            _pageController.addListener(() {
              _cIndex.value = _pageController.page!.round();
              _cIndex.notifyListeners();
            });

            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: AlertDialog(
                actionsAlignment: MainAxisAlignment.center,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    26.r,
                  ),
                ),
                contentPadding: EdgeInsets.only(
                  top: 5.w,
                ),
                titlePadding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
                title: AppBar(
                  automaticallyImplyLeading: false,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  toolbarHeight: 40.h,
                  centerTitle: true,
                  title: ReusableText(
                    text: getTranslated(title.toString().toLowerCase(), context),
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                    fontFamily: AppFont.poppins,
                  ),
                  actions: [
                    Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          MaterialIcons.cancel,
                          color: AppColor.pinkButton,
                          size: 24.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                content: SizedBox(
                  width: tablet.value ? 372.w : 342.w,
                  height: tablet.value ? 467.h : 356.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            child: SizedBox(
                              height: tablet.value ? 290.h : 160.h,
                              child: PageView.builder(
                                controller: _pageController,
                                onPageChanged: (page) {
                                  _cIndex.value = page;
                                },
                                itemCount: title.toString().toLowerCase() == 'designer'
                                    ? designerImageList.length
                                    : title.toString().toLowerCase() == 'fabric'
                                        ? fabricImageList.length
                                        : title.toString().toLowerCase() == 'factory'
                                            ? factoryImageList.length
                                            : title.toString().toLowerCase() == 'stylist'
                                                ? stylistImageList.length
                                                : accessoriesImageList.length,
                                itemBuilder: (context, listIndex) {
                                  var item = title.toString().toLowerCase() == 'designer'
                                      ? designerImageList[listIndex]
                                      : title.toString().toLowerCase() == 'fabric'
                                          ? fabricImageList[listIndex]
                                          : title.toString().toLowerCase() == 'factory'
                                              ? factoryImageList[listIndex]
                                              : title.toString().toLowerCase() == 'stylist'
                                                  ? stylistImageList[listIndex]
                                                  : accessoriesImageList[listIndex];
                                  return ReusableImage(
                                    assetsImageName: item,
                                    reusableImageType: ReusableImageType.Assets,
                                    boxFit: BoxFit.contain,
                                    gaplessPlayback: true,
                                    borderRadius: BorderRadius.circular(8.r),
                                    width: 310.w,
                                    height: tablet.value ? 290.h : 160.h,
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 5.h),
                            child: Wrap(
                              runSpacing: 10.w,
                              spacing: 10.w,
                              children: imageList!
                                  .asMap()
                                  .map((key, value) => MapEntry(
                                        key,
                                        Icon(
                                          Icons.circle,
                                          size: 10.sp,
                                          color: _cIndex.value == key
                                              ? AppColor.pinkButton.withValues(alpha: 0.6)
                                              : Colors.grey,
                                        ),
                                      ))
                                  .values
                                  .toList(),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableText(
                            text: subtexts,
                            maxLines: 4,
                            fontFamily: AppFont.roboto,
                            fontSize: tablet.value ? 16.sp : 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF5A5A5A),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 20.h,
                            ),
                            child: SizedBox(
                              height: tablet.value ? 52.h : 47.h,
                              child: ReusableButton(
                                isBoxDecoration: true,
                                boxShadowColor: AppColor.pinkButton.withAlpha(30),
                                text: getTranslated('sign_in', context),
                                loadingColorLeftDot: AppColor.white,
                                loadingColorRightDot: AppColor.white,
                                fontFamily: AppFont.poppins,
                                fontSize: tablet.value ? 16.sp : 14.sp,
                                fontWeight: FontWeight.w700,
                                textColor: Color(0xffFFFFFF),
                                buttonBackgroundColor: AppColor.pinkButton,
                                onPressed: () {
                                  context.pop();
                                  if (title == 'Stylist') {
                                    context.push('${AppRouteName.stylistPage}/stylish');
                                  } else {
                                    context.push('${AppRouteName.flipCardRouteName}/$title');
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          });
        }).whenComplete(() => handleWhenClose?.call());
  }
}

List<String> designerImageList = [
  'assets/images/designerImg1.png',
  'assets/images/designerImg2.png',
  'assets/images/designerImg3.png',
  // 'assets/images/designerImg4.png',
];

List<String> fabricImageList = [
  'assets/images/fabricImg1.png',
  'assets/images/fabricImg2.png',
  'assets/images/fabricImg3.png',
  // 'assets/images/fabricImg4.png',
];

List<String> factoryImageList = [
  'assets/images/factoryImg1.png',
  'assets/images/factoryImg2.png',
  'assets/images/factoryImg3.png',
  // 'assets/images/factoryImg4.png',
];

List<String> accessoriesImageList = [
  'assets/images/accessoriesImg1.png',
  'assets/images/accessoriesImg2.png',
  'assets/images/accessoriesImg3.png',
  // 'assets/images/accessoriesImg4.png',
];

List<String> stylistImageList = [
  'assets/images/stylist_img1.png',
  'assets/images/stylist_img2.png',
  'assets/images/stylist_img3.png',
];
