// // ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lovoj/app/aap_validations/validation_mixin.dart';
// import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
// import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
// import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
// import 'package:lovoj/app/app_bar/reusable_appbar.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/app_svg_images/svg_images.dart';
// import 'package:lovoj/coupons_and_tax/bloc/tax_coupons_bloc.dart';
// import 'package:lovoj/coupons_and_tax/model/tax_coupons_request_model.dart';
// import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
// import 'package:lovoj/worker/bloc/worker_bloc.dart';
// import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';

// final _formkey = GlobalKey<FormState>();

// class AddNewTax extends HookWidget with ValidationMixin {
//   AddNewTax();

//   @override
//   Widget build(BuildContext context) {
//     var _form = useState<TaxRequestModel>(TaxRequestModel());

//     return PopScope(
//       onWillPop: () async {
//         BlocProvider.of<WorkerBloc>(context).add(ListedWorkerEvent(token: context.read<GlobalDataCubit>().token!));
//         return true;
//       },
//       child: Scaffold(
//           backgroundColor: Colors.white,
//           appBar: ReusableAppBar(
//             title: ReusableText(
//               text: "Setting/Tax",
//               fontSize: ScreenUtil().setSp(18),
//               fontFamily: AppFont.poppins,
//               fontWeight: FontWeight.w500,
//             ),
//             leading:ReusablebackButton(),
//           ),
//           body: SafeArea(
//             child: SingleChildScrollView(
//               child: BlocConsumer<TaxCouponsBloc, TaxCouponsState>(
//                 listener: (context, state) {},
//                 builder: (context, state) {
//                   return Form(
//                     key: _formkey,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
//                       child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
//                         SizedBox(height: 10.h),
//                         ReusableTextField(
//                           isLabelExcluded: true,
//                           isRequired: true,
//                           excludedLabelText: "Tax Name",
//                           excludedLabelStyle: TextStyle(
//                             fontSize: 16.sp,
//                             color: Color(0xff0000000),
//                             fontWeight: FontWeight.w500,
//                             fontFamily: AppFont.poppins,
//                           ),
//                           hintText: "Enter Tax Name",
//                           hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
//                           color: AppColor.pinkButton,
//                           hintStyle: TextStyle(
//                             fontSize: 14.sp,
//                             color: Color(0xffADAFBB),
//                             fontWeight: FontWeight.w400,
//                             fontFamily: AppFont.poppins,
//                           ),
//                           boderRadius: 12.w,
//                           enableBorderColor: Color(0xffE7E7F6),
//                           borderWidth: 1.w,
//                           onChanged: (value) {
//                             _form.value.taxName = [value];
//                             _form.notifyListeners();
//                           },
//                         ),

//                         SizedBox(height: 20.h),

