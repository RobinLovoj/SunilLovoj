// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_separator/reusable_separator.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_roll_step.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';

class AddFabricRollsStepperPage extends HookWidget with ValidationMixin {
  final int index;
  const AddFabricRollsStepperPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final _lengthController = useTextEditingController();
    final _rackController = useTextEditingController();
    var _stockLocation = useState<String>('In Shop');
    var _warehouseLocation = useState<String>('Delhi');
    var _mtr = useState<String>('mtr');
    var _form = useListenable(addFabricForm);

    useEffect(() {
      Future.microtask(() {
        if (_form.value.rollInfo != null && _form.value.rollInfo!.length > index) {
          _lengthController.text = _form.value.rollInfo?[index].rollLength ?? '';
          _rackController.text =
              _form.value.rollInfo?[index].racknumber ?? 'R${(_form.value.rollInfo?.length ?? 0) + 1}';
          _stockLocation.value = _form.value.rollInfo?[index].stockLocation ?? 'In Shop';
          _warehouseLocation.value = _form.value.rollInfo?[index].warehouse_location ?? 'Delhi';
          _mtr.value = _form.value.rollInfo?[index].unit ?? 'mtr';
        }
      });
      return () {};
    }, const []);
    return Container(
      width: double.maxFinite,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 6,
                child: Container(
                  child: ReusableText(
                    text: "Fabric Roll Length(mtr)",
                    maxLines: 2,
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 4,
                child: Container(
                  child: ReusableText(
                    text: "Mtr/Yard",
                    maxLines: 1,
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  if (index > 0) {
                    _form.value.rollInfo?.removeAt(index);
                    _form.notifyListeners();
                  } else {
                    ReusableSnackbar(message: "Minimum One Roll Details Required", isDefault: false, isError: true)
                        .showSnackMessage();
                  }
                },
                splashColor: Colors.grey[300],
                borderRadius: BorderRadius.circular(100),
                child: Ink(
                  child: Icon(
                    AntDesign.closecircle,
                    color: AppColor.pinkButton,
                    size: 18.sp,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 6,
                child: ReusableTextField(
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      _form.value.rollInfo?[index].rollLength = value;
                      _form.value.rollInfo?[index].rollIdentity = "${_form.value.fabDashNumber}R${index}";
                      _form.value.rollInfo?[index].stockLocation = _stockLocation.value;
                      _form.value.rollInfo?[index].warehouse_location = _warehouseLocation.value;
                      _form.value.rollInfo?[index].unit = _mtr.value;
                      _form.notifyListeners();
                    }
                  },
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                  ),
                  controller: _lengthController,
                  hintText: "Enter Fabric Length",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  validator: (p0) => isEmptyText(text: p0),
                  maxLine: 1,
                  validationType: TextFormFieldInputValidationType.Number,
                  isLabelExcluded: false,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.r,
                  enableBorderColor: Color(0xff000000).withValues(alpha: 0.5),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                flex: 4,
                child: PopOverDropDown(
                  height: 47.h,
                  itemHeight: 54.h,
                  itemMenuWidth: 140.w,
                  hintText: 'Mtr',
                  hintTextStyle: TextStyle(
                    fontSize: 10.sp,
                    color: Color(0xff000000).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  items: <String>["mtr", "yard"]
                      .map((e) => PopOverMenuItem(
                            value: e.toTitleCase(),
                            title: e.toTitleCase(),
                          ))
                      .toList(),
                  selectedColor: AppColor.pinkButton,
                  selectedTextColor: Colors.white,
                  borderDecoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xff000000).withValues(alpha: 0.5),
                      ),
                      borderRadius: BorderRadius.circular(12.r)),
                  value: _mtr.value.toTitleCase(),
                  onChange: (value) {
                    _mtr.value = value.toLowerCase();
                    _mtr.notifyListeners();
                    if (value.isNotEmpty) {
                      _form.value.rollInfo?[index].stockLocation = _stockLocation.value;
                      _form.value.rollInfo?[index].warehouse_location = _warehouseLocation.value;
                      _form.value.rollInfo?[index].unit = value.toLowerCase();
                      _form.value.rollInfo?[index].rollIdentity = "${_form.value.fabDashNumber}R${index}";
                      _form.notifyListeners();
                    }
                  },
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  child: ReusableText(
                    text: "Warehouse Location",
                    maxLines: 2,
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: Container(
                  child: ReusableText(
                    text: "Rack Number",
                    maxLines: 2,
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: AppFont.poppins,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff000000),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: PopOverDropDown(
                  itemMenuBackgroundColor: Color(0xffffffff),
                  height: 47.h,
                  itemHeight: 54.h,
                  itemMenuWidth: 130.w,
                  hintText: 'Location',
                  hintTextStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff747474),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  borderDecoration: BoxDecoration(
                    border: Border.all(
                      color: Color(0xff000000).withValues(alpha: 0.5),
                    ),
                    borderRadius: BorderRadiusDirectional.circular(12.r),
                  ),
                  items: wareHouseLocations.map((e) => PopOverMenuItem(value: e, title: e)).toList(),
                  selectedColor: AppColor.pinkButton,
                  selectedTextColor: Colors.white,
                  value: _stockLocation.value,
                  onChange: (value) {
                    _stockLocation.value = value;
                    _stockLocation.notifyListeners();
                    if (value.isNotEmpty) {
                      _form.value.rollInfo?[index].stockLocation = value;
                      _form.value.rollInfo?[index].warehouse_location = _warehouseLocation.value;
                      _form.value.rollInfo?[index].unit = _mtr.value;
                      _form.value.rollInfo?[index].rollIdentity = "${_form.value.fabDashNumber}R${index}";
                      _form.notifyListeners();
                    }
                  },
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: ReusableTextField(
                  onChanged: (value) {
                    if (value.isNotEmpty && _form.value.rollInfo?.where((e) => e.racknumber != value).length != 0) {
                      _form.value.rollInfo?[index].racknumber = value;
                      _form.value.rollInfo?[index].rollIdentity = "${_form.value.fabDashNumber}R${index}";
                      _form.value.rollInfo?[index].stockLocation = _stockLocation.value;
                      _form.value.rollInfo?[index].warehouse_location = _warehouseLocation.value;
                      _form.value.rollInfo?[index].unit = _mtr.value;
                      _form.notifyListeners();
                    }
                  },
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                  ),
                  controller: _rackController,
                  hintText: "Enter Rack Number",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  validator: (p0) {
                    if (p0?.isEmpty ?? false) {
                      return "Field can't be empty";
                    } else if (_form.value.rollInfo
                            ?.where((e) => e.racknumber.toString().trim() != p0.toString().trim())
                            .length !=
                        0) {
                      return "Rack Number Already Exist";
                    } else {
                      return null;
                    }
                  },
                  maxLine: 1,
                  isLabelExcluded: false,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.r,
                  enableBorderColor: Color(0xff000000).withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          // SizedBox(
          //   height: _stockLocation.value == 'Warehouse' ? 15.h : 0,
          // ),
          // _stockLocation.value == 'Warehouse'
          //     ? SizedBox(
          //         width: double.maxFinite,
          //         child: ReusableText(
          //           text: "Warehouse Location",
          //           maxLines: 2,
          //           textStyle: TextStyle(
          //             fontSize: 14.sp,
          //             fontFamily: AppFont.poppins,
          //             fontWeight: FontWeight.w500,
          //             color: Color(0xff000000),
          //           ),
          //         ),
          //       )
          //     : SizedBox.shrink(),
          // SizedBox(
          //   height: _stockLocation.value == 'Warehouse' ? 10.h : 0,
          // ),
          // _stockLocation.value == 'Warehouse'
          //     ? PopOverDropDown(
          //         itemMenuBackgroundColor: Color(0xffffffff),
          //         height: 47.h,
          //         itemHeight: 54.h,
          //         // itemMenuWidth: 130.w,
          //         hintText: 'Warehouse Location',
          //         hintTextStyle: TextStyle(
          //           fontSize: 14.sp,
          //           color: Color(0xff747474),
          //           fontWeight: FontWeight.w400,
          //           fontFamily: AppFont.poppins,
          //         ),
          //         borderDecoration: BoxDecoration(
          //           border: Border.all(
          //             color: Color(0xff000000).withValues(alpha: 0.5),
          //           ),
          //           borderRadius: BorderRadiusDirectional.circular(12.r),
          //         ),
          //         items: wareHouseLocations.map((e) => PopOverMenuItem(value: e, title: e)).toList(),
          //         selectedColor: AppColor.pinkButton,
          //         selectedTextColor: Colors.white,
          //         value: _warehouseLocation.value,
          //         onChange: (value) {
          //           _warehouseLocation.value = value;
          //           _warehouseLocation.notifyListeners();
          //           if (value.isNotEmpty) {
          //             _form.value.rollInfo?[index].stockLocation = _stockLocation.value;
          //             _form.value.rollInfo?[index].warehouse_location = value;
          //             _form.value.rollInfo?[index].unit = _mtr.value;
          //             _form.value.rollInfo?[index].rollIdentity = "${_form.value.fabDashNumber}R${index}";
          //             _form.notifyListeners();
          //           }
          //         },
          //       )
          //     : SizedBox.shrink(),
          SizedBox(
            height: 15.h,
          ),
          ReusableSeperator(color: Colors.grey),
          SizedBox(
            height: 27.h,
          ),
        ],
      ),
    );
  }
}
