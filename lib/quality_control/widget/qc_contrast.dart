import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';

class QCContrastPage extends HookWidget {
  const QCContrastPage({
    required this.item,
    required this.model,
  });
  final ContrastsData item;
  final ValueNotifier<QcPassFailModel> model;

  @override
  Widget build(BuildContext context) {
    var _isButton = useState<bool>(false);

    var _statusButtons = useState<String>('');
    var _statusBC = useState<String>('');
    var _statusET = useState<String>('');
    var _statusEF = useState<String>('');
    var _statusETC = useState<String>('');
    var _statusEP = useState<String>('');
    final animationButtonController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);

    void tooglePassFail(bool isPass, String styleName) {
      if (model.value.qcLog != null) {
        if (model.value.qcLog!.contrastStyles!.isEmpty) {
          model.value.qcLog!.contrastStyles!.add(QCStyle().copyWith(
            qcCheck: isPass,
            styleName: styleName,
          ));
        } else {
          model.value.qcLog!.contrastStyles = [
            ...(model.value.qcLog!.contrastStyles ?? []),
            QCStyle().copyWith(
              qcCheck: isPass,
              styleName: styleName,
            )
          ];
        }
      } else {
        model.value.qcLog = QcLog().copyWith(
          contrastStyles: [
            QCStyle().copyWith(
              qcCheck: isPass,
              styleName: styleName,
            )
          ],
        );
      }
      model.notifyListeners();
    }