//                         ReusableTextField(
//                           isLabelExcluded: true,
//                           isRequired: true,
//                           excludedLabelText: "Rate(%)",
//                           excludedLabelStyle: TextStyle(
//                             fontSize: 16.sp,
//                             color: Color(0xff0000000),
//                             fontWeight: FontWeight.w500,
//                             fontFamily: AppFont.poppins,
//                           ),
//                           hintText: "Enter Rate",
//                           hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
//                           color: AppColor.pinkButton,
//                           hintStyle: TextStyle(
//                             fontSize: 14.sp,
//                             color: Color(0xffADAFBB),
//                             fontWeight: FontWeight.w400,
//                             fontFamily: AppFont.poppins,
//                           ),
//                           boderRadius: 12.w,
//                           enableBorderColor: Color(0xffE7E7F6),
//                           borderWidth: 1.w,
//                           onChanged: (value) {
//                             _form.value.taxRate = [value];
//                             _form.notifyListeners();
//                           },
//                           suffixIcon: Container(
//                             width: 60.w,
//                             decoration: BoxDecoration(color: Color(0xffD9D9D9), borderRadius: BorderRadiusDirectional.circular(8.w)),
//                             child: Icon(
//                               Icons.percent,
//                               color: Color(0xff8C8C8C),
//                               size: 14.sp,
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 20.h),
//                         ReusableText(
//                           text: "Tax Type",
//                           fontSize: ScreenUtil().setSp(16),
//                           fontFamily: AppFont.poppins,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         SizedBox(height: 10.h),
//                         PopOverDropDown(
//                           itemMenuWidth: 340.w,
//                           itemHeight: 55.h,
//                           borderDecoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.w),
//                             border: Border.all(
//                               width: 1.w,
//                               color: AppColor.pinkButton,
//                             ),
//                           ),
//                           suffixIcon: Icon(
//                             Icons.arrow_forward_ios,
//                             size: 16.sp,
//                             color: Color(0xffEE03C9),
//                           ),
//                           items: <String>['CGST', 'SGST', 'IGST', 'UTGST']
//                               .map((e) => PopOverMenuItem(
//                                     value: e,
//                                     title: e,
//                                   ))
//                               .toList(),
//                           selectedColor: AppColor.pinkButton,
//                           selectedTextColor: Colors.white,
//                           hintText: 'Select a Tax Type',
//                           value: _form.value.taxType != null && _form.value.taxType!.isNotEmpty ? _form.value.taxType![0] : '',
//                           hintTextStyle: TextStyle(color: Color(0xff747474), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
//                           onChange: (value) {
//                             _form.value.taxType = [value];
//                             _form.notifyListeners();
//                           },
//                         ),
//                         // Container(
//                         //   width: double.maxFinite,
//                         //   padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
//                         //   decoration: BoxDecoration(borderRadius: BorderRadius.circular(23.w), border: Border.all(color: Color(0xffCBCBCB), width: 1.w)),
//                         //   child: Column(
//                         //     children: [
//                         //       Row(
//                         //         children: [
//                         //           Expanded(
//                         //             flex: 5,
//                         //             child: ReusableCheckBox(
//                         //               itemPadding: EdgeInsets.zero,
//                         //               isRadio: true,
//                         //               value: _isRadio.value,
//                         //               onSelected: (value) {
//                         //                 _isRadio.value = value;
//                         //               },
//                         //               optionList: ['GST'],
//                         //               titleFontColor: Color(0xff252836),
//                         //               titleFontFamily: AppFont.poppins,
//                         //               titleFontSize: 16.sp,
//                         //               titleFontWeight: FontWeight.w500,
//                         //             ),
//                         //           ),
//                         //           Expanded(
//                         //             flex: 5,
//                         //             child: ReusableTextField(
//                         //               boderRadius: 10.w,
//                         //               enableBorderColor: Color(0xff000000).withValues(alpha: 0.3),
//                         //               borderWidth: 1.w,
//                         //               color: AppColor.pinkButton,
//                         //               hintText: "Enter (%)",
//                         //               hintStyle: TextStyle(color: Color(0xffADAFBB), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
//                         //             ),
//                         //           ),
//                         //         ],
//                         //       ),
//                         //       SizedBox(
//                         //         height: 10.h,
//                         //       ),
//                         //       Row(
//                         //         children: [
//                         //           Expanded(
//                         //             flex: 5,
//                         //             child: ReusableCheckBox(
//                         //               itemPadding: EdgeInsets.zero,
//                         //               isRadio: true,
//                         //               value: _isRadio.value,
//                         //               onSelected: (value) {
//                         //                 _isRadio.value = value;
//                         //               },
//                         //               optionList: ['VAT'],
//                         //               titleFontColor: Color(0xff252836),
//                         //               titleFontFamily: AppFont.poppins,
//                         //               titleFontSize: 16.sp,
//                         //               titleFontWeight: FontWeight.w500,
//                         //             ),
//                         //           ),
//                         //           Expanded(
//                         //             flex: 5,
//                         //             child: ReusableTextField(
//                         //               boderRadius: 10.w,
//                         //               enableBorderColor: Color(0xff000000).withValues(alpha: 0.3),
//                         //               borderWidth: 1.w,
//                         //               color: AppColor.pinkButton,
//                         //               hintText: "Amount(₹)",
//                         //               hintStyle: TextStyle(color: Color(0xffADAFBB), fontFamily: AppFont.poppins, fontSize: 14.sp, fontWeight: FontWeight.w400),
//                         //             ),
//                         //           ),
//                         //         ],
//                         //       )
//                         //     ],
//                         //   ),
//                         // ),
//                         // SizedBox(
//                         //   height: 20.h,
//                         // ),
//                         // Container(
//                         //   width: double.maxFinite,
//                         //   decoration: BoxDecoration(
//                         //     border: Border.all(color: Color(0xffCBCBCB)),
//                         //     borderRadius: BorderRadius.circular(12.w),
//                         //   ),
//                         //   child: Row(
//                         //     children: [
//                         //       Expanded(
//                         //         flex: 5,
//                         //         child: GestureDetector(
//                         //           onTap: () {
//                         //             _isIncluded.value = true;
//                         //             _isIncluded.notifyListeners();
//                         //           },
//                         //           child: Container(
//                         //             padding: EdgeInsets.symmetric(horizontal: 52.w, vertical: 12.h),
//                         //             width: double.maxFinite,
//                         //             decoration: BoxDecoration(
//                         //               color: _isIncluded.value == true ? AppColor.pinkButton : AppColor.white,
//                         //               borderRadius: BorderRadius.circular(12.w),
//                         //             ),
//                         //             child: ReusableText(
//                         //               text: "Include",
//                         //               fontSize: 16.sp,
//                         //               fontFamily: AppFont.poppins,
//                         //               fontWeight: FontWeight.w500,
//                         //               color: _isIncluded.value == true ? AppColor.white : AppColor.black,
//                         //             ),
//                         //           ),
//                         //         ),
//                         //       ),
//                         //       Expanded(
//                         //         flex: 5,
//                         //         child: GestureDetector(
//                         //           onTap: () {
//                         //             _isIncluded.value = false;
//                         //           },
//                         //           child: Container(
//                         //             padding: EdgeInsets.symmetric(horizontal: 52.w, vertical: 12.h),
//                         //             width: double.maxFinite,
//                         //             decoration: BoxDecoration(
//                         //               color: _isIncluded.value == false ? AppColor.pinkButton : AppColor.white,
//                         //               borderRadius: BorderRadius.circular(12.w),
//                         //             ),
//                         //             child: ReusableText(
//                         //               text: "Exclude",
//                         //               fontSize: 16.sp,
//                         //               fontFamily: AppFont.poppins,
//                         //               fontWeight: FontWeight.w500,
//                         //               color: _isIncluded.value == false ? AppColor.white : AppColor.black,
//                         //             ),
//                         //           ),
//                         //         ),
//                         //       ),
//                         //     ],
//                         //   ),
//                         // ),
//                         // SizedBox(
//                         //   height: 10.h,
//                         // ),
//                         // Row(
//                         //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         //   children: [
//                         //     GestureDetector(
//                         //       onTap: () {
//                         //         _incldedExample.value = true;
//                         //         _excludedExample.value = false;
//                         //         _excludedExample.notifyListeners();
//                         //         _incldedExample.notifyListeners();
//                         //       },
//                         //       child: ReusableText(
//                         //           textDecoration: TextDecoration.underline,
//                         //           text: "view example",
//                         //           fontSize: 10.sp,
//                         //           fontFamily: AppFont.poppins,
//                         //           fontWeight: FontWeight.w400,
//                         //           color: _incldedExample.value == true ? AppColor.pinkButton : Color(0xffADAFBB)),
//                         //     ),
//                         //     GestureDetector(
//                         //       onTap: () {
//                         //         _excludedExample.value = true;
//                         //         _incldedExample.value = false;
//                         //         _excludedExample.notifyListeners();
//                         //       },
//                         //       child: ReusableText(
//                         //         textDecoration: TextDecoration.underline,
//                         //         text: "view example",
//                         //         fontSize: 10.sp,
//                         //         fontFamily: AppFont.poppins,
//                         //         fontWeight: FontWeight.w400,
//                         //         color: _excludedExample.value == true ? AppColor.pinkButton : Color(0xffADAFBB),
//                         //       ),
//                         //     ),
//                         //   ],
//                         // ),

