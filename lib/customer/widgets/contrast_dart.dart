import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';

class ContrastData extends HookWidget {
  final ContrastDatumProduct? item;
  const ContrastData({required this.item});

  @override
  Widget build(BuildContext context) {
    var _isButton = useState<bool>(false);
    final animationButtonController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);

    return item != null
        ? Column(
            children: [
              item!.categories != null && item!.categories!.isNotEmpty
                  ? ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => SizedBox(
                        height: 0.h,
                      ),
                      itemCount: item!.categories?.length ?? 0,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return item!.categories![index].styles != null &&
                                item!.categories![index].styles!.isNotEmpty &&
                                item!.categories![index].styles![0].styleFabricImage != "No"
                            ? Container(
                                width: double.maxFinite,
                                margin: EdgeInsets.only(bottom: 20.h),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.w),
                                  border: Border.all(
                                    width: 1.w,
                                    color: Color(0xffe8e6ea),
                                  ),
                                  color: Color(0xffF6F6F9),
                                ),
                                child: Container(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Container(
                                          height: 70.h,
                                          child: Center(
                                            child: Wrap(
                                              crossAxisAlignment: WrapCrossAlignment.start,
                                              alignment: WrapAlignment.center,
                                              direction: Axis.vertical,
                                              children: [
                                                ReusableText(
                                                  text: item!.categories![0].name,
                                                  fontSize: 14.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                SizedBox(
                                                  height: 3.h,
                                                ),
                                                ReusableText(
                                                  text: '"${item!.categories![0].styles![0].styleName}"',
                                                  fontSize: 14.sp,
                                                  color: AppColor.pinkButton,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          height: 70.h,
                                          child: Center(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  border: Border.all(color: AppColor.pinkText, width: 1.w),
                                                  borderRadius: BorderRadius.circular(15.w)),
                                              child: ReusableImage(
                                                imageUrl: item!.categories![0].styles![0].styleImage,
                                                reusableImageType: ReusableImageType.Network,
                                                width: 69.w,
                                                height: 34.h,
                                                boxFit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          height: 70.h,
                                          child: Center(
                                            child: Container(
                                              child: ReusableImage(
                                                imageUrl: item!.categories![index].styles![0].styleFabricImage,
                                                reusableImageType: ReusableImageType.Network,
                                                boxFit: BoxFit.fitHeight,
                                                width: 34.w,
                                                height: 34.h,
                                                borderRadius: BorderRadius.circular(2.w),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : SizedBox.shrink();
                      },
                    )
                  : SizedBox.shrink(),
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  onExpansionChanged: (value) {
                    _isButton.value = !_isButton.value;
                    if (_isButton.value) {
                      animationButtonController.forward();
                    } else {
                      animationButtonController.reverse();
                    }
                  },
                  childrenPadding: EdgeInsets.symmetric(horizontal: 16.w),
                  title: ReusableText(
                    text: "Buttons",
                    fontSize: 20.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff252836),
                  ),
                  trailing: AnimatedBuilder(
                    animation: animationButtonController,
                    builder: (context, child) => Transform.rotate(
                      angle: animationButtonController.value * 1.6,
                      child: Icon(
                        Icons.keyboard_arrow_right_outlined,
                        color: AppColor.pinkText,
                      ),
                    ),
                  ),
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 120.w,
                            child: Center(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ReusableSvg(
                                    imageName: SvgImages.checked_radio,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      ReusableImage(
                                        assetsImageName: PngImages.custom_button,
                                        reusableImageType: ReusableImageType.Assets,
                                        boxFit: BoxFit.cover,
                                        width: 60.w,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      ReusableText(
                                        text: item!.defaultButton == false ? "Custom" : 'Default',
                                        fontSize: 14.sp,
                                        fontFamily: AppFont.poppins,
                                        color: AppColor.pinkText,
                                        fontWeight: FontWeight.w400,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        item!.defaultButton == false
                            ? GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 120.w,
                                  child: Center(
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(6.w),
                                          child: ReusableImage(
                                            height: 48.h,
                                            width: 48.w,
                                            imageUrl: item!.customButton,
                                            reusableImageType: ReusableImageType.Network,
                                            gaplessPlayback: true,
                                            boxFit: BoxFit.fitHeight,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      width: double.maxFinite,
                      alignment: Alignment.topLeft,
                      child: ReusableText(
                        text: "Button Contrast",
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              child: Center(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ReusableSvg(
                                      imageName: SvgImages.checked_radio,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        ReusableImage(
                                          assetsImageName:
                                              item!.defaultButtonContrast == false && item!.allContrast == true
                                                  ? PngImages.all_shirt
                                                  : item!.defaultButtonContrast == false && item!.allContrast == false
                                                      ? PngImages.only_cuffs
                                                      : PngImages.default_contrast,
                                          reusableImageType: ReusableImageType.Assets,
                                          boxFit: BoxFit.cover,
                                          width: 60.w,
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        ReusableText(
                                          text: item!.defaultButtonContrast == false && item!.allContrast == true
                                              ? "All"
                                              : item!.defaultButtonContrast == false && item!.allContrast == false
                                                  ? 'Only Cuffs'
                                                  : 'Default',
                                          fontSize: 12.sp,
                                          fontFamily: AppFont.poppins,
                                          color: AppColor.pinkText,
                                          fontWeight: FontWeight.w400,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 3.w,
                          ),
                          item!.defaultButtonContrast == false
                              ? Expanded(
                                  flex: 1,
                                  child: Container(
                                    child: Center(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                height: 60.w,
                                                width: 80.w,
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    Container(
                                                      height: 48.w,
                                                      width: 80.w,
                                                      alignment: Alignment.center,
                                                      child: Container(
                                                        height: 13.h,
                                                        width: double.maxFinite,
                                                        decoration: BoxDecoration(
                                                            color: Color(int.parse(
                                                                item!.buttonHoles.toString().replaceAll("#", "0xff"))),
                                                            borderRadius: BorderRadius.circular(16.w)),
                                                      ),
                                                    ),
                                                    Container(
                                                      height: 55.w,
                                                      width: 55.w,
                                                      alignment: Alignment.center,
                                                      child: Container(
                                                        width: 46.w,
                                                        height: 46.w,
                                                        alignment: Alignment.center,
                                                        child: _buildButton(
                                                          Colors.black,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              ReusableText(
                                                maxLines: 2,
                                                text: "Button\nHoles",
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                color: Color(0xff606060),
                                                fontWeight: FontWeight.w400,
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : SizedBox.shrink(),
                          item!.defaultButtonContrast == false
                              ? Expanded(
                                  flex: 1,
                                  child: Container(
                                    child: Center(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              _buildButton(
                                                Color(
                                                  int.parse(
                                                      "${item!.buttonThreads.toString().replaceAll("#", "0xff")}"),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              ReusableText(
                                                maxLines: 2,
                                                text: "Button\nThreads",
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                color: Color(0xff606060),
                                                fontWeight: FontWeight.w400,
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : SizedBox.shrink(),
                        ],
                      ),
                    ),
                    item!.embroideryText != null && item!.embroideryText!.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Text",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff000000),
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              ReusableText(
                                text: item!.embroideryText ?? '',
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff000000),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Font",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff000000),
                                ),
                              ),
                              ReusableText(
                                text: 'ABC',
                                fontSize: 42.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: item!.embroideryFonts ?? AppFont.poppins,
                                color: Color(0xff000000),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Thread Color:",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff000000),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10.w),
                                child: Container(
                                  width: 50.w,
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/thread_base.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: ColoredBox(
                                    color: Color(
                                      int.parse("${item!.embroideryThreadColor?.replaceAll("#", "0xff")}"),
                                    ).withValues(alpha: 0.7),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.maxFinite,
                                alignment: Alignment.topLeft,
                                child: ReusableText(
                                  text: "Embroidery Position",
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff000000),
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              ReusableText(
                                text: item!.embroideryThreadPosition,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff000000),
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ],
          )
        : SizedBox.shrink();
  }

  Widget _buildButton(Color colr) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              width: 6.w,
              color: Colors.black,
            ),
            borderRadius: BorderRadius.circular(
              100.w,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 2.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.h,
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                  SizedBox(
                    width: 2.w,
                  ),
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1.w,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(100.w),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 47.w,
          height: 47.h,
          child: Center(
            child: Transform.rotate(
              angle: 2.4,
              child: Container(
                margin: EdgeInsets.only(left: 1.w),
                width: 3.w,
                height: 13.h,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 47.w,
          height: 47.h,
          child: Center(
            child: Transform.rotate(
              angle: 3.9,
              child: Container(
                margin: EdgeInsets.only(bottom: 1.w),
                width: 3.w,
                height: 13.h,
                decoration: BoxDecoration(
                  color: colr,
                  borderRadius: BorderRadius.circular(
                    12.w,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