    return Column(
      children: [
        item.categories != null && item.categories!.isNotEmpty
            ? ListView.separated(
                shrinkWrap: true,
                separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
                itemCount: item.categories?.length ?? 0,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return item.categories![index].styles != null &&
                          item.categories![index].styles!.isNotEmpty &&
                          item.categories![index].styles![0].styleFabricImage != "No"
                      ? HookBuilder(builder: (context) {
                          var _status = useState<String>('');
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 10.h,
                            ),
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.w),
                              border: Border.all(
                                width: 1.w,
                                color: Color(0xffe8e6ea),
                              ),
                              color: Color(0xffF6F6F9),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Container(
                                          height: 70.h,
                                          child: Wrap(
                                            crossAxisAlignment: WrapCrossAlignment.start,
                                            alignment: WrapAlignment.start,
                                            direction: Axis.vertical,
                                            children: [
                                              ReusableText(
                                                textAlign: TextAlign.left,
                                                text: item.categories![index].name,
                                                fontSize: 14.sp,
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              SizedBox(
                                                height: 3.h,
                                              ),
                                              SizedBox(
                                                width: 98.w,
                                                child: ReusableText(
                                                  text: '"${item.categories![index].styles![0].styleName}"',
                                                  fontSize: 14.sp,
                                                  color: AppColor.pinkButton,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w400,
                                                  maxLines: 2,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 3.h,
                                              ),
                                              SizedBox(
                                                width: 98.w,
                                                child: ReusableText(
                                                  text: '"${item.categories![index].styles![0].stylePosition}"',
                                                  fontSize: 12.sp,
                                                  color: AppColor.black,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w400,
                                                  maxLines: 2,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        flex: 2,
                                        child: GestureDetector(
                                          onTap: () {
                                            displayLargeImage(
                                              context,
                                              path: item.categories![index].styles![0].styleImage!,
                                              imageType: ReusableImageType.Network,
                                            );
                                          },
                                          child: Container(
                                            height: 70.h,
                                            width: 40.w,
                                            child: Center(
                                              child: ReusableImage(
                                                imageUrl: item.categories![index].styles![0].styleImage,
                                                reusableImageType: ReusableImageType.Network,
                                                width: 70.w,
                                                height: 34.h,
                                                boxFit: BoxFit.fitHeight,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        flex: 2,
                                        child: GestureDetector(
                                          onTap: () {
                                            displayLargeImage(
                                              context,
                                              path: item.categories![index].styles![0].styleFabricImage!,
                                              imageType: ReusableImageType.Network,
                                            );
                                          },
                                          child: Container(
                                            height: 70.h,
                                            child: Center(
                                              child: Container(
                                                child: ReusableImage(
                                                  imageUrl: item.categories![index].styles![0].styleFabricImage,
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
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    if (_status.value != 'Fail')
                                      Expanded(
                                        flex: 1,
                                        child: ReusableButton(
                                          hight: 42.h,
                                          onPressed: () {
                                            tooglePassFail(true, item.categories![index].styles![0].styleName ?? '');
                                            _status.value = 'Pass';
                                          },
                                          text: 'Pass',
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          textColor: AppColor.pinkText,
                                          borderSideColor: AppColor.pinkButtonShadowColor,
                                          fontFamily: AppFont.poppins,
                                          buttonBackgroundColor: AppColor.white,
                                        ),
                                      ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    if (_status.value != 'Pass')
                                      Expanded(
                                        flex: 1,
                                        child: ReusableButton(
                                          isBoxDecoration: true,
                                          hight: 42.h,
                                          onPressed: () {
                                            tooglePassFail(false, item.categories![index].styles![0].styleName ?? '');
                                            _status.value = 'Fail';
                                          },
                                          text: 'Fail',
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          textColor: AppColor.whiteText,
                                          borderSideColor: AppColor.pinkButtonShadowColor,
                                          fontFamily: AppFont.poppins,
                                        ),
                                      ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                              ],
                            ),
                          );
                        })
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
            // childrenPadding: EdgeInsets.symmetric(horizontal: 10.w),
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
                  Container(
                    width: 70.w,
                    child: Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 20.h,
                          ),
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
                            text: item.defaultButton == false ? "Custom" : 'Default',
                            fontSize: 14.sp,
                            fontFamily: AppFont.poppins,
                            color: AppColor.pinkText,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  item.defaultButton == false
                      ? Container(
                          width: 70.w,
                          child: Center(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    displayLargeImage(
                                      context,
                                      path: item.customButton!,
                                      imageType: ReusableImageType.Network,
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(6.w),
                                    child: ReusableImage(
                                      height: 48.h,
                                      width: 48.w,
                                      imageUrl: item.customButton,
                                      reusableImageType: ReusableImageType.Network,
                                      gaplessPlayback: true,
                                      boxFit: BoxFit.fitHeight,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    width: 10.w,
                  ),
                  Container(
                    width: 104.w,
                    child: Center(
                      child: Column(
                        children: [
                          if (_statusButtons.value != 'Fail')
                            ReusableButton(
                              width: 119.w,
                              hight: 42.h,
                              onPressed: () {
                                tooglePassFail(true, item.defaultButton == false ? 'CustomButton' : 'DefaultButton');
                                _statusButtons.value = 'Pass';
                              },
                              text: 'Pass',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              textColor: AppColor.pinkText,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              fontFamily: AppFont.poppins,
                              buttonBackgroundColor: AppColor.white,
                            ),
                          SizedBox(
                            height: 10.w,
                          ),
                          if (_statusButtons.value != 'Pass')
                            ReusableButton(
                              isBoxDecoration: true,
                              width: 119.w,
                              hight: 42.h,
                              onPressed: () {
                                tooglePassFail(false, item.defaultButton == false ? 'CustomButton' : 'DefaultButton');
                                _statusButtons.value = 'Fail';
                              },
                              text: 'Fail',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              textColor: AppColor.whiteText,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              fontFamily: AppFont.poppins,
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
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
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 95.w,
                          child: Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    displayLargeImage(
                                      context,
                                      path: item.customButton!,
                                      imageType: ReusableImageType.Network,
                                    );
                                  },
                                  child: ReusableImage(
                                    assetsImageName: item.defaultButtonContrast == false && item.allContrast == true
                                        ? PngImages.all_shirt
                                        : item.defaultButtonContrast == false && item.allContrast == false
                                            ? PngImages.only_cuffs
                                            : PngImages.default_contrast,
                                    reusableImageType: ReusableImageType.Assets,
                                    boxFit: BoxFit.cover,
                                    width: 75.w,
                                  ),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                ReusableText(
                                  text: item.defaultButtonContrast == false && item.allContrast == true
                                      ? "All"
                                      : item.defaultButtonContrast == false && item.allContrast == false
                                          ? 'Only Cuffs'
                                          : 'Default',
                                  fontSize: 12.sp,
                                  fontFamily: AppFont.poppins,
                                  color: AppColor.pinkText,
                                  fontWeight: FontWeight.w400,
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        item.defaultButtonContrast == false
                            ? Expanded(
                                flex: 1,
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
                                                            item.buttonHoles.toString().replaceAll("#", "0xff"))),
                                                        borderRadius: BorderRadius.circular(16.w)),
                                                  ),
                                                ),
                                                Container(
                                                  height: 55.w,
                                                  width: 55.w,
                                                  alignment: Alignment.center,
                                                  child: _buildButton(
                                                    Colors.black,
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
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          width: 10.w,
                        ),
                        item.defaultButtonContrast == false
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
                                            Container(
                                              height: 55.w,
                                              width: 80.w,
                                              alignment: Alignment.center,
                                              child: _buildButton(
                                                Color(
                                                  int.parse("${item.buttonThreads.toString().replaceAll("#", "0xff")}"),
                                                ),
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
                    SizedBox(
                      height: 10.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          if (_statusBC.value != 'Fail')
                            Expanded(
                              flex: 1,
                              child: ReusableButton(
                                // width: 119.w,
                                hight: 42.h,
                                onPressed: () {
                                  tooglePassFail(
                                      true,
                                      item.defaultButtonContrast == false && item.allContrast == true
                                          ? "AllButtonsContrast"
                                          : item.defaultButtonContrast == false && item.allContrast == false
                                              ? 'OnlyCuffsButtonContrast'
                                              : 'DefaultButtonsContrast');
                                  _statusBC.value = 'Pass';
                                },
                                text: 'Pass',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                textColor: AppColor.pinkText,
                                borderSideColor: AppColor.pinkButtonShadowColor,
                                fontFamily: AppFont.poppins,
                                buttonBackgroundColor: AppColor.white,
                              ),
                            ),
                          SizedBox(
                            width: 10.w,
                          ),
                          if (_statusBC.value != 'Pass')
                            Expanded(
                              flex: 1,
                              child: ReusableButton(
                                isBoxDecoration: true,
                                // width: 119.w,
                                hight: 42.h,
                                onPressed: () {
                                  tooglePassFail(
                                      false,
                                      item.defaultButtonContrast == false && item.allContrast == true
                                          ? "AllButtonsContrast"
                                          : item.defaultButtonContrast == false && item.allContrast == false
                                              ? 'OnlyCuffsButtonContrast'
                                              : 'DefaultButtonsContrast');
                                  _statusBC.value = 'Fail';
                                },
                                text: 'Fail',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                textColor: AppColor.whiteText,
                                borderSideColor: AppColor.pinkButtonShadowColor,
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),
              item.embroideryText != null && item.embroideryText!.isNotEmpty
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: item.embroideryText ?? '',
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                              color: Color(0xff000000),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  if (_statusET.value != 'Fail')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          tooglePassFail(true, 'embroidery');
                                          _statusET.value = 'Pass';
                                        },
                                        text: 'Pass',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.pinkText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                        buttonBackgroundColor: AppColor.white,
                                      ),
                                    ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  if (_statusET.value != 'Pass')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        isBoxDecoration: true,
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          tooglePassFail(false, 'embroidery');
                                          _statusET.value = 'Fail';
                                        },
                                        text: 'Fail',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.whiteText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                          ],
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: "ABC",
                              fontSize: 42.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: item.embroideryFonts ?? AppFont.poppins,
                              color: Color(0xff000000),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  if (_statusEF.value != 'Fail')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          tooglePassFail(true, 'embroideryFont');
                                          _statusEF.value = 'Pass';
                                        },
                                        text: 'Pass',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.pinkText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                        buttonBackgroundColor: AppColor.white,
                                      ),
                                    ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  if (_statusEF.value != 'Pass')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        isBoxDecoration: true,
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          tooglePassFail(false, 'embroideryFont');
                                          _statusEF.value = 'Fail';
                                        },
                                        text: 'Fail',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.whiteText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                          ],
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                                    int.parse("${item.embroideryThreadColor?.replaceAll("#", "0xff")}"),
                                  ).withValues(alpha: 0.7),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  if (_statusETC.value != 'Fail')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          tooglePassFail(true, 'embroideryThread');
                                          _statusETC.value = 'Pass';
                                        },
                                        text: 'Pass',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.pinkText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                        buttonBackgroundColor: AppColor.white,
                                      ),
                                    ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  if (_statusETC.value != 'Pass')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        isBoxDecoration: true,
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          tooglePassFail(false, 'embroideryThread');
                                          _statusETC.value = 'Fail';
                                        },
                                        text: 'Fail',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.whiteText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                          ],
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: item.embroideryThreadPosition,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                              color: Color(0xff000000),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  if (_statusEP.value != 'Fail')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          _statusEP.value = 'Pass';
                                        },
                                        text: 'Pass',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.pinkText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                        buttonBackgroundColor: AppColor.white,
                                      ),
                                    ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  if (_statusEP.value != 'Pass')
                                    Expanded(
                                      flex: 1,
                                      child: ReusableButton(
                                        isBoxDecoration: true,
                                        // width: 119.w,
                                        hight: 42.h,
                                        onPressed: () {
                                          _statusEP.value = 'Fail';
                                        },
                                        text: 'Fail',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        textColor: AppColor.whiteText,
                                        borderSideColor: AppColor.pinkButtonShadowColor,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                          ],
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      ],
    );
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
