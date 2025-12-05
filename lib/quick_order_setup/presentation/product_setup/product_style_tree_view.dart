
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';

class LibraryProductStyleTree extends HookWidget {
  LibraryProductStyleTree(
    this.styles,
    this.title,
  );
  final List<ProductSubcategory> styles;
  final String title;

  @override
  Widget build(BuildContext context) {
    // Find Style with Maximum Styles Length and Set Height According to That
    double setParentContainerHeight() {
      double height = 0;
      ProductSubcategory maxItemStyle =
          styles.reduce((a, b) => (a.styles?.length ?? 0) < (b.styles?.length ?? 0) ? b : a);
      height = 263.h + ((maxItemStyle.styles?.length ?? 0) * 51.h);
      return height;
    }

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Tree View",
          textStyle: TextStyle(
            fontSize: 16.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(),
        actions: [
          GestureDetector(
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.none,
              ),
            ),
          ),
          GestureDetector(
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.none,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: Container(
            width: double.maxFinite,
            height: setParentContainerHeight(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 40.h,
                ),
                ReusableImage(
                  reusableImageType: ReusableImageType.Assets,
                  assetsImageName: PngImages.logo,
                  width: 149.w,
                  height: 52.h,
                  boxFit: BoxFit.contain,
                ),
                SizedBox(
                  height: 40.h,
                ),
                Container(
                  width: 205.w,
                  height: 52.h,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(
                      width: 1.w,
                      color: Colors.black,
                    ),
                    borderRadius: BorderRadius.circular(14.w),
                  ),
                  child: Center(
                    child: ReusableText(
                      text: title,
                      color: Colors.black,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                ),
                Container(
                  height: 26.369.h,
                  width: 1.701.w,
                  color: Colors.black,
                ),
                Container(
                  width: ((48.2).w + 4.w) * (styles.length),
                  height: 1.h,
                  margin: EdgeInsets.symmetric(horizontal: 30.w),
                  color: Colors.black,
                ),
                styles.isNotEmpty
                    ? Expanded(
                        child: Container(
                          width: double.maxFinite,
                          // height: double.maxFinite,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          alignment: Alignment.center,
                          child: ListView.separated(
                            itemCount: styles.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.zero,
                            physics: ClampingScrollPhysics(),
                            itemBuilder: (context, index) {
                              var item = styles[index];
                              return SizedBox(
                                width: 48.2.w,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 22.369.h,
                                      width: 1.701.w,
                                      color: Colors.black,
                                    ),
                                    Container(
                                      width: 48.2.w,
                                      height: 27.22.h,
                                      padding: EdgeInsets.all(2.w),
                                      decoration: BoxDecoration(
                                        color: Color(0xffFDB8F2),
                                        border: Border.all(
                                          width: 1.w,
                                          color: Colors.black,
                                        ),
                                        borderRadius: BorderRadius.circular(4.w),
                                      ),
                                      child: Center(
                                        child: ReusableText(
                                          text: item.name,
                                          maxLines: 2,
                                          textAlign: TextAlign.center,
                                          fontSize: 8.5.sp,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: AppFont.poppins,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: SingleChildScrollView(
                                        physics: NeverScrollableScrollPhysics(),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: item.styles != null && item.styles!.isNotEmpty
                                              ? item.styles?.map(
                                                  (e) {
                                                    return Container(
                                                      width: 48.2.w,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Container(
                                                            height: 22.369.h,
                                                            width: 1.701.w,
                                                            color: Colors.black,
                                                          ),
                                                          Container(
                                                            width: 48.2.w,
                                                            height: 27.22.h,
                                                            padding: EdgeInsets.all(2.w),
                                                            decoration: BoxDecoration(
                                                              color: Color(0xffFDB8F2),
                                                              border: Border.all(
                                                                width: 1.w,
                                                                color: Colors.black,
                                                              ),
                                                              borderRadius: BorderRadius.circular(4.w),
                                                            ),
                                                            child: Center(
                                                              child: ReusableText(
                                                                text: e.catStyleName,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.center,
                                                                fontSize: 8.5.sp,
                                                                fontWeight: FontWeight.w600,
                                                                fontFamily: AppFont.poppins,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ).toList() as List<Widget>
                                              : [SizedBox()],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => SizedBox(
                              width: 5.5.w,
                            ),
                          ),
                        ),
                      )
                    : SizedBox.shrink(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
