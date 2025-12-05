// ignore_for_file: public_member_api_docs, sort_constructors_first, invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ReusableCheckBox extends HookWidget {
  ReusableCheckBox({
    required this.optionList,
    this.value = '',
    this.onTap,
    this.multiValues,
    this.isRadio = false,
    this.isMultiCheckBox = false,
    this.onSelected,
    this.onMultiSelect,
    this.leadingSpace,
    this.titleFontWeight,
    this.titleFontSize,
    this.titleFontFamily,
    this.titleFontColor,
    this.itemPadding,
    this.isTap = false,
    this.checkBoxScale,
    this.checkTileHeight,
  }) : assert(((checkBoxScale ?? 1) >= 0 && (checkBoxScale ?? 1) <= 5), "checkBox Scale can be between 0 and 5 only");
  final List<String> optionList;
  final String? value;
  final VoidCallback? onTap;
  final List<String>? multiValues;
  final bool isRadio;
  final bool isMultiCheckBox;
  final Function(String value)? onSelected;
  final Function(List<String> values)? onMultiSelect;
  final double? leadingSpace;
  final FontWeight? titleFontWeight;
  final double? titleFontSize;
  final String? titleFontFamily;
  final Color? titleFontColor;
  final EdgeInsets? itemPadding;
  final bool isTap;
  final double? checkBoxScale;
  final double? checkTileHeight;

  @override
  Widget build(BuildContext context) {
    var _selectedList = useState<List<String>>(multiValues ?? []);
    return Container(
      width: double.maxFinite,
      padding: itemPadding ?? EdgeInsets.symmetric(horizontal: 24.w),
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              if (!isTap) {
                if (!isMultiCheckBox) {
                  onSelected!(optionList[index]);
                } else {
                  if (_selectedList.value.contains(optionList[index])) {
                    _selectedList.value.remove(optionList[index]);
                    _selectedList.notifyListeners();
                  } else {
                    _selectedList.value.add(optionList[index]);
                    _selectedList.notifyListeners();
                  }
                  onMultiSelect!(_selectedList.value);
                }
              } else {
                onTap!();
              }
            },
            child: Container(
              height: checkTileHeight ?? 25.h,
              width: double.maxFinite,
              color: AppColor.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: isRadio && !isMultiCheckBox
                        ? Radio(
                            value: optionList[index],
                            activeColor: AppColor.pinkButton,
                            toggleable: false,
                            groupValue: value,
                            onChanged: (value) {
                              if (!isMultiCheckBox) {
                                onSelected!(optionList[index]);
                              }
                            },
                          )
                        : Transform.scale(
                            scale: checkBoxScale ?? 1,
                            child: Checkbox(
                              value: !isMultiCheckBox
                                  ? optionList[index] == value
                                  : _selectedList.value.contains(optionList[index]),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
                              side: BorderSide(width: 0.5.w, color: Colors.black.withAlpha(90)),
                              activeColor: AppColor.pinkButton,
                              onChanged: (value) {
                                if (!isMultiCheckBox) {
                                  onSelected!(optionList[index]);
                                } else {
                                  if (_selectedList.value.contains(optionList[index])) {
                                    _selectedList.value.remove(optionList[index]);
                                    _selectedList.notifyListeners();
                                  } else {
                                    _selectedList.value.add(optionList[index]);
                                    _selectedList.notifyListeners();
                                  }
                                  onMultiSelect!(_selectedList.value);
                                }
                              },
                            ),
                          ),
                  ),
                  SizedBox(
                    width: leadingSpace ?? 15.w,
                  ),
                  Expanded(
                    flex: 9,
                    child: ReusableText(
                      text: optionList[index],
                      color: titleFontColor ?? Colors.black,
                      fontSize: titleFontSize ?? 14.sp,
                      fontFamily: titleFontFamily ?? AppFont.poppins,
                      fontWeight: titleFontWeight ?? FontWeight.w500,
                    ),
                  )
                ],
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(),
        itemCount: optionList.length,
      ),
    );
  }
}
