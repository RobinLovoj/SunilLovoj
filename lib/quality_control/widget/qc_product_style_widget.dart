import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';

class QCProductStyleWidget extends HookWidget {
  const QCProductStyleWidget({
    required this.onToggle,
    required this.title,
    required this.type,
    required this.image,
    this.status,
    this.hideClose = false,
  });
  final Function(bool isPass) onToggle;
  final String title;
  final String type;
  final String image;
  final String? status;
  final bool hideClose;

  @override
  Widget build(BuildContext context) {
    var _status = useState<String>(status ?? '');

    useEffect(() {
      _status.value = status ?? _status.value;
      return null;
    }, [status]);

    Future<bool> showpop() async {
      bool? result;
      result = await showDialog(
        barrierDismissible: true,
        context: context,
        builder: (_) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
            child: AnimatedContainer(
              duration: Duration.zero,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 1),
                borderRadius: BorderRadius.circular(32.w),
              ),
              height: 200.h,
              width: 300.w,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: "Style Fail",
                        fontFamily: AppFont.poppins,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff242424),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      ReusableCloseIcon(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        size: 18.h,
                        iconColor: AppColor.pinkButton,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  ReusableText(
                    textAlign: TextAlign.center,
                    text: "Are you sure to fail style?",
                    fontFamily: AppFont.poppins,
                    fontSize: 16.sp,
                    maxLines: 4,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff8c8c8c),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: ReusableButton(
                          buttonBackgroundColor: Colors.white,
                          borderRadius: 15.w,
                          hight: 42.h,
                          width: double.maxFinite,
                          isBoxDecoration: true,
                          boxShadowColor: AppColor.pinkButton.withAlpha(30),
                          borderSideColor: AppColor.pinkButton,
                          fontSize: 16.sp,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          textColor: Colors.black,
                          onPressed: () {
                            Navigator.of(context).pop(false);
                          },
                          text: "NO",
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Expanded(
                        flex: 1,
                        child: ReusableButton(
                          borderRadius: 15.w,
                          hight: 42.h,
                          width: double.maxFinite,
                          text: 'YES',
                          fontSize: 16.sp,
                          isBoxDecoration: true,
                          boxShadowColor: AppColor.pinkButton.withAlpha(60),
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.white,
                          borderSideColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.pinkButton,
                          fontFamily: AppFont.poppins,
                          onPressed: () {
                            Navigator.of(context).pop(true);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
      return result ?? false;
    }

    return HookBuilder(builder: (context) {
      return Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.w),
            border: Border.all(
              width: 1.w,
              color: Color(0xffe8e6ea),
            ),
            color: Color(0xffffffff)),
        child: Column(
          children: [
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: Container(
                      height: 70.h,
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 10.w),
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        children: [
                          ReusableText(
                            text: title,
                            fontSize: 14.sp,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                          ),
                          ReusableText(
                            text: ' "${type}"',
                            fontSize: 14.sp,
                            maxLines: 2,
                            color: AppColor.pinkButton,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () {
                        displayLargeImage(context, path: image,  imageType: ReusableImageType.Network,);
                      },
                      child: Container(
                        height: 70.h,
                        child: Center(
                          child: ReusableImage(
                            imageUrl: image,
                            reusableImageType: ReusableImageType.Network,
                            width: 82.w,
                            height: 56.h,
                            boxFit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 30.w),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  if (_status.value != 'Fail')
                    Expanded(
                      flex: 1,
                      child: ReusableButton(
                        hight: 42.h,
                        onPressed: () {
                          _status.value = "Pass";
                          onToggle(true);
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
                  if (_status.value.isEmpty)
                    SizedBox(
                      width: 15.w,
                    ),
                  if (_status.value != 'Pass')
                    Expanded(
                      flex: 1,
                      child: ReusableButton(
                        isBoxDecoration: false,
                        hight: 42.h,
                        onPressed: () {
                          if (_status.value.isEmpty) {
                            showpop().then((value) {
                              if (value) {
                                onToggle(false);
                                _status.value = 'Fail';
                              } else {
                                _status.value = '';
                              }
                            });
                          }
                        },
                        text: 'Fail',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        textColor: AppColor.whiteText,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 10.w),
          ],
        ),
      );
    });
  }
}