//                         // _incldedExample.value == true
//                         //     ? Container(
//                         //         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
//                         //         width: 162,
//                         //         decoration: BoxDecoration(color: Color(0xffffffff), boxShadow: [BoxShadow(color: Color.fromARGB(10, 0, 0, 0), blurRadius: 4, offset: Offset(4, 14))]),
//                         //         child: Column(
//                         //           children: [
//                         //             Row(
//                         //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //               children: [
//                         //                 ReusableText(text: "Shirt", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                 ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //               ],
//                         //             ),
//                         //             SizedBox(
//                         //               height: 20.h,
//                         //             ),
//                         //             Row(
//                         //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //               children: [
//                         //                 ReusableText(text: "jeans", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                 ReusableText(text: "₹100", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //               ],
//                         //             ),
//                         //             SizedBox(
//                         //               height: 10.h,
//                         //             ),
//                         //             Divider(
//                         //               color: Color(0xff000000).withValues(alpha: 0.5),
//                         //             ),
//                         //             Row(
//                         //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //               children: [
//                         //                 ReusableText(text: "Total", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                 ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //               ],
//                         //             ),
//                         //             SizedBox(
//                         //               height: 20.h,
//                         //             ),
//                         //             Row(
//                         //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //               children: [
//                         //                 ReusableText(text: "Vat(%)", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                 ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //               ],
//                         //             ),
//                         //             SizedBox(
//                         //               height: 10.h,
//                         //             ),
//                         //             Divider(
//                         //               color: Color(0xff000000).withValues(alpha: 0.5),
//                         //             ),
//                         //             Row(
//                         //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //               children: [
//                         //                 ReusableText(text: "Total", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                 ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //               ],
//                         //             ),
//                         //             SizedBox(
//                         //               height: 10.h,
//                         //             ),
//                         //             ReusableText(text: "Close", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: Color(0xffADAFBB)),
//                         //           ],
//                         //         ),
//                         //       )
//                         //     : _excludedExample.value == true
//                         //         ? Align(
//                         //             alignment: AlignmentDirectional.centerEnd,
//                         //             child: Container(
//                         //               padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
//                         //               width: 162,
//                         //               decoration:
//                         //                   BoxDecoration(color: Color(0xffffffff), boxShadow: [BoxShadow(color: Color.fromARGB(10, 0, 0, 0), blurRadius: 4, offset: Offset(4, 14))]),
//                         //               child: Column(
//                         //                 children: [
//                         //                   Row(
//                         //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       ReusableText(text: "Shirt", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                       ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                     ],
//                         //                   ),
//                         //                   SizedBox(
//                         //                     height: 20.h,
//                         //                   ),
//                         //                   Row(
//                         //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       ReusableText(text: "jeans", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                       ReusableText(text: "₹100", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                     ],
//                         //                   ),
//                         //                   SizedBox(
//                         //                     height: 10.h,
//                         //                   ),
//                         //                   Divider(
//                         //                     color: Color(0xff000000).withValues(alpha: 0.5),
//                         //                   ),
//                         //                   Row(
//                         //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       ReusableText(text: "Total", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                       ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                     ],
//                         //                   ),
//                         //                   SizedBox(
//                         //                     height: 20.h,
//                         //                   ),
//                         //                   Row(
//                         //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       ReusableText(text: "Vat(%)", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                       ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                     ],
//                         //                   ),
//                         //                   SizedBox(
//                         //                     height: 20.h,
//                         //                   ),
//                         //                   Row(
//                         //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       ReusableText(text: "Discount(%)", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                       ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                     ],
//                         //                   ),
//                         //                   SizedBox(
//                         //                     height: 10.h,
//                         //                   ),
//                         //                   Divider(
//                         //                     color: Color(0xff000000).withValues(alpha: 0.5),
//                         //                   ),
//                         //                   Row(
//                         //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       ReusableText(text: "Total", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                       ReusableText(text: "₹200", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: AppColor.black),
//                         //                     ],
//                         //                   ),
//                         //                   SizedBox(
//                         //                     height: 10.h,
//                         //                   ),
//                         //                   ReusableText(text: "Close", fontSize: 12.sp, fontFamily: AppFont.poppins, fontWeight: FontWeight.w400, color: Color(0xffADAFBB)),
//                         //                 ],
//                         //               ),
//                         //             ),
//                         //           )
//                         //         :
//                         //          SizedBox.shrink(),

