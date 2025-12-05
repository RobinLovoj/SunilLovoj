import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';

class CutterTimerUiWidget extends HookWidget {
  // Allow passing a persisted start time so timer resumes instead of resets
  final DateTime? startedAtUtc;
  const CutterTimerUiWidget({super.key, this.startedAtUtc});

  @override
  Widget build(BuildContext context) {
    final _fabricController = useTextEditingController();
    var _isFinish = useState<bool>(false);

    var _isButtons = useState<bool>(false);
    final _timeSave = useState<String>('');
    var _isProblem = useState<bool>(false);
    var _isProblemString = useState<String>('');
    return Builder(builder: (context) {
      return _isProblem.value
          ? ReusableText(
              textAlign: TextAlign.center,
              maxLines: 2,
              text: _isProblemString.value,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: AppFont.poppins,
              color: AppColor.pinkText,
            )
          : Column(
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
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Container(
                  padding: EdgeInsets.only(left: 20.w),
                  width: 150.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ReusableTimerWidget(
                        enableAlert: true,
                        // If we have a persisted start time, run countdown from remaining time
                        countDownStartAt: () {
                          const total = Duration(minutes: 30);
                          if (startedAtUtc == null) return total;
                          final elapsed = DateTime.now().toUtc().difference(startedAtUtc!);
                          final remain = total - elapsed;
                          return remain.isNegative ? Duration.zero : remain;
                        }(),
                        onAlert: (time) async {
                          _timeSave.value = "${time.minutes} minutes ${time.seconds} seconds";

                          if (time.minutes == 20 && time.seconds == 0) {
                            AudioPlayer player = AudioPlayer();
                            await player.setAsset('sounds/alert_beep.mp3');

                            player.play();
                          } else if (time.minutes == 10 && time.seconds == 0) {
                            AudioPlayer player = AudioPlayer();
                            await player.setAsset('sounds/alert_beep.mp3');

                            player.play();
                          } else if (time.minutes == 5 && time.seconds == 0) {
                            AudioPlayer player = AudioPlayer();
                            await player.setAsset('sounds/alert_beep.mp3');

                            player.play();
                          }
                        },
                        onChange: (timer) {},
                        countDown: true,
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
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 25.h,
                ),
                _isButtons.value
                    ? SizedBox.shrink()
                    : Column(
                        children: [
                          Container(
                            width: 243,
                            child: ReusableTextField(
                              contentPadding: EdgeInsets.only(left: 12.w),
                              controller: _fabricController,
                              boderRadius: 15.w,
                              hintText: 'Fabric Dash Number',
                              onChanged: (value) {},
                              onFieldSubmitted: (value) {
                                if (value.isNotEmpty) {}
                              },
                              focusedBorderColor: AppColor.pinkButton,
                              color: Color(0xffe8e6ea),
                              enableBorderColor: Color(0xffe8e6ea),
                              hintColor: Color(0xff8C8C8C),
                              borderWidth: 1.w,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.w),
                                borderSide: BorderSide(
                                  width: 1.w,
                                  color: Color(0xffe8e6ea),
                                ),
                              ),
                              suffixIcon: ReusableButton(
                                isBoxDecoration: true,
                                width: 50.w,
                                hight: 50.h,
                                onPressed: () {
                                  if (_fabricController.text.isNotEmpty) {
                                    _isButtons.value = true;
                                  }
                                },
                                text: 'Ok',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                textColor: AppColor.whiteText,
                                borderSideColor: AppColor.pinkButtonShadowColor,
                                fontFamily: AppFont.poppins,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableText(
                            text: 'OR',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                            color: Color(0xff000000),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 84.h,
                                width: 84.w,
                                child: IconButton(
                                  onPressed: () async {
                                    var scanedData = await GoRouter.maybeOf(context)?.push(AppRouteName.qRCodePage);
                                    if (scanedData != null) {}
                                  },
                                  icon: Icon(
                                    Icons.qr_code,
                                    size: 84.sp,
                                  ),
                                  color: AppColor.pinkText,
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              ReusableText(
                                text: 'Scan QR Code',
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                                color: AppColor.pinkText,
                              ),
                            ],
                          ),
                        ],
                      ),
                SizedBox(
                  height: 10.h,
                ),
                !_isButtons.value
                    ? SizedBox.shrink()
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 5,
                            child: ReusableButton(
                              isBoxDecoration: false,
                              hight: 52.h,
                              onPressed: () {
                                // if (onFinish != null) {
                                //   onFinish!();
                                // }
                                _isFinish.value = true;
                              },
                              text: 'Finish',
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.whiteText,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Expanded(
                            flex: 5,
                            child: ReusableButton(
                              isBoxDecoration: false,
                              hight: 52.h,
                              onPressed: () {
                                // ProblemDialog();
                              },
                              prefixIcon: Icon(
                                Entypo.cross,
                                color: AppColor.pinkButton,
                                size: 24.sp,
                              ),
                              text: 'Problem',
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w600,
                              textColor: AppColor.pinkText,
                              borderSideColor: AppColor.pinkButtonShadowColor,
                              buttonBackgroundColor: AppColor.white,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                        ],
                      ),
              ],
            );
    });
  }
}
