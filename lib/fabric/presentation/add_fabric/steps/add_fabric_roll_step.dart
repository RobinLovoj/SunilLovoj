// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_rolls_stepper_page.dart.dart';

List<String> wareHouseLocations = ['In shop', 'Delhi', 'Noida', 'Greater Noida'];

class AddFabricRollStep extends HookWidget with ValidationMixin {
  AddFabricRollStep({super.key});

  @override
  Widget build(BuildContext context) {
    final _discountController = useTextEditingController(text: '0');
    final _hsnsacController = useTextEditingController();
    final _fabricPriceController = useTextEditingController();
    var _form = useListenable(addFabricForm);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_form.value.fabricDiscount == null) _form.value.fabricDiscount = '0';
        if (_form.value.perMeterPrice == null) _form.value.perMeterPrice = '0';

        _discountController.text = _form.value.fabricDiscount ?? '0';
        _fabricPriceController.text = _form.value.perMeterPrice ?? '';

        if (_form.value.rollInfo?.length == 0 || _form.value.rollInfo == null) {
          _form.value.rollInfo = [
            RollInfo(
              racknumber: 'R1',
              stockLocation: 'In Shop',
              warehouse_location: 'Delhi',
              unit: 'mtr',
            )
          ];
          _form.notifyListeners();
        }
      });

      return () {};
    }, []);

    return Container(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ReusableTextField(
            controller: _fabricPriceController,
            onChanged: (value) {
              _form.value.perMeterPrice = value;
              _form.notifyListeners();
            },
            hintText: "Enter Fabric Price",
            hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
            validator: (p0) => isEmptyText(text: p0),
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
            border: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1.w,
                  color: Color(0xffE7E7F6),
                ),
                borderRadius: BorderRadius.circular(12.w)),
            excludedLabelText: "Fabric Price (per mtr)",
          ),
          SizedBox(
            height: 12.h,
          ),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: ReusableTextField(
                  controller: _discountController,
                  onChanged: (value) {
                    _form.value.fabricDiscount = value;
                    _form.notifyListeners();
                  },
                  inputType: TextInputType.number,
                  excludedLabelText: "Fabric Discount(₹ or %)",
                  hintText: "Discount in (₹ or %)",
                  excludedlabelLines: 2,
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  validator: (p0) => isEmptyText(text: p0),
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
                  enableBorderColor: Color(0xff000000).withValues(alpha: 0.5),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 2,
                child: ReusableTextField(
                  controller: _hsnsacController,
                  onChanged: (value) {
                    _form.value.hsnsac = value;
                    _form.notifyListeners();
                  },
                  excludedLabelText: "HSN/SAC Code",
                  hintText: "HSN/SAC Code",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  validator: (p0) => isEmptyText(text: p0),
                  maxLine: 1,
                  isLabelExcluded: true,
                  excludedlabelLines: 2,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  enableBorderColor: Color(0xff000000).withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          ListView.builder(
            itemCount: (_form.value.rollInfo?.length ?? 0),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(top: 10.h),
                child: AddFabricRollsStepperPage(
                  index: index,
                ),
              );
            },
          ),
          SizedBox(
            height: 30.w,
          ),
          ReusableButton(
            isBoxDecoration: false,
            hight: 43.h,
            width: 166.w,
            elevation: WidgetStatePropertyAll(0),
            shadowColor: WidgetStatePropertyAll(Colors.transparent),
            onPressed: () async {
              for (RollInfo item in _form.value.rollInfo ?? []) {
                debugPrint("Fabric Roll ${item.toJson()}");
              }
              if (_form.value.rollInfo != null &&
                  _form.value.rollInfo!.every(
                    (e) =>
                        e.rollLength != null &&
                        e.rollLength!.isNotEmpty &&
                        e.racknumber != null &&
                        e.racknumber!.isNotEmpty,
                  )) {
                _form.value.rollInfo?.add(
                  RollInfo(
                    racknumber: 'R${(_form.value.rollInfo?.length ?? 0) + 1}',
                  ),
                );
                _form.notifyListeners();
              } else {
                ReusableSnackbar(message: 'Please fill fabric roll length', isDefault: false, isError: true)
                    .showSnackMessage();
              }
            },
            prefixIcon: Icon(
              Icons.add,
              color: Colors.white,
              size: 24.sp,
            ),
            text: " Add More",
            style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
