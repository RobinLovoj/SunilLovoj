// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/secure_storage/secure_storage.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/home/bloc/home_bloc.dart';
import 'package:lovoj/stylist/mock_data/stylist_question_with_answer.dart';

class StylistQuestionneir extends HookWidget {
  const StylistQuestionneir({super.key});

  @override
  Widget build(BuildContext context) {
    var _isStarted = useState<bool>(false);
    var _currentIndex = useState<int>(0);
    var _expired = useState<bool>(false);
    var _answers = useState<Map<String, int>>({});
    var _isFinished = useState<bool>(false);

    useEffect(() {
      Future.microtask(() {
        for (var i = 0; i < StylistQuestion.list.length; i++) {
          _answers.value["$i"] = -1;
        }
        if (context.read<GlobalDataCubit>().loginModel!.user!.superAdminPermission == false &&
            context.read<GlobalDataCubit>().loginModel!.user!.websitePermission == true) {
          _isFinished.value = true;
          _isStarted.value = true;
          _currentIndex.value = 9;
        }
      });
      return () {};
    }, const []);

    List<String> rules = [
      "You must complete this test in one session - ensure your internet connection is reliable.",
      "Each question awards 1 point for correct answers - there are no penalties for wrong answers.",
      "Ensure your answers are correct, as more correct answers result in a higher selection chances.",
      "If you do not succeed this time, you can try again after 6 months - do not be discouraged."
    ];

    var pointesEarned = useCallback(() {
      int points = 0;
      for (var i = 0; i < StylistQuestion.list.length; i++) {
        if (_answers.value["$i"] == StylistQuestion.list[i].answer) {
          points += 1;
        }
      }
      return points;
    }, []);

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(
          onPress: () async {
            await showExitPopup(context);
          },
        ),
        centerTitle: true,
        title: ReusableText(
          text: !_isStarted.value
              ? "Aptitude Test"
              : (_expired.value || _isFinished.value)
                  ? "Aptitude Test"
                  : "${_currentIndex.value < 9 ? "0" : ""}${_currentIndex.value + 1}/10",
          fontSize: 18.sp,
          fontFamily: AppFont.jost,
        ),
        actions: [
          !_isStarted.value
              ? ShrinkButton(
                  child: Icon(
                    Feather.log_out,
                    color: AppColor.pinkButton,
                  ),
                  onPressed: () {
                    SecureStorage().deleteSecureData(StorageKey.PRODUCT_SETUP_LIST);
                    SecureStorage().deleteSecureData(StorageKey.PROFILE_SKIP);
                    SecureStorage()
                        .deleteSecureData('token')
                        .then((value) => GoRouter.of(context).go(AppRouteName.categorySectionRouteName));
                    context.read<HomeBloc>().stores?.clear();
                    context.read<DrawerCubit>().isHome = true;
                    context.read<DrawerCubit>().currentIndex = 0;
                  },
                )
              : !_isFinished.value
                  ? SizedBox(
                      width: 80.w,
                      child: Center(
                        child: _expired.value
                            ? InkWell(
                                child: ReusableText(
                                  text: "Time End",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            : Row(
                                children: [
                                  ReusableImage(
                                    assetsImageName: 'assets/images/alarm_img.png',
                                    width: 24.w,
                                    height: 24.h,
                                    boxFit: BoxFit.contain,
                                    reusableImageType: ReusableImageType.Assets,
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  ReusableTimerWidget(
                                    showMilliseconds: false,
                                    countDown: true,
                                    countDownStartAt: Duration(minutes: 10),
                                    showHour: false,
                                    showDay: false,
                                    enableAlert: true,
                                    seperator: ReusableText(
                                      text: ":",
                                      fontSize: 16.sp,
                                      fontFamily: AppFont.jost,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    child: (context, time, title) {
                                      return ReusableText(
                                        text: "${int.parse(time) < 10 ? "0" : ""}$time",
                                        fontSize: 16.sp,
                                        fontFamily: AppFont.jost,
                                        fontWeight: FontWeight.w600,
                                      );
                                    },
                                    onAlert: (timer) {
                                      String time = "${timer.minutes}:${timer.seconds}";
                                      if (time == "0:0") {
                                        _expired.value = true;
                                      }
                                    },
                                  ),
                                ],
                              ),
                      ),
                    )
                  : SizedBox.shrink(),
          SizedBox(
            width: 15.w,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 24.w,
            right: 24.w,
            top: 20.h,
          ),
          child: !_expired.value
              ? !_isStarted.value
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Quickly gauge your Styling skills.",
                                maxLines: 4,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              ReusableText(
                                text: "10 Quick Aptitude Questions",
                                maxLines: 4,
                                fontSize: 14.sp,
                                color: AppColor.greyText.withAlpha(96),
                                fontWeight: FontWeight.w400,
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(10.w),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        width: 1.w,
                                        color: AppColor.greyText.withAlpha(76),
                                      ),
                                    ),
                                    child: Icon(
                                      Feather.list,
                                      color: AppColor.pinkButton,
                                      size: 24.sp,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "10",
                                        fontSize: 16.sp,
                                        color: AppColor.pinkButton,
                                      ),
                                      ReusableText(
                                        text: "Multiple Choice Questions",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.greyText,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(10.w),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        width: 1.w,
                                        color: AppColor.greyText.withAlpha(76),
                                      ),
                                    ),
                                    child: Icon(
                                      Ionicons.timer_outline,
                                      color: AppColor.pinkButton,
                                      size: 24.sp,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "1 mins",
                                        fontSize: 16.sp,
                                        color: AppColor.pinkButton,
                                      ),
                                      ReusableText(
                                        text: "Per Questions",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.greyText,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 25.h,
                              ),
                              Divider(
                                thickness: 1.h,
                                height: 1.h,
                              ),
                              SizedBox(
                                height: 25.h,
                              ),
                              ReusableText(
                                text: "Before you start",
                                fontSize: 18.sp,
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                addRepaintBoundaries: true,
                                addAutomaticKeepAlives: true,
                                itemBuilder: (context, index) {
                                  return Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: "•",
                                        fontSize: 16.sp,
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      SizedBox(
                                        width: 320.w,
                                        child: ReusableText(
                                          text: "${rules[index]}",
                                          maxLines: 10,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                                separatorBuilder: (context, index) => SizedBox(
                                  height: 10.h,
                                ),
                                itemCount: rules.length,
                              )
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: ReusableButton(
                            width: double.maxFinite,
                            hight: 40.h,
                            onPressed: () {
                              _isStarted.value = true;
                            },
                            text: "Start Test",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    )
                  : !_isFinished.value
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 340.w,
                                    height: 16.h,
                                    child: Stack(
                                      alignment: Alignment.centerLeft,
                                      children: [
                                        Container(
                                          height: 16.h,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(120.r),
                                            color: AppColor.greyText.withAlpha(26),
                                            border: Border.all(
                                              width: 1.w,
                                              color: AppColor.greyText.withAlpha(26),
                                            ),
                                          ),
                                          width: 340.w,
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Color(0xff3bb674),
                                            borderRadius: BorderRadius.circular(120.r),
                                          ),
                                          height: 15.h,
                                          width: ((340.w / 10) * (_currentIndex.value + 1)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 50.h,
                                  ),
                                  Container(
                                    width: double.maxFinite,
                                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20.r),
                                      color: AppColor.white,
                                      border: Border.all(
                                        width: 1.w,
                                        color: AppColor.greyText.withAlpha(46),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColor.blackGrey.withValues(alpha: 0.21),
                                          spreadRadius: 0,
                                          blurRadius: 40.r,
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: "General Knowledge",
                                          fontSize: 14.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.greyText.withAlpha(80),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        SizedBox(
                                          width: double.maxFinite,
                                          child: ReusableText(
                                            text: StylistQuestion.list[_currentIndex.value].question,
                                            maxLines: 10,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                        ListView.separated(
                                          shrinkWrap: true,
                                          addRepaintBoundaries: true,
                                          addAutomaticKeepAlives: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            String item = StylistQuestion.list[_currentIndex.value].options![index];
                                            return InkWell(
                                              onTap: () {
                                                _answers.value["${_currentIndex.value}"] = index;
                                                _answers.notifyListeners();
                                              },
                                              child: Container(
                                                width: double.maxFinite,
                                                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                                                alignment: Alignment.centerLeft,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(14.r),
                                                  color: _answers.value["${_currentIndex.value}"] == index
                                                      ? Colors.greenAccent
                                                      : AppColor.white,
                                                  border: Border.all(
                                                    width: 1.w,
                                                    color: AppColor.greyText.withAlpha(46),
                                                  ),
                                                ),
                                                child: ReusableText(
                                                  text: item,
                                                  maxLines: 4,
                                                  fontSize: 14.sp,
                                                  fontFamily: AppFont.poppins,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            );
                                          },
                                          separatorBuilder: (context, index) => SizedBox(
                                            height: 15.h,
                                          ),
                                          itemCount: StylistQuestion.list[_currentIndex.value].options?.length ?? 0,
                                        ),
                                        SizedBox(
                                          height: 20.h,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ReusableButton(
                                    width: 160.w,
                                    hight: 45.h,
                                    buttonBackgroundColor: AppColor.white,
                                    onPressed: () {
                                      if (_currentIndex.value > 0) {
                                        _currentIndex.value -= 1;
                                        _currentIndex.notifyListeners();
                                      }
                                    },
                                    text: "Previous",
                                    borderSideColor: AppColor.greyText.withAlpha(99),
                                    fontSize: 14.sp,
                                    textColor: AppColor.greyText.withAlpha(99),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  ReusableButton(
                                    width: 160.w,
                                    hight: 45.h,
                                    onPressed: () {
                                      if (_currentIndex.value < 9) {
                                        _currentIndex.value += 1;
                                        _currentIndex.notifyListeners();
                                      } else {
                                        debugPrint("Earned Points: ${pointesEarned()}");
                                        _isFinished.value = true;
                                        _isFinished.notifyListeners();
                                      }
                                    },
                                    text: _currentIndex.value < 9 ? "Save & Next" : 'Finish',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            )
                          ],
                        )
                      : Center(
                          child: Container(
                            width: double.maxFinite,
                            height: 250.h,
                            padding: EdgeInsets.all(12.w),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                width: 1.w,
                                color: AppColor.greyText.withAlpha(76),
                              ),
                            ),
                            child: pointesEarned() < 4
                                ? ReusableText(
                                    text:
                                        "You have successfully cleared the Aptitude test and qualified for the next round.",
                                    textAlign: TextAlign.center,
                                    maxLines: 6,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w500,
                                  )
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      ReusableText(
                                        text:
                                            "You have successfully cleared the Aptitude test and qualified for the next round.",
                                        textAlign: TextAlign.center,
                                        maxLines: 6,
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      ReusableButton(
                                        onPressed: () async {
                                          if (context.read<GlobalDataCubit>().loginModel!.user!.websitePermission ==
                                              false) {
                                            // BlocProvider.of<StylistBloc>(context).add(StylistTogglePermissionEvent(
                                            //     id: context.read<GlobalDataCubit>().loginModel!.user!.id ?? ''));
                                          } else {
                                            ReusableSnackbar(message: 'Your Profile is Under Review Please wait..')
                                                .showSnackMessage();
                                          }
                                        },
                                        text: 'Proceed',
                                        fontSize: 16.sp,
                                        width: 231.w,
                                        hight: 37.h,
                                      )
                                    ],
                                  ),
                          ),
                        )
              : Center(
                  child: Container(
                    width: double.maxFinite,
                    height: 250.h,
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        width: 1.w,
                        color: AppColor.greyText.withAlpha(76),
                      ),
                    ),
                    child: pointesEarned() < 4
                        ? ReusableText(
                            text:
                                "Thank you for your interest. Unfortunately we can't proceed with your test. please apply after 6 months.",
                            textAlign: TextAlign.center,
                            maxLines: 6,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              ReusableText(
                                text:
                                    "You have successfully cleared the Aptitude test and qualified for the next round.",
                                textAlign: TextAlign.center,
                                maxLines: 6,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              ReusableButton(
                                onPressed: () {},
                                text: 'Proceed',
                                fontSize: 16.sp,
                                width: 231.w,
                                hight: 47.h,
                              )
                            ],
                          ),
                  ),
                ),
        ),
      ),
    );
  }
}
