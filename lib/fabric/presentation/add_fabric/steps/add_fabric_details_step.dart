// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/mock_data/mock_data.dart';
import 'package:lovoj/fabric/model/add_fabric_model.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';

class AddFabricDetailsStep extends HookWidget with ValidationMixin {
  AddFabricDetailsStep({super.key});

  @override
  Widget build(BuildContext context) {
    var showOtherBrandTextField = useState<bool>(false);
    var showOtherTypeTextField = useState<bool>(false);
    var showOtherPatternTextField = useState<bool>(false);
    var showOtherMaterialTextField = useState<bool>(false);
    var _dropdownList = useState<List<GettingFabItem>>([]);
    final otherBrandController = useTextEditingController();
    final otherPatternController = useTextEditingController();
    final othertypeController = useTextEditingController();
    final otherMaterialController = useTextEditingController();
    var _selectedCategory = useState<String>("");
    var _selectedCompo = useState<String>("");
    var _selectedSubCompo = useState<String>("");
    var _form = useListenable(addFabricForm);
    // final tablet = useListenable(isTablet);

    List<String>? returnAddFabricList(index, List<GettingFabItem> fabItems) {
      List<GettingFabItem> tempList = [];
      if (_selectedCategory.value.isNotEmpty) {
        tempList.addAll(fabItems.where((e) => e.fabricCategory == _selectedCategory.value));
      }

      switch (index) {
        case 0:
          return fabItems.map((e) => e.fabricCategory.toString()).toList();
        case 1:
          List<String> brands = [];
          for (var items in tempList) {
            brands.addAll(items.fabricBrand?.map((e) => e.toString()) as Iterable<String>);
          }
          brands.add("Other");
          return brands;

        case 2:
          List<String> color = [];
          for (var items in tempList) {
            color.addAll(items.fabricColor?.map((e) => e.toString()) as Iterable<String>);
          }
          return color;
        case 3:
          List<String> gsm = [];
          for (var items in tempList) {
            gsm.addAll(items.fabricGsm?.map((e) => e.toString()) as Iterable<String>);
          }
          return gsm;

        case 4:
          List<String> subcat = [];

          for (var items in tempList) {
            subcat.addAll(items.fabricSubCategory?.map((e) => e.toString()) as Iterable<String>);
          }

          return subcat;
        case 5:
          List<String> material = [];
          for (var items in tempList) {
            material.addAll(items.fabricMaterial?.map((e) => e.toString()) as Iterable<String>);
          }
          material.add("Other");
          return material;

        case 6:
          List<String> pattern = [];
          for (var items in tempList) {
            pattern.addAll(items.fabricPattern?.map((e) => e.toString()) as Iterable<String>);
          }
          pattern.add("Other");
          return pattern;
        case 7:
          List<String> types = [];
          for (var items in tempList) {
            types.addAll(items.fabricTypes?.map((e) => e.toString()) as Iterable<String>);
          }
          types.add("Other");
          return types;
        case 8:
          List<String> cahr = [];
          for (var items in tempList) {
            cahr.addAll(items.fabricCharacteristics?.map((e) => e.toString()) as Iterable<String>);
          }
          return cahr;
        case 9:
          List<String> season = [];
          for (var items in tempList) {
            season.addAll(items.fabricSeason?.map((e) => e.toString()) as Iterable<String>);
          }
          return season;

        default:
          return [];
      }
    }

    List<String>? returnCompositionList(index, List<Fabricomposition> compoItems) {
      List<Fabricomposition> tempList = [];
      if (_selectedCompo.value.isNotEmpty) {
        tempList.addAll(compoItems.where((e) => e.fabriComposition.contains(_selectedCompo.value)));
      }
      switch (index) {
        case 0:
          return compoItems.map((e) => e.fabriComposition.toString()).toList();
        case 1:
          return tempList[0].subFabric;
        default:
          return [];
      }
    }

    final _fabDiscriptionController = useTextEditingController();

    useEffect(() {
      Future.microtask(() {
        BlocProvider.of<AddFabricBloc>(context).add(GetFabricEvent());
      });
      return () {};
    }, const []);

    return BlocConsumer<AddFabricBloc, GetFabricState>(
      listener: (context, state) {
        if (state is GetFabricDropDownState &&
            state.dropdowns.gettingFabItem != null &&
            state.dropdowns.gettingFabItem!.isNotEmpty) {
          _dropdownList.value = state.dropdowns.gettingFabItem ?? [];
          _dropdownList.notifyListeners();
          otherPatternController.text = _form.value.otherPattern ?? '';
          otherBrandController.text = _form.value.otherBrand ?? '';
          othertypeController.text = _form.value.otherFabricType ?? '';
          otherMaterialController.text = _form.value.otherMaterial ?? '';
          _fabDiscriptionController.text = _form.value.fabDescription ?? '';
          _selectedCategory.value = _form.value.fabricCategory ?? '';
          _selectedCompo.value = _form.value.fabricComposition ?? '';
        }
      },
      builder: (context, state) => state is GetFabricLoading
          ? Center(
              child: CircularProgressIndicator(
                color: AppColor.pinkButton,
              ),
            )
          : Container(
              width: double.maxFinite,
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Sub Category",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Sub Category',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(4, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricSubCategory ?? '',
                          onChange: (value) {
                            _form.value.fabricSubCategory = value;
                            _form.notifyListeners();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Color",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Color',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(2, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricColor ?? '',
                          onChange: (value) {
                            _form.value.fabricColor = value;
                            _form.notifyListeners();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Pattern",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Pattern',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(6, _dropdownList.value)
                                  ?.map((e) => PopOverMenuItem(
                                        value: e,
                                        title: e,
                                      ))
                                  .toList() ??
                              [],
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricPattern ?? '',
                          onChange: (value) {
                            if (value == 'Other') {
                              showOtherPatternTextField.value = true;
                            } else {
                              _form.value.fabricPattern = value;
                              _form.notifyListeners();

                              showOtherPatternTextField.value = false;
                            }
                          },
                        ),
                        Visibility(
                            visible: showOtherPatternTextField.value,
                            child: Padding(
                              padding: EdgeInsets.only(top: 20),
                              child: ReusableTextField(
                                controller: otherPatternController,
                                onChanged: (value) {
                                  _form.value.fabricPattern = value;
                                  _form.notifyListeners();
                                },
                                hintText: "Enter Other Fabric Pattern",
                                hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                                validator: (p0) => isEmptyText(text: p0),
                                maxLine: 1,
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
                              ),
                            )),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Characteristics",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Characteristics',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(8, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricCharacteristics ?? '',
                          onChange: (value) {
                            _form.value.fabricCharacteristics = value;
                            _form.notifyListeners();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Season",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Season',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(9, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricSeason ?? '',
                          onChange: (value) {
                            _form.value.fabricSeason = value;
                            _form.notifyListeners();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Brand",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Brand',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(1, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricBrand ?? '',
                          onChange: (value) {
                            if (value == 'Other') {
                              showOtherBrandTextField.value = true;
                            } else {
                              _form.value.fabricBrand = value;
                              _form.notifyListeners();

                              showOtherBrandTextField.value = false;
                            }
                          },
                        ),
                        Visibility(
                            visible: showOtherBrandTextField.value,
                            child: Padding(
                              padding: EdgeInsets.only(top: 20),
                              child: ReusableTextField(
                                controller: otherBrandController,
                                onChanged: (value) {
                                  _form.value.fabricBrand = value;
                                  _form.notifyListeners();
                                },
                                hintText: "Enter Fabric Brand",
                                hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                                validator: (p0) => isEmptyText(text: p0),
                                maxLine: 1,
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
                              ),
                            )),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Materials",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Materials',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(5, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricMaterial ?? '',
                          onChange: (value) {
                            if (value == 'Other') {
                              showOtherMaterialTextField.value = true;
                            } else {
                              _form.value.fabricMaterial = value;
                              _form.notifyListeners();

                              showOtherMaterialTextField.value = false;
                            }
                          },
                        ),
                        Visibility(
                            visible: showOtherMaterialTextField.value,
                            child: Padding(
                              padding: EdgeInsets.only(top: 20),
                              child: ReusableTextField(
                                controller: otherMaterialController,
                                onChanged: (value) {
                                  _form.value.fabricMaterial = value;
                                  _form.notifyListeners();
                                },
                                hintText: "Enter Fabric Materials",
                                hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                                validator: (p0) => isEmptyText(text: p0),
                                maxLine: 1,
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
                              ),
                            )),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Fabric Type",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Fabric Type',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(7, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricType ?? '',
                          onChange: (value) {
                            if (value == 'Other') {
                              showOtherTypeTextField.value = true;
                            } else {
                              _form.value.fabricType = value;
                              _form.notifyListeners();

                              showOtherTypeTextField.value = false;
                            }
                          },
                        ),
                        Visibility(
                            visible: showOtherTypeTextField.value,
                            child: Padding(
                              padding: EdgeInsets.only(top: 20),
                              child: ReusableTextField(
                                controller: othertypeController,
                                onChanged: (value) {
                                  _form.value.fabricType = value;
                                  _form.notifyListeners();
                                },
                                hintText: "Enter Fabric Type",
                                hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                                validator: (p0) => isEmptyText(text: p0),
                                maxLine: 1,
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
                              ),
                            )),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Gsm",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Gsm',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnAddFabricList(3, _dropdownList.value)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricGsm ?? '',
                          onChange: (value) {
                            _form.value.fabricGsm = value;
                            _form.notifyListeners();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Composition",
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        PopOverDropDown(
                          itemMenuBackgroundColor: Color(0xffffffff),
                          height: 50.h,
                          itemHeight: 54.h,
                          itemMenuWidth: 340.w,
                          hintText: 'Select Composition',
                          hintTextStyle: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xff747474),
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          borderDecoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                            borderRadius: BorderRadiusDirectional.circular(12.w),
                          ),
                          items: returnCompositionList(0, compositionList)!
                              .map((e) => PopOverMenuItem(
                                    value: e,
                                    title: e,
                                  ))
                              .toList(),
                          selectedColor: AppColor.pinkButton,
                          selectedTextColor: Colors.white,
                          value: _form.value.fabricComposition ?? '',
                          onChange: (value) {
                            _selectedCompo.value = value;
                            _selectedCompo.notifyListeners();
                            _form.value.fabricComposition = value;
                            _form.notifyListeners();
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    _selectedCompo.value.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: _selectedCompo.value,
                                textStyle: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                              SizedBox(
                                height: 12.h,
                              ),
                              PopOverDropDown(
                                itemMenuBackgroundColor: Color(0xffffffff),
                                height: 50.h,
                                itemHeight: 54.h,
                                itemMenuWidth: 340.w,
                                hintText: 'Select ${_selectedCompo.value}',
                                hintTextStyle: TextStyle(
                                  fontSize: 14.sp,
                                  color: Color(0xff747474),
                                  fontWeight: FontWeight.w400,
                                  fontFamily: AppFont.poppins,
                                ),
                                borderDecoration: BoxDecoration(
                                  border: Border.all(color: Color(0xffE7e7e7), width: 1.w),
                                  borderRadius: BorderRadiusDirectional.circular(12.w),
                                ),
                                items: returnCompositionList(1, compositionList)!
                                    .map((e) => PopOverMenuItem(
                                          value: e,
                                          title: e,
                                        ))
                                    .toList(),
                                selectedColor: AppColor.pinkButton,
                                selectedTextColor: Colors.white,
                                value: _selectedSubCompo.value,
                                onChange: (value) {
                                  _selectedSubCompo.value = value;
                                  _selectedSubCompo.notifyListeners();
                                },
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                    SizedBox(
                      height: 20.h,
                    ),
                    ReusableTextField(
                      controller: _fabDiscriptionController,
                      onChanged: (value) {
                        _form.value.fabDescription = value;
                        _form.notifyListeners();
                      },
                      hintText: "Type here",
                      hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                      validator: (p0) => isEmptyText(text: p0),
                      maxLine: 4,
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
                      excludedLabelText: "Description",
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
