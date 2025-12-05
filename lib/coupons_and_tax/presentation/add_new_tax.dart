// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/coupons_and_tax/bloc/tax_coupons_bloc.dart';
import 'package:lovoj/coupons_and_tax/model/tax_coupons_request_model.dart';

// final _formkey = GlobalKey<FormState>();

class AddNewTax extends HookWidget with ValidationMixin {
  final String type;
  AddNewTax({this.type = "gst"});

  @override
  Widget build(BuildContext context) {
    var _form = useState<TaxRequestModel>(TaxRequestModel());
    var _isGst = useState<bool>(true);
    final _taxNameController = useTextEditingController();
    final _taxRateController = useTextEditingController();
    final _formkey = useFormKey();

    useEffect(() {
      if (type == 'vat') {
        _isGst.value = false;
      }
      return () {};
    }, []);

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: ReusableAppBar(
            title: ReusableText(
              text: "Setting/Tax-${_isGst.value ? 'VAT' : 'GST'}",
              fontSize: ScreenUtil().setSp(18),
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w500,
            ),
            leading: ReusablebackButton(
              onPress: () {
                GoRouter.maybeOf(context)?.pop(_taxNameController.text.isNotEmpty ? false : false);
              },
            )),
        body: SafeArea(
          child: SingleChildScrollView(
            child: BlocConsumer<TaxCouponsBloc, TaxCouponsState>(
              listener: (context, state) {},
              builder: (context, state) {
                return Form(
                  key: _formkey,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 10.h),
                          ReusableTextField(
                            controller: _taxNameController,
                            isLabelExcluded: true,
                            isRequired: true,
                            excludedLabelText: "Tax Name",
                            excludedLabelStyle: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff0000000),
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                            hintText: "Enter Tax Name",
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
                            onChanged: (value) {
                              _form.value.taxName = [value];
                              _form.notifyListeners();
                            },
                          ),
                          SizedBox(height: 20.h),
                          ReusableTextField(
                            controller: _taxRateController,
                            isLabelExcluded: true,
                            isRequired: true,
                            excludedLabelText: "Rate(%)",
                            excludedLabelStyle: TextStyle(
                              fontSize: 16.sp,
                              color: Color(0xff0000000),
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                            hintText: "Enter Rate",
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
                            onChanged: (value) {
                              _form.value.taxRate = [value];
                              _form.notifyListeners();
                            },
                            suffixIcon: Container(
                              width: 60.w,
                              decoration: BoxDecoration(
                                  color: Color(0xffD9D9D9), borderRadius: BorderRadiusDirectional.circular(8.w)),
                              child: Icon(
                                Icons.percent,
                                color: Color(0xff8C8C8C),
                                size: 14.sp,
                              ),
                            ),
                          ),
                          !_isGst.value
                              ? Column(
                                  children: [
                                    SizedBox(height: 20.h),
                                    ReusableText(
                                      text: "Tax Type",
                                      fontSize: ScreenUtil().setSp(16),
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                    ),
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
                                      items: <String>['CGST', 'SGST', 'IGST', 'UTGST']
                                          .map((e) => PopOverMenuItem(
                                                value: e,
                                                title: e,
                                              ))
                                          .toList(),
                                      selectedColor: AppColor.pinkButton,
                                      selectedTextColor: Colors.white,
                                      hintText: 'Select a Tax Type',
                                      value: _form.value.taxType != null && _form.value.taxType!.isNotEmpty
                                          ? _form.value.taxType![0]
                                          : '',
                                      hintTextStyle: TextStyle(
                                          color: Color(0xff747474),
                                          fontFamily: AppFont.poppins,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                      onChange: (value) {
                                        _form.value.taxType = [value];
                                        _form.notifyListeners();
                                      },
                                    )
                                  ],
                                )
                              : SizedBox.shrink(),
                          SizedBox(height: ScreenUtil().setHeight(30)),
                          Center(
                            child: ReusableButton(
                              borderRadius: ScreenUtil().setWidth(15),
                              loadingColorLeftDot: AppColor.white,
                              loadingColorRightDot: AppColor.white,
                              width: ScreenUtil().setWidth(150),
                              isBoxDecoration: true,
                              onPressed: () {
                                // print("Form --> ${_form.value.toJson()}");
                                // BlocProvider.of<TaxCouponsBloc>(context).add(
                                //   AddTaxEvent(taxRequestModel: _form.value),
                                // );
                              },
                              isLoading: state is TaxCouponLoadingState,
                              text: "save",
                              style: TextStyle(
                                  fontFamily: AppFont.poppins,
                                  fontSize: ScreenUtil().setSp(16),
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ]),
                  ),
                );
              },
            ),
          ),
        ));
  }
}