//                         // SizedBox(
//                         //   height: 35.h,
//                         // ),
//                         // Container(
//                         //   width: double.maxFinite,
//                         //   child: Row(
//                         //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         //     children: [
//                         //       ReusableText(
//                         //           maxLines: 2,
//                         //           text: "If any technical issue you \ncan on/off the tab ",
//                         //           fontSize: 16.sp,
//                         //           fontFamily: AppFont.poppins,
//                         //           fontWeight: FontWeight.w400,
//                         //           color: AppColor.black),
//                         //       SizedBox(
//                         //         width: 27.h,
//                         //       ),
//                         //       AnimatedSwitch(),
//                         //     ],
//                         //   ),
//                         // ),
//                         SizedBox(height: ScreenUtil().setHeight(30)),
//                         Center(
//                           child: ReusableButton(
//                             borderRadius: ScreenUtil().setWidth(15),
//                             width: ScreenUtil().setWidth(150),
//                             isBoxDecoration: true,
//                             onPressed: () {
//                               // print("Form --> ${_form.value.toJson()}");
//                               BlocProvider.of<TaxCouponsBloc>(context).add(
//                                 AddTaxEvent(taxRequestModel: _form.value),
//                               );
//                             },
//                             isLoading: state is TaxCouponLoadingState,
//                             text: "save",
//                             style: TextStyle(fontFamily: AppFont.poppins, fontSize: ScreenUtil().setSp(16), fontWeight: FontWeight.w700),
//                           ),
//                         ),
//                       ]),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           )),
//     );
//   }
// }
