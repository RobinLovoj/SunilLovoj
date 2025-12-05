// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';

class FabricLoadORAdd extends HookWidget {
  const FabricLoadORAdd({super.key});

  @override
  Widget build(BuildContext context) {
    var _form = useListenable(addFabricForm);
    final _queryController = useTextEditingController();
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Fabric Setting",
          fontSize: 18.sp,
          fontFamily: AppFont.roboto,
          fontWeight: FontWeight.w400,
          color: Color(0xff000000),
        ),
        leading: ReusablebackButton(),
      ),
      body: SafeArea(
          child: BlocConsumer<AddFabricBloc, GetFabricState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: Column(
              children: [
                ReusableTextField(
                  controller: _queryController,
                  hintText: "Enter Fabric Dash Number",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  maxLine: 1,
                  isLabelExcluded: true,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  enableBorderColor: Color(0xffE7E7F6),
                  borderWidth: 1.w,
                  excludedLabelText: "Enter Fabric Dash Number",
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableButton(
                  text: 'Validate & Autofill Data',
                  fontSize: 16.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w700,
                  isLoading: state is GetFabricDetailsLoading,
                  borderSideColor: AppColor.pinkButton,
                  buttonBackgroundColor: Colors.white,
                  textColor: AppColor.pinkButton,
                  onPressed: () {
                    if (_queryController.text.trim().isNotEmpty) {
                      BlocProvider.of<AddFabricBloc>(context).add(GetFabricDetailsEvent(
                        fabDashNumber: _queryController.text,
                        storenumber: '',
                        callBack: (data) {
                          if (data.fabrics != null && data.fabrics!.isNotEmpty) {
                            if (data.fabrics![0].storeId != context.read<GlobalDataCubit>().loginModel!.user!.storeId) {
                              _form.value = AddFabricRequestModal(
                                fabDashNumber:
                                    "${data.fabrics![0].fabDashNumber}${context.read<GlobalDataCubit>().storeNumber}",
                                fabDescription: data.fabrics![0].fabDescription,
                                fabImage: data.fabrics![0].fabImage,
                                fabName: data.fabrics![0].fabName,
                                fabNumber:
                                    "${data.fabrics![0].fabDashNumber?.replaceAll('${data.fabrics![0].storeNumber}', '')}${context.read<GlobalDataCubit>().storeNumber}",
                                fabricBrand: data.fabrics![0].fabricBrand?.firstOrNull,
                                fabricCategory: data.fabrics![0].fabricCategory?.firstOrNull,
                                fabricCharacteristics: data.fabrics![0].fabricCharacteristics?.firstOrNull,
                                fabricColor: data.fabrics![0].fabricColor?.firstOrNull,
                                fabricDiscount: data.fabrics![0].fabricDiscount != null
                                    ? data.fabrics![0].fabricDiscount.toString()
                                    : null,
                                fabricMaterial: data.fabrics![0].fabricMaterial?.firstOrNull,
                                fabricPattern: data.fabrics![0].fabricPattern?.firstOrNull,
                                perMeterPrice: data.fabrics![0].perMeterPrice != null
                                    ? data.fabrics![0].perMeterPrice.toString()
                                    : null,
                                fabricGsm: data.fabrics![0].fabricGsm?.firstOrNull,
                                fabricSeason: data.fabrics![0].fabricSeason?.firstOrNull,
                                fabricSubCategory: data.fabrics![0].fabricSubCategory?.firstOrNull,
                                fabricSupplierContact: data.fabrics![0].fabricSupplierContact,
                                fabricType: data.fabrics![0].fabricType?.firstOrNull,
                                mobileNumber: data.fabrics![0].fabricSupplierContact,
                                glossy: data.fabrics![0].glossy,
                                rollDiscount: data.fabrics![0].fabricDiscount != null
                                    ? data.fabrics![0].fabricDiscount.toString()
                                    : null,
                                tilex: data.fabrics![0].tilex != null ? data.fabrics![0].tilex.toString() : null,
                                tiley: data.fabrics![0].tiley != null ? data.fabrics![0].tiley.toString() : null,
                                rotation:
                                    data.fabrics![0].rotation != null ? data.fabrics![0].rotation.toString() : null,
                                isCopy: true,
                                rollInfo: [
                                  RollInfo(
                                    rollLength: '100',
                                    racknumber: 'R1',
                                    rollIdentity: "${data.fabrics![0].fabDashNumber}R1",
                                    stockLocation: 'In Shop',
                                    warehouse_location: 'Delhi',
                                    unit: 'mtr',
                                  )
                                ],
                              );

                              _form.notifyListeners();
                              GoRouter.maybeOf(context)?.push(AppRouteName.addFabricPageRouteName);
                            } else {
                              ReusableSnackbar(
                                message:
                                    "${_queryController.text.toUpperCase()} is Your Own Fabric. You can not register same fabric twice.",
                                isDefault: false,
                                isError: true,
                              ).showSnackMessage();
                            }
                          } else {
                            ReusableSnackbar(
                              message: "Fabric is not available with this Dash Number",
                              isDefault: false,
                              isError: true,
                            ).showSnackMessage();
                          }
                        },
                      ));
                    }
                  },
                ),
                SizedBox(
                  height: 50.h,
                ),
                ReusableText(
                  text: "OR",
                  textStyle: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                ),
                SizedBox(
                  height: 40.h,
                ),
                ReusableButton(
                  text: 'Add Your Own Fabric',
                  fontSize: 16.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w700,
                  onPressed: () {
                    _form.value = AddFabricRequestModal();
                    _form.notifyListeners();
                    GoRouter.maybeOf(context)?.push(AppRouteName.addFabricPageRouteName);
                  },
                )
              ],
            ),
          );
        },
      )),
    );
  }
}
