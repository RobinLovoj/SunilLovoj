// ignore_for_file: unused_field, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/dotted_border/dotted_border.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';

class AddNewCoupons extends HookWidget with ValidationMixin {
  AddNewCoupons({super.key});

  @override
  Widget build(BuildContext context) {
    final _couponName = useTextEditingController();
    final _startDate = useTextEditingController();
    final _endDate = useTextEditingController();
    var _dateToggle = useState<bool>(false);
    final _formKey = useFormKey();
    void _showIOS_DatePicker(
      BuildContext context,
    ) {
      showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(0000),
        lastDate: DateTime(2060),
        useRootNavigator: true,
      ).then((date) {
        if (_dateToggle.value) {
          String pickedDateFrom = DateFormat('yyyy-MM-dd').format(date!);
          _startDate.text = pickedDateFrom;
          _startDate.notifyListeners();
          _dateToggle.value = false;
          _dateToggle.notifyListeners();
        } else {
          String pickedDateTo = DateFormat('yyyy-MM-dd').format(date!);
          _endDate.text = pickedDateTo;
          _endDate.notifyListeners();
        }
      });
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
          title: ReusableText(
            text: "Coupon",
            fontSize: ScreenUtil().setSp(18),
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
          leading: ReusablebackButton(
            onPress: () {
              BlocProvider.of<WorkerBloc>(context).add(ListedWorkerEvent());
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRouteName.defaultRoute);
              }
            },
          )),
      body: SafeArea(
        child: SingleChildScrollView(
          child: HookBuilder(builder: (context) {
            var _product = useState<String?>(null);
            var _category = useState<String?>('All');
            var _isRadio = useState<String>('Percentage');
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 3,
                          child: ReusableText(
                              textAlign: TextAlign.left,
                              text: "Coupon Name",
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: 16.sp),
                        ),
                        Expanded(
                          flex: 5,
                          child: ReusableTextField(
                            boderRadius: 10.w,
                            enableBorderColor: Color(0xff000000).withValues(alpha: 0.3),
                            borderWidth: 1.w,
                            color: AppColor.pinkButton,
                            controller: _couponName,
                            hintText: "Enter Coupon Name",
                            hintStyle: TextStyle(
                                color: Color(0xffADAFBB),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      width: double.maxFinite,
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23.w),
                          border: Border.all(color: Color(0xffCBCBCB), width: 1.w)),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                flex: 5,
                                child: ReusableCheckBox(
                                  itemPadding: EdgeInsets.zero,
                                  isRadio: true,
                                  value: _isRadio.value,
                                  onSelected: (value) {
                                    _isRadio.value = value;
                                  },
                                  optionList: ['Percentage'],
                                  titleFontColor: Color(0xff252836),
                                  titleFontFamily: AppFont.poppins,
                                  titleFontSize: 16.sp,
                                  titleFontWeight: FontWeight.w500,
                                ),
                              ),
                              Expanded(
                                flex: 5,
                                child: ReusableTextField(
                                  boderRadius: 10.w,
                                  enableBorderColor: Color(0xff000000).withValues(alpha: 0.3),
                                  borderWidth: 1.w,
                                  color: AppColor.pinkButton,
                                  hintText: "Enter (%)",
                                  hintStyle: TextStyle(
                                      color: Color(0xffADAFBB),
                                      fontFamily: AppFont.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                flex: 5,
                                child: ReusableCheckBox(
                                  itemPadding: EdgeInsets.zero,
                                  isRadio: true,
                                  value: _isRadio.value,
                                  onSelected: (value) {
                                    _isRadio.value = value;
                                  },
                                  optionList: [
                                    'Amount',
                                  ],
                                  titleFontColor: Color(0xff252836),
                                  titleFontFamily: AppFont.poppins,
                                  titleFontSize: 16.sp,
                                  titleFontWeight: FontWeight.w500,
                                ),
                              ),
                              Expanded(
                                flex: 5,
                                child: ReusableTextField(
                                  boderRadius: 10.w,
                                  enableBorderColor: Color(0xff000000).withValues(alpha: 0.3),
                                  borderWidth: 1.w,
                                  color: AppColor.pinkButton,
                                  hintText: "Amount(₹)",
                                  hintStyle: TextStyle(
                                      color: Color(0xffADAFBB),
                                      fontFamily: AppFont.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableText(
                      text: "Validation",
                      fontSize: 16.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 5,
                          child: ReusableTextField(
                            boderRadius: 10.w,
                            textFormFiledHeight: 55.h,
                            hintText: 'From Date',
                            hintStyle: TextStyle(
                                color: Color(0xff747474),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400),
                            readOnly: true,
                            controller: _startDate,
                            focusedBorderColor: AppColor.pinkButton,
                            color: Color(0xffe8e6ea),
                            enableBorderColor: Color(0xffe8e6ea),
                            hintColor: Color(0xff8C8C8C),
                            borderWidth: ScreenUtil().setWidth(1),
                            onTap: () {
                              _showIOS_DatePicker(context);
                              _dateToggle.value = true;
                              _dateToggle.notifyListeners();
                            },
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(ScreenUtil().setWidth(15)),
                                borderSide: BorderSide(
                                  width: ScreenUtil().setWidth(1),
                                  color: Color(0xffe8e6ea),
                                )),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Container(
                                height: ScreenUtil().setHeight(58),
                                child: ReusableSvg(
                                    onTap: () {
                                      _showIOS_DatePicker(context);
                                      _dateToggle.value = true;
                                      _dateToggle.notifyListeners();
                                    },
                                    imageName: SvgImages.calender),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 16.w,
                        ),
                        Expanded(
                          flex: 5,
                          child: ReusableTextField(
                            textFormFiledHeight: 55.h,
                            boderRadius: 10.w,
                            hintText: 'To Date',
                            hintStyle: TextStyle(
                                color: Color(0xff747474),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400),
                            readOnly: true,
                            controller: _endDate,
                            focusedBorderColor: AppColor.pinkButton,
                            color: Color(0xffe8e6ea),
                            enableBorderColor: Color(0xffe8e6ea),
                            hintColor: Color(0xff8C8C8C),
                            borderWidth: ScreenUtil().setWidth(1),
                            onTap: () {
                              _showIOS_DatePicker(
                                context,
                              );
                            },
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(ScreenUtil().setWidth(15)),
                                borderSide: BorderSide(
                                  width: ScreenUtil().setWidth(1),
                                  color: Color(0xffe8e6ea),
                                )),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Container(
                                height: ScreenUtil().setHeight(58),
                                child: ReusableSvg(
                                    onTap: () {
                                      _showIOS_DatePicker(
                                        context,
                                      );
                                    },
                                    imageName: SvgImages.calender),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 10.h),
                    ReusableTextField(
                      isLabelExcluded: true,
                      excludedLabelText: "Number of Customer",
                      excludedLabelStyle: TextStyle(
                        fontSize: 16.sp,
                        color: Color(0xff0000000),
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                      hintText: "Enter Quantity",
                      hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                      color: AppColor.pinkButton,
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xffADAFBB),
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      boderRadius: 12.w,
                      enableBorderColor: Color(0xffE7E7F6),
                      borderWidth: 1.w,
                      onChanged: (value) {},
                    ),
                    SizedBox(height: 20.h),
                    ReusableText(
                        text: "Select Category",
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontSize: 16.sp),
                    SizedBox(height: 10.h),
                    PopOverDropDown(
                      itemMenuWidth: 340.w,
                      itemHeight: 55.h,
                      borderDecoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.w),
                        border: Border.all(
                          width: 1.w,
                          color: AppColor.pinkButton,
                        ),
                      ),
                      suffixIcon: Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        color: Color(0xffEE03C9),
                      ),
                      items: <String>['All', 'Custom Product', 'Readymade Product', 'Accessories']
                          .map((e) => PopOverMenuItem(
                                value: e,
                                title: e,
                              ))
                          .toList(),
                      selectedColor: AppColor.pinkButton,
                      selectedTextColor: Colors.white,
                      hintText: 'Select Category',
                      value: _category.value ?? '',
                      hintTextStyle: TextStyle(
                          color: Color(0xff747474),
                          fontFamily: AppFont.poppins,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400),
                      onChange: (value) {
                        _category.value = value;
                        _category.notifyListeners();
                      },
                    ),
                    SizedBox(height: 20.h),
                    _category.value != 'All'
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                  text: "Select Product",
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                  fontSize: 16.sp),
                              SizedBox(height: 10.h),
                              PopOverDropDown(
                                itemMenuWidth: 340.w,
                                itemHeight: 55.h,
                                borderDecoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.w),
                                  border: Border.all(
                                    width: 1.w,
                                    color: AppColor.pinkButton,
                                  ),
                                ),
                                suffixIcon: Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16.sp,
                                  color: Color(0xffEE03C9),
                                ),
                                items: <String>['All Product', 'Shirt', 'Pant', 'Kurtis', 'Jacket']
                                    .map((e) => PopOverMenuItem(
                                          value: e,
                                          title: e,
                                        ))
                                    .toList(),
                                selectedColor: AppColor.pinkButton,
                                selectedTextColor: Colors.white,
                                hintText: 'Select Product',
                                value: _product.value ?? '',
                                hintTextStyle: TextStyle(
                                    color: Color(0xff747474),
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                                onChange: (value) {
                                  _product.value = value;
                                  _product.notifyListeners();
                                },
                              )
                            ],
                          )
                        : SizedBox.shrink(),
                    SizedBox(height: ScreenUtil().setHeight(30)),
                    Center(
                      child: ReusableButton(
                        borderRadius: 15,
                        width: ScreenUtil().setWidth(150),
                        loadingColorLeftDot: AppColor.white,
                        loadingColorRightDot: AppColor.white,
                        isBoxDecoration: true,
                        onPressed: () {
                          RejectDialog(context);
                        },
                        text: "save",
                        style: TextStyle(
                            fontFamily: AppFont.poppins, fontSize: ScreenUtil().setSp(16), fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  void RejectDialog(context) {
    ReusableDailog(
      borderRadius: 10.w,
      barrierDismiss: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 32.w,
      ),
      context: context,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
        height: 210.h,
        child: Column(
          children: [
            ReusableText(
              text: "Your Coupon Code Is Ready!",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textStyle: TextStyle(
                fontSize: 18.sp,
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontFamily: AppFont.poppins,
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            DottedBorder(
              borderType: BorderType.RRect,
              color: AppColor.pinkText,
              radius: Radius.circular(12),
              padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 16.h),
              child: ReusableText(
                text: "KKBM0023636",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textStyle: TextStyle(
                  fontSize: 20.sp,
                  color: AppColor.pinkText,
                  fontWeight: FontWeight.w500,
                  fontFamily: AppFont.poppins,
                ),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            ReusableButton(
              isBoxDecoration: false,
              width: 140.w,
              hight: 56.h,
              onPressed: () {
                Navigator.pop(context);
              },
              text: 'Copy Code',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              textColor: AppColor.pinkText,
              buttonBackgroundColor: AppColor.white,
              borderSideColor: AppColor.pinkText,
              fontFamily: AppFont.poppins,
            ),
          ],
        ),
      ),
    ).simple();
  }
}
