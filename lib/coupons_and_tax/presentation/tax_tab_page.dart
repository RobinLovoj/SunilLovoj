// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/coupons_and_tax/bloc/tax_coupons_bloc.dart';
import 'package:lovoj/coupons_and_tax/model/tax_response_model.dart';
import 'package:lovoj/coupons_and_tax/widget/animated_switch.dart';
import 'package:lovoj/coupons_and_tax/widget/product_gst_details.dart';


class TaxTab extends HookWidget with ValidationMixin {
  TaxTab({super.key});

  @override
  Widget build(BuildContext context) {
    var _taxDetails = useState<TaxData>(TaxData());
    var _buttonToggle = useState<bool>(false);
    var _isVatReturn = useState<bool>(false);
    final _formkey = useFormKey();
    useEffect(() {
      BlocProvider.of<TaxCouponsBloc>(context).add(GetTaxEvent());

      return () {};
    }, []);
    return SingleChildScrollView(
      child: BlocConsumer<TaxCouponsBloc, TaxCouponsState>(
        listener: (context, state) {
          if (state is TaxState && state.taxResponseModel.taxData != null) {
            _taxDetails.value = state.taxResponseModel.taxData!;
            _taxDetails.notifyListeners();
          }
        },
        builder: (context, state) {
          return Container(
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(height: ScreenUtil().setHeight(25)),
                  ReusableButton(
                    isBoxDecoration: true,
                    borderSideColor: AppColor.pinkButton,
                    textColor: AppColor.white,
                    buttonBackgroundColor: AppColor.pinkButton,
                    onPressed: () {
                      _buttonToggle.value = !_buttonToggle.value;
                      _buttonToggle.notifyListeners();
                    },
                    text: "Product GST  Details",
                    style: TextStyle(
                      fontFamily: AppFont.poppins,
                      fontSize: ScreenUtil().setSp(16),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(25)),
                  // ReusableButton(
                  //   isBoxDecoration: true,
                  //   buttonBackgroundColor: _buttonToggle.value ? AppColor.white : AppColor.pinkButton,
                  //   borderSideColor: AppColor.pinkButton,
                  //   textColor: _buttonToggle.value ? AppColor.pinkButton : AppColor.whiteText,
                  //   onPressed: () {
                  //     GoRouter.maybeOf(context)?.push(AppRouteName.addNewTaxPageRouteName);
                  //     _buttonToggle.value = false;
                  //   },
                  //   text: "Add New Tax",
                  //   style: TextStyle(
                  //     fontFamily: AppFont.poppins,
                  //     fontSize: ScreenUtil().setSp(16),
                  //     fontWeight: FontWeight.w700,
                  //   ),
                  // ),
                  // SizedBox(height: 30.h),
                  // _buttonToggle.value
                  //     ?
                  Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Color(0xffD9D9D9))),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 2.h),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                separatorBuilder: (context, index) => SizedBox(
                                      height: 16,
                                    ),
                                itemCount: 1,
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: [
                                      ProductGstDetailsWidget(),
                                    ],
                                  );
                                }),
                          ],
                        ),
                      )),
                  // : state is TaxCouponLoadingState
                  //     ? Center(
                  //         child: ReusableCircularProgress.circularProgressIndicator(),
                  //       )
                  //     : ListView.separated(
                  //         physics: NeverScrollableScrollPhysics(),
                  //         shrinkWrap: true,
                  //         separatorBuilder: (context, index) => SizedBox(
                  //               height: 16,
                  //             ),
                  //         itemCount: 1,
                  //         itemBuilder: (context, index) {
                  //           return Column(
                  //             children: [
                  //               Container(
                  //                   decoration: BoxDecoration(
                  //                     borderRadius: BorderRadius.circular(ScreenUtil().setWidth(23)),
                  //                     border: Border.all(
                  //                       color: Color(0xffD9D9D9),
                  //                     ),
                  //                   ),
                  //                   child: Padding(
                  //                     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  //                     child: Column(
                  //                       mainAxisAlignment: MainAxisAlignment.start,
                  //                       crossAxisAlignment: CrossAxisAlignment.start,
                  //                       children: [
                  //                         Row(
                  //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                           children: [
                  //                             ReusableText(
                  //                               text: 'Tax Name:  ${_taxDetails.value.taxName?[0]}',
                  //                               textStyle: TextStyle(
                  //                                 color: Color(0xff0000000),
                  //                                 fontSize: ScreenUtil().setSp(14),
                  //                                 fontWeight: FontWeight.w600,
                  //                               ),
                  //                               fontFamily: AppFont.poppins,
                  //                             ),
                  //                             ReusableText(
                  //                               text: 'Date Created : 30-10-2023',
                  //                               textStyle: TextStyle(
                  //                                 color: Color(0xff0000000),
                  //                                 fontSize: ScreenUtil().setSp(12),
                  //                                 fontWeight: FontWeight.w500,
                  //                               ),
                  //                               fontFamily: AppFont.poppins,
                  //                             ),
                  //                           ],
                  //                         ),
                  //                         SizedBox(
                  //                           height: 10,
                  //                         ),
                  //                         ReusableText(
                  //                           text: 'Tax Rate :  ${_taxDetails.value.taxRate?[0]}',
                  //                           textStyle: TextStyle(
                  //                             color: Color(0xff0000000),
                  //                             fontSize: ScreenUtil().setSp(14),
                  //                             fontWeight: FontWeight.w600,
                  //                           ),
                  //                           fontFamily: AppFont.poppins,
                  //                         ),
                  //                         SizedBox(
                  //                           height: ScreenUtil().setHeight(10),
                  //                         ),
                  //                         ReusableText(
                  //                           text: 'Tax Rate :  ${_taxDetails.value.taxType?[0]}',
                  //                           textStyle: TextStyle(
                  //                             color: Color(0xff0000000),
                  //                             fontSize: ScreenUtil().setSp(14),
                  //                             fontWeight: FontWeight.w600,
                  //                           ),
                  //                           fontFamily: AppFont.poppins,
                  //                         ),
                  //                         SizedBox(
                  //                           height: ScreenUtil().setHeight(22),
                  //                         ),
                  //                         Row(
                  //                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  //                           crossAxisAlignment: CrossAxisAlignment.center,
                  //                           children: [
                  //                             ReusableButton(
                  //                               width: 127.w,
                  //                               hight: 38.w,
                  //                               borderRadius: 10.w,
                  //                               isBoxDecoration: false,
                  //                               elevation: MaterialStatePropertyAll(0),
                  //                               shadowColor: MaterialStatePropertyAll(Colors.transparent),
                  //                               onPressed: () {},
                  //                               text: "Edit",
                  //                               style: TextStyle(
                  //                                 fontFamily: AppFont.poppins,
                  //                                 fontSize: ScreenUtil().setSp(16),
                  //                                 fontWeight: FontWeight.w700,
                  //                               ),
                  //                             ),
                  //                             ReusableButton(
                  //                               width: 127.w,
                  //                               hight: 38.h,
                  //                               borderRadius: 10.w,
                  //                               isBoxDecoration: false,
                  //                               textColor: AppColor.pinkButton,
                  //                               boxShadowColor: Colors.transparent,
                  //                               buttonBackgroundColor: Color(0xffffffff),
                  //                               borderSideColor: AppColor.pinkButton,
                  //                               onPressed: () {},
                  //                               text: "Delete",
                  //                               style: TextStyle(
                  //                                 fontFamily: AppFont.poppins,
                  //                                 fontSize: ScreenUtil().setSp(14),
                  //                                 fontWeight: FontWeight.w700,
                  //                               ),
                  //                             ),
                  //                           ],
                  //                         )
                  //                       ],
                  //                     ),
                  //                   )),
                  //             ],
                  //           );
                  //         }),
                  SizedBox(
                    height: 40.h,
                  ),
                  Container(
                    width: double.maxFinite,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                            maxLines: 4,
                            text:
                                "Do you want to opt for \nValue Added Tax (VAT), if \nyour business is \nregistered outside India.",
                            fontSize: 16.sp,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w400,
                            color: AppColor.black),
                        SizedBox(
                          width: 27.h,
                        ),
                        AnimatedSwitch(
                          value: _isVatReturn.value,
                          onToggle: (isOn) async {
                            _isVatReturn
                                .value = await GoRouter.maybeOf(context)?.push(
                                    '${AppRouteName.addNewTaxPageRouteName}?type="vat"') ??
                                false;
                            _isVatReturn.notifyListeners();
                            print(_isVatReturn.value);
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
