// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/mock_data/quick_measurements_list.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/mockdata/mock_data.dart';

class MeasurmentDailouge {
  BuildContext context;
  Function(QuickMeasurementsList value) onSave;
  final String? imageitle;
  final String? lable;
  final String? hinttext;
  final bool isMeasurement;
  MeasurmentDailouge({
    required this.context,
    required this.onSave,
    this.imageitle,
    this.lable,
    this.hinttext,
    this.isMeasurement = false,
  });
  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _form = useState<QuickMeasurementsList>(QuickMeasurementsList(image: '', title: ''));
          return BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
            listener: (context, state) {
              if (state is QuickOrderSetupImageUploadedState && state.imageUrl.isNotEmpty) {
                _form.value.image = state.imageUrl;
                _form.notifyListeners();
              }
            },
            builder: (context, state) => Dialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
              ),
              alignment: Alignment.center,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ScreenUtil().setWidth(32),
                ),
              ),
              child: SingleChildScrollView(
                child: Container(
                  width: ScreenUtil().setWidth(354),
                  height: ScreenUtil().setHeight(555),
                  alignment: Alignment.topCenter,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Container(
                          height: ScreenUtil().setHeight(35),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableText(
                                text: imageitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                fontSize: 16.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  child: ClipRRect(
                                    child: Icon(
                                      MaterialIcons.cancel,
                                      color: AppColor.pinkButton,
                                      size: 24.w,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Container(
                          width: double.maxFinite,
                          height: 257.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.w),
                            border: Border.all(
                              width: 0.8.w,
                              color: Colors.black.withValues(alpha: 0.20),
                            ),
                            image: _form.value.image!.isNotEmpty
                                ? DecorationImage(
                                    fit: BoxFit.cover,
                                    image: CachedNetworkImageProvider(
                                      _form.value.image.toString(),
                                    ),
                                  )
                                : null,
                          ),
                          child: state is QuickOrderSetupImageUploadingState
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: AppColor.pinkButton,
                                  ),
                                )
                              : _form.value.image!.isEmpty
                                  ? GestureDetector(
                                      onTap: () {
                                        ReusableImagePicker().imagePicker(context: context).then(
                                          (file) {
                                            if (file != null) {
                                              BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                                QuickOrderSetupMeasurementImageEvent(
                                                  file: file,
                                                ),
                                              );
                                            }
                                          },
                                        );
                                      },
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          ReusableSvg(
                                            imageName: SvgImages.addImgIcon,
                                            fit: BoxFit.cover,
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: "Upload Image",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textStyle: TextStyle(
                                              fontSize: 16.sp,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: AppFont.poppins,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : Stack(
                                      children: [
                                        Positioned(
                                          top: 5,
                                          right: 5,
                                          child: ReusableCloseIcon(
                                            onTap: () {
                                              _form.value.image = '';
                                              _form.notifyListeners();
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        ReusableTextField(
                          textFormFiledHeight: 52,
                          isLabelExcluded: true,
                          excludedLabelText: lable,
                          boderRadius: 15.w,
                          hintText: hinttext,
                          hintColor: Color(0xff747474),
                          focusedBorderColor: AppColor.pinkButton,
                          color: Colors.black.withValues(alpha: 0.3),
                          onChanged: (value) {
                            _form.value.title = value;
                            _form.notifyListeners();
                          },
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: ReusableButton(
                            isBoxDecoration: false,
                            shadowColor: WidgetStatePropertyAll(Colors.transparent),
                            onPressed: () {
                              if (state is QuickOrderSetupImageUploadingState == false &&
                                  _form.value.title!.isNotEmpty) {
                                _form.value.id = 'new';
                                onSave(_form.value);
                                Navigator.pop(context);
                              }
                            },
                            width: 137.w,
                            text: 'Save',
                            style: TextStyle(
                                color: AppColor.pinkText,
                                fontFamily: AppFont.poppins,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
                            buttonBackgroundColor:
                                (state is QuickOrderSetupImageUploadingState == false && _form.value.title!.isNotEmpty)
                                    ? AppColor.white
                                    : Colors.grey.withAlpha(90),
                            textColor:
                                (state is QuickOrderSetupImageUploadingState == false && _form.value.title!.isNotEmpty)
                                    ? AppColor.pinkText
                                    : Colors.white,
                            borderSideColor:
                                (state is QuickOrderSetupImageUploadingState == false && _form.value.title!.isNotEmpty)
                                    ? AppColor.pinkButton
                                    : Colors.grey.withValues(alpha: 0.4),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

class ButtonColorDailouge {
  BuildContext context;
  Function(Map<String, String> form) onSave;
  final String? imageitle;
  Color? selectedColor;

  ButtonColorDailouge({
    required this.context,
    required this.onSave,
    this.imageitle,
  });
  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _selectedBorder = useState<int>(-1);

          return BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
            listener: (context, state) {},
            builder: (context, state) => Dialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
              ),
              alignment: Alignment.center,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ScreenUtil().setWidth(32),
                ),
              ),
              child: Container(
                width: 342.w,
                height: (((buttonHolesColorList.length + 1) / 4) * 150).h,
                alignment: Alignment.topCenter,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        height: ScreenUtil().setHeight(35),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ReusableText(
                              text: imageitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                            ReusableCloseIcon(
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                        ),
                        itemCount: buttonHolesColorList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return InkWell(
                            onTap: () {
                              _selectedBorder.value = index;
                              selectedColor = buttonHolesColorList[index].color;
                              _selectedBorder.notifyListeners();
                            },
                            child: Card(
                              color: AppColor.whiteText,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                                side: BorderSide(
                                  width: 1,
                                  color: _selectedBorder.value != index ? AppColor.white : AppColor.pinkText,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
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
                                        color: buttonHolesColorList[index].color!.withValues(alpha: 0.7),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: ReusableButton(
                          isBoxDecoration: false,
                          shadowColor: WidgetStatePropertyAll(Colors.transparent),
                          onPressed: () {
                            if (_selectedBorder.value != -1) {
                              onSave({
                                'name': buttonHolesColorList[_selectedBorder.value].name,
                                'color': "#${buttonHolesColorList[_selectedBorder.value].color}"
                              });
                              Navigator.pop(context);
                            }
                          },
                          width: 137.w,
                          text: 'Save',
                          style: TextStyle(
                              color: AppColor.pinkText,
                              fontFamily: AppFont.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600),
                          buttonBackgroundColor: AppColor.white,
                          textColor: AppColor.pinkText,
                          borderSideColor: AppColor.pinkButton,
                        ),
                      ),
                      SizedBox(
                        height: 40.h,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

class ButtonDailouge {
  BuildContext context;
  Function(QuickMeasurementsList value) onSave;
  final String? imageitle;
  final String? lable;
  final String? hinttext;
  final bool isButton;
  final bool isButtonHole;
  ButtonDailouge({
    required this.context,
    required this.onSave,
    this.imageitle,
    this.lable,
    this.hinttext,
    required this.isButton,
    required this.isButtonHole,
  });
  show() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return HookBuilder(builder: (context) {
          var _form = useState<QuickMeasurementsList>(QuickMeasurementsList(image: '', title: ''));
          return BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
            listener: (context, state) {
              if (state is QuickOrderSetupImageUploadedState && state.imageUrl.isNotEmpty) {
                _form.value.image = state.imageUrl;
                _form.notifyListeners();
              }
            },
            builder: (context, state) => Dialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
              ),
              alignment: Alignment.center,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ScreenUtil().setWidth(32),
                ),
              ),
              child: SingleChildScrollView(
                child: Container(
                  width: ScreenUtil().setWidth(354),
                  height: ScreenUtil().setHeight(555),
                  alignment: Alignment.topCenter,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(ScreenUtil().setWidth(32)),
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Container(
                          height: ScreenUtil().setHeight(35),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ReusableText(
                                text: imageitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                fontSize: 16.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontFamily: AppFont.poppins,
                              ),
                              ReusableCloseIcon(
                                iconColor: AppColor.pinkButton,
                                onTap: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Container(
                          width: double.maxFinite,
                          height: 257.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.w),
                            border: Border.all(
                              width: 0.8.w,
                              color: Colors.black.withValues(alpha: 0.20),
                            ),
                            image: _form.value.image!.isNotEmpty
                                ? DecorationImage(
                                    fit: BoxFit.cover,
                                    image: CachedNetworkImageProvider(
                                      _form.value.image.toString(),
                                    ),
                                  )
                                : null,
                          ),
                          child: state is QuickOrderSetupImageUploadingState
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: AppColor.pinkButton,
                                  ),
                                )
                              : _form.value.image!.isEmpty
                                  ? GestureDetector(
                                      onTap: () {
                                        ReusableImagePicker().imagePicker(context: context).then(
                                          (file) {
                                            if (file != null) {
                                              BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                                QuickOrderSetupButtonImageEvent(
                                                  isButton: isButton,
                                                  isButtonHole: isButtonHole,
                                                  file: file,
                                                ),
                                              );
                                            }
                                          },
                                        );
                                      },
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          ReusableSvg(
                                            imageName: SvgImages.addImgIcon,
                                            fit: BoxFit.cover,
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          ReusableText(
                                            text: "Upload Image",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textStyle: TextStyle(
                                              fontSize: 16.sp,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: AppFont.poppins,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : Stack(
                                      children: [
                                        Positioned(
                                          top: 5,
                                          right: 5,
                                          child: ReusableCloseIcon(
                                            onTap: () {
                                              _form.value.image = '';
                                              _form.notifyListeners();
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        ReusableTextField(
                          textFormFiledHeight: 52,
                          isLabelExcluded: true,
                          excludedLabelText: lable,
                          boderRadius: 15.w,
                          hintText: hinttext,
                          hintColor: Color(0xff747474),
                          focusedBorderColor: AppColor.pinkButton,
                          color: Colors.black.withValues(alpha: 0.3),
                          onChanged: (value) {
                            _form.value.title = value;
                            _form.notifyListeners();
                          },
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: ReusableButton(
                            isBoxDecoration: false,
                            shadowColor: WidgetStatePropertyAll(Colors.transparent),
                            onPressed: () {
                              if (state is QuickOrderSetupImageUploadingState == false &&
                                  _form.value.title!.isNotEmpty &&
                                  _form.value.image!.isNotEmpty) {
                                onSave(_form.value);
                                Navigator.pop(context);
                              }
                            },
                            width: 137.w,
                            text: 'Save',
                            style: TextStyle(
                                color: AppColor.pinkText,
                                fontFamily: AppFont.poppins,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
                            buttonBackgroundColor: (state is QuickOrderSetupImageUploadingState == false &&
                                    _form.value.title!.isNotEmpty &&
                                    _form.value.image!.isNotEmpty)
                                ? AppColor.white
                                : Colors.grey.withAlpha(90),
                            textColor: (state is QuickOrderSetupImageUploadingState == false &&
                                    _form.value.title!.isNotEmpty &&
                                    _form.value.image!.isNotEmpty)
                                ? AppColor.pinkText
                                : Colors.white,
                            borderSideColor: (state is QuickOrderSetupImageUploadingState == false &&
                                    _form.value.title!.isNotEmpty &&
                                    _form.value.image!.isNotEmpty)
                                ? AppColor.pinkButton
                                : Colors.grey.withValues(alpha: 0.4),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
