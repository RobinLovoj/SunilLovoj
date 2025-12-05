import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_audio_player/reusable_audio_player.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class QCMeasurementPage extends HookWidget with ValidationMixin {
  const QCMeasurementPage(
    this.item,
    this.model,
  );
  final Data item;
  final ValueNotifier<QcPassFailModel> model;

  @override
  Widget build(BuildContext context) {
    void tooglePassFail(bool isPass, String styleName, String size) {
      if (model.value.qcLog != null) {
        if (model.value.qcLog!.mesurments!.isEmpty) {
          model.value.qcLog!.mesurments!.add(QCMesurment().copyWith(
            qcCheck: isPass,
            mesurmentName: styleName,
            size: size,
          ));
        } else {
          model.value.qcLog!.mesurments = [
            ...(model.value.qcLog!.mesurments ?? []),
            QCMesurment().copyWith(
              qcCheck: isPass,
              mesurmentName: styleName,
              size: size,
            )
          ];
        }
      } else {
        model.value.qcLog = QcLog().copyWith(
          mesurments: [
            QCMesurment().copyWith(
              qcCheck: isPass,
              mesurmentName: styleName,
              size: size,
            )
          ],
        );
      }
      model.notifyListeners();
    }

    Future<bool> showpop() async {
      bool result;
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
                        text: "Measurement Fail",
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
                    text: "Are you sure to fail measurement?",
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
      return result;
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            margin: EdgeInsets.all(0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 38.h,
                      width: 96.w,
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.w),
                          color: Color(0xffFFAB07),
                          border: Border.all(width: 1.w, color: Color(0xffFFAB07))),
                      child: Center(
                        child: ReusableText(
                          text: 'Shirt',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.whiteText,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                item.mesurments != null && item.mesurments!.isNotEmpty
                    ? ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(
                          height: 15.h,
                        ),
                        itemCount: item.mesurments!.length,
                        addAutomaticKeepAlives: false,
                        addRepaintBoundaries: false,
                        physics: BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          Mesurment _item = item.mesurments![index];

                          return HookBuilder(
                            builder: (context) {
                              final sizeController = useTextEditingController();

                              final _sizeText = useState("");
                              final _checkSize = _item.size ?? _item.alt1 ?? _item.alt2;
                              var _showSize = useState<bool>(false);
                              var _status = useState<String>('');
                              useEffect(() {
                                Future.microtask(() {
                                  bool? status = model.value.qcLog?.mesurments
                                      ?.where((e) => e.mesurmentName == _item.mesurmentName!)
                                      .firstOrNull
                                      ?.qcCheck;
                                  _status.value = status == true
                                      ? 'Pass'
                                      : status == false
                                          ? 'Fail'
                                          : '';
                                  _sizeText.value = model.value.qcLog?.mesurments
                                          ?.where((e) => e.mesurmentName == _item.mesurmentName)
                                          .firstOrNull
                                          ?.size ??
                                      '';
                                  sizeController.text = _sizeText.value;
                                });
                                return null;
                              }, const []);
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        width: 85.w,
                                        child: ReusableText(
                                          text: _item.mesurmentName,
                                          color: Color(0xff252836),
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: AppFont.poppins,
                                          maxLines: 2,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 15.w,
                                      ),
                                      ReusableText(
                                        text: '(Inches)',
                                        color: Color(0xff252836),
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: AppFont.poppins,
                                        maxLines: 2,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15.w,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: GestureDetector(
                                          onTap: () {
                                            displayLargeImage(
                                              context,
                                              path: (_item.mesurmentImage ?? _item.customerOwnMeasurmentImage)!,
                                              imageType: ReusableImageType.Network,
                                            );
                                          },
                                          child: ReusableImage(
                                            imageUrl: _item.mesurmentImage ?? _item.customerOwnMeasurmentImage,
                                            reusableImageType: ReusableImageType.Network,
                                            height: 79.h,
                                            width: 79.w,
                                            boxFit: BoxFit.fitWidth,
                                            borderRadius: BorderRadius.circular(16.w),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Expanded(
                                        flex: 7,
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    width: 80.w,
                                                    height: 42.h,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadiusDirectional.circular(4.w),
                                                      border: Border.all(
                                                        color: Colors.black.withAlpha(90),
                                                        width: 1.w,
                                                      ),
                                                    ),
                                                    child: Center(
                                                      child: SingleChildScrollView(
                                                        physics: NeverScrollableScrollPhysics(),
                                                        child: ReusableTextField(
                                                          readOnly: _showSize.value,
                                                          controller: sizeController,
                                                          validator: (p0) => validateMobile(p0),
                                                          validationType: TextFormFieldInputValidationType.Number,
                                                          textFormFiledHeight: 42.h,
                                                          boderRadius: 6.w,
                                                          hintText: 'Size',
                                                          textAlignVertical: TextAlignVertical.center,
                                                          hintStyle: TextStyle(
                                                            fontSize: 14.sp,
                                                            fontFamily: AppFont.poppins,
                                                            color: Colors.black.withValues(alpha: 0.3),
                                                          ),
                                                          hintColor: Color(0xff747474),
                                                          enableBorderColor: Colors.transparent,
                                                          disabledBorderColor: Colors.transparent,
                                                          focusedBorderColor: Colors.transparent,
                                                          onChanged: (text) {
                                                            _sizeText.value = text;
                                                            _sizeText.notifyListeners();
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 10.w,
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      if (_sizeText.toString().trim().isNotEmpty) {
                                                        _showSize.value = true;
                                                        _showSize.notifyListeners();
                                                      }
                                                    },
                                                    child: Container(
                                                      width: 80.w,
                                                      height: 42.h,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadiusDirectional.circular(4.w),
                                                        border: Border.all(
                                                          color: _sizeText.value.toString().trim().isEmpty
                                                              ? Colors.grey.withValues(alpha: 0.7)
                                                              : _sizeText.value.toString().trim() == _checkSize
                                                                  ? Color(0xff009f10)
                                                                  : Colors.red,
                                                          width: 1.w,
                                                        ),
                                                      ),
                                                      child: Center(
                                                          child: ReusableText(
                                                        text: _showSize.value ? _checkSize : 'Show Size',
                                                        fontSize: 14.sp,
                                                        fontFamily: AppFont.poppins,
                                                        fontWeight: FontWeight.w500,
                                                      )),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.w,
                                            ),
                                            _sizeText.value.toString().trim().isEmpty
                                                ? SizedBox.shrink()
                                                : Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      if (_status.value != 'Fail')
                                                        Expanded(
                                                          flex: 1,
                                                          child: ReusableButton(
                                                            hight: 42.h,
                                                            onPressed: () {
                                                              if (_status.value.isEmpty) {
                                                                _status.value = 'Pass';
                                                                tooglePassFail(true, _item.mesurmentName ?? '',
                                                                    sizeController.text);
                                                                // showpop().then((value) {
                                                                //   if (value) {

                                                                //   } else {
                                                                //     _status.value = "";
                                                                //   }
                                                                // });
                                                              }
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
                                                                    _status.value = 'Fail';
                                                                    tooglePassFail(false, _item.mesurmentName ?? '',
                                                                        sizeController.text);
                                                                  } else {
                                                                    _status.value = "";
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
                                                        )
                                                    ],
                                                  ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      )
                    : SizedBox.shrink(),
                item.measurmentVoiceRecording != null && item.measurmentVoiceRecording!.isNotEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ReusableText(
                            text: "Measurement Voice Note",
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          ReusableAudioPlayer(
                            audioPaths: item.measurmentVoiceRecording!,
                            showDeleteButton: false,
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      )
                    : SizedBox.shrink(),
                item.measurmentSizePreference != null && item.measurmentSizePreference!.isNotEmpty
                    ? HookBuilder(builder: (context) {
                        var _status = useState<String>('');
                        useEffect(() {
                          Future.microtask(() {
                            bool? status = model.value.qcLog?.mesurments
                                ?.where((e) => e.mesurmentName == 'VoiceMeasurement')
                                .firstOrNull
                                ?.qcCheck;
                            _status.value = status == true
                                ? 'Pass'
                                : status == false
                                    ? 'Fail'
                                    : '';
                          });
                          return null;
                        }, const []);
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ReusableText(
                              text: "Readymade Size Preference",
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            ReusableText(
                              text: "Size : ${item.measurmentSizePreference}",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                if (_status.value != 'Fail')
                                  Expanded(
                                    flex: 1,
                                    child: ReusableButton(
                                      hight: 42.h,
                                      onPressed: () {
                                        if (_status.value.isEmpty) {
                                          _status.value = 'Pass';
                                          tooglePassFail(true, 'VoiceMeasurement', '');
                                        }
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
                                              _status.value = 'Fail';
                                              tooglePassFail(false, 'VoiceMeasurement', '');
                                            } else {
                                              _status.value = "";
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
                                  )
                              ],
                            ),
                          ],
                        );
                      })
                    : SizedBox.shrink(),
                SizedBox(height: 10.h),
              ],
            ),
          )
        ],
      ),
    );
  }
}
