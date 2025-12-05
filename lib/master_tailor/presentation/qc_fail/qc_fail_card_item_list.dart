// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/quality_control/mock_data/quality_control_mock_data.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';

class QualityControlFailCard extends HookWidget {
  const QualityControlFailCard({
    required this.item,
    required this.index,
  });
  final QualityControlProductItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final _timeSave = useState<String>('');
    var _isFinish = useState<bool>(false);
    var _isAccept = useState<bool>(false);

    Widget buildFinishUI() {
      return Visibility(
        visible: _isFinish.value,
        child: Center(
          child: Column(
            children: [
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 50.w),
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.center,
                  direction: Axis.horizontal,
                  children: [
                    ReusableText(
                      text: 'The task is completed in',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                    ReusableText(
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      text: _timeSave.value,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.pinkText,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 11.h),
                decoration: BoxDecoration(
                    color: Color(0xffF7F7F7),
                    borderRadius: BorderRadius.circular(
                      10.sp,
                    ),
                    border: Border.all(color: Color.fromARGB(20, 0, 0, 0))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ReusableText(
                      text: '10 ',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xffF603D0),
                      fontFamily: AppFont.poppins,
                    ),
                    ReusableText(
                      text: 'Quality Checks Failed',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff000000),
                      fontFamily: AppFont.poppins,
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
      );
    }

    Widget buildTimerUI() {
      return Builder(builder: (context) {
        return Column(
          children: [
            ReusableText(
              text: 'Timer',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: AppFont.poppins,
            ),
            SizedBox(
              height: 14.h,
            ),
            GestureDetector(
              onTap: () {
                print("Tapped on the icon");

                // _isRunning.value ? _pauseTimer() : _startTimer();
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  borderRadius: BorderRadiusDirectional.circular(100.w),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      spreadRadius: 0,
                      offset: Offset(0, 1),
                      color: Color.fromARGB(0, 0, 0, 10),
                    ),
                  ],
                ),
                // child: ClipRRect(
                //   child: Icon(
                //     _isRunning.value && !_isPaused.value ? Icons.pause : Icons.play_arrow,
                //     color: AppColor.pinkButton,
                //   ),
                // ),
              ),
            ),
            !_isFinish.value
                ? Container(
                    width: 200.w,
                    child: ReusableTimerWidget(
                      startTime: DateTime.now(),
                      showDay: false,
                      showSeonds: true,
                      // onChange: (timer) {
                      //   _timeSave.value =
                      //       "${timer.hours} hours ${timer.minutes} minutes ${timer.seconds} seconds";
                      // },
                      seperator: ReusableText(
                        text: ":",
                        fontSize: 36.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.poppins,
                        color: Color(0xff252836),
                      ),
                      child: (context, time, title) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 5.w,
                            ),
                            ReusableText(
                              textAlign: TextAlign.center,
                              text: time.padLeft(2, '0'),
                              fontSize: 36.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.poppins,
                              color: Color(0xff252836),
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                          ],
                        );
                      },
                    ),
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 20.h,
            ),
            ListView.separated(
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) => SizedBox(
                height: 0.h,
              ),
              itemCount: qualityContolExpandedList.length,
              itemBuilder: (context, index) {
                return HookBuilder(
                  builder: (context) {
                    final _animationController =
                        useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
                    var _isStyleCustomerDetails = useState<bool>(false);

                    return Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          childrenPadding: EdgeInsets.zero,
                          onExpansionChanged: (value) {
                            _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
                            if (_isStyleCustomerDetails.value) {
                              _animationController.forward();
                            } else {
                              _animationController.reverse();
                            }
                          },
                          title: ReusableText(
                            text: qualityContolExpandedList[index].title,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff0E0E0E),
                            fontFamily: AppFont.poppins,
                          ),
                          trailing: AnimatedBuilder(
                            animation: _animationController,
                            builder: (context, child) => Transform.rotate(
                              angle: _animationController.value * 1.6,
                              child: Icon(
                                Icons.keyboard_arrow_right_outlined,
                                color: AppColor.pinkText,
                              ),
                            ),
                          ),
                          expandedCrossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            qualityContolExpandedList[index]
                                .child([], ValueNotifier<QcPassFailModel>(QcPassFailModel()))
                          ],
                        ));
                  },
                );
              },
            ),
            SizedBox(
              height: 30.h,
            ),
          ],
        );
      });
    }

    Widget buildButtonRow() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ReusableButton(
            isBoxDecoration: false,
            hight: 52.h,
            onPressed: () {
              _isAccept.value = true;
              _isAccept.notifyListeners();
            },
            text: 'Accept',
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            textColor: AppColor.pinkText,
            fontFamily: AppFont.poppins,
            borderSideColor: AppColor.pinkButtonShadowColor,
            buttonBackgroundColor: AppColor.whiteText,
          ),
        ],
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 10.h),
      decoration: BoxDecoration(
          color: AppColor.white,
          border: Border.all(
              color: item.status == 'Not Deliver' ? Color(0xffE93232) : Color(0xff000000).withValues(alpha: 0.20),
              width: item.status == 'Not Deliver' ? 3.w : 1.w),
          borderRadius: BorderRadius.circular(15.w),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 30,
              spreadRadius: 0,
              color: Color.fromARGB(40, 233, 50, 0),
            ),
          ]),
      width: double.maxFinite,
      child: Column(
        children: [
          Container(
            width: double.maxFinite,
            child: Stack(
              alignment: AlignmentDirectional.topEnd,
              children: [
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (index == 0)
                        ReusableTimerWidget(
                          timeHeight: 22.h,
                          startTime: DateTime(2024, 01, 14, 5, 30),
                          showSeonds: false,
                          seperator: ReusableText(
                            text: ":",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                            color: Color(0xff252836),
                          ),
                          child: (context, time, title) {
                            return Row(
                              children: [
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text: time,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff252836),
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text: title.toUpperCase(),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff252836),
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                              ],
                            );
                          },
                        )
                      else if (index == 1)
                        ReusableTimerWidget(
                          timeHeight: 22.h,
                          startTime: DateTime(2024, 01, 13, 8, 15),
                          showSeonds: false,
                          seperator: ReusableText(
                            text: ":",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: AppFont.poppins,
                            color: Color(0xff252836),
                          ),
                          child: (context, time, title) {
                            return Row(
                              children: [
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text: time,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff252836),
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                ReusableText(
                                  text: title.toUpperCase(),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff252836),
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                              ],
                            );
                          },
                        )
                    ],
                  ),
                ),
                item.status == 'Not Deliver'
                    ? Positioned(
                        right: 0,
                        top: 0,
                        child: ReusableSvg(
                          imageName: SvgImages.qcFailIcon,
                          fit: BoxFit.none,
                        ),
                      )
                    : SizedBox.shrink(),
              ],
            ),
          ),
          SizedBox(
            height: 13.h,
          ),
          Column(
            children: [
              SizedBox(
                height: 10.h,
              ),
              Container(
                width: double.maxFinite,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                        flex: 2,
                        child: Container(
                          height: 109.h,
                          width: 120.w,
                          alignment: Alignment.topRight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.w),
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image:
                                    NetworkImage('https://lovoj.s3.amazonaws.com/uploads/fabImage/1700753335254.png')),
                          ),
                        )),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 92.w,
                            decoration:
                                BoxDecoration(color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                            child: ReusableText(
                              textAlign: TextAlign.center,
                              text: qualityControlProductList[index].productName,
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableRichText(
                            richData: [
                              RichTextModel(
                                  text: 'P ID: ',
                                  textColor: AppColor.black,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1),
                              RichTextModel(
                                text: '${qualityControlProductList[index].pId ?? 'NA'}',
                                textColor: AppColor.black,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 1,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          ReusableText(
                            text: 'Fabric Name',
                            // ${qualityControlProductList[index].fabricName ?? 'NA'}
                            fontSize: 14.sp,
                            maxLines: 2,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          ReusableText(
                            text: 'Fabric Material',
                            fontSize: 14.sp,
                            maxLines: 2,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Fabric Quantity:",
                                maxLines: 1,
                                fontSize: 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              ReusableText(
                                text: " ${qualityControlProductList[index].fabricQuantity}/Mtr",
                                maxLines: 1,
                                fontSize: 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: AppColor.pinkText,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          ReusableText(
                            text: 'Delivery Date: ${qualityControlProductList[index].deliveryDate ?? 'NA'}',
                            fontSize: 14.sp,
                            maxLines: 2,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          ReusableText(
                            text: 'Order Id: ${qualityControlProductList[index].orderId ?? 'NA'}',
                            fontSize: 14.sp,
                            maxLines: 2,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.h,
          ),
          !_isAccept.value
              ? buildButtonRow()
              // : !_isRunning.value && !_isPaused.value
              //     ? buildScannerUi()
              : !_isFinish.value
                  ? buildTimerUI()
                  : buildFinishUI(),
          SizedBox(
            height: 20.h,
          ),
          _isAccept.value
              ? ReusableButton(
                  isBoxDecoration: false,
                  width: 161.w,
                  hight: 52.h,
                  onPressed: () {
                    _isFinish.value = true;
                  },
                  text: 'Finish',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  textColor: AppColor.whiteText,
                  borderSideColor: AppColor.pinkButtonShadowColor,
                  fontFamily: AppFont.poppins,
                )
              : SizedBox.shrink(),
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    );
  }
}
