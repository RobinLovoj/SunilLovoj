// ignore_for_file: unused_field, invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_checkbox/reusable_checkbox.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/home/ui_data_helper/filtter_ui_data_helper.dart';

class HomeFilterShowModalBottomSheet {
  final GlobalKey<PopupMenuButtonState<int>> _key = GlobalKey();
  void openModalBottomSheet(
    BuildContext context,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35.r),
          topRight: Radius.circular(35.r),
        ),
      ),
      builder: (context) => HookBuilder(
        builder: (context) {
          var homeFilterButtonSelect = useState<List<bool>>([
            true,
            false,
            false,
          ]);
          var _isSelected = useState<String>('');
          return SingleChildScrollView(
            child: Column(
              children: [
                SingleChildScrollView(
                  child: Wrap(
                    runSpacing: 10.w,
                    alignment: WrapAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: ReusableText(
                          text: 'Filters',
                          fontFamily: AppFont.poppins,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF272728),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      ReusableButton(
                        isBoxDecoration: true,
                        onPressed: () {
                          homeFilterButtonSelect.value[0] = !homeFilterButtonSelect.value[0];
                          homeFilterButtonSelect.notifyListeners();
                        },
                        text: 'Fabric',
                        textColor: homeFilterButtonSelect.value[0] ? Color(0xFFFFFFFF) : AppColor.pinkButton,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: AppFont.poppins,
                        buttonBackgroundColor: homeFilterButtonSelect.value[0] ? AppColor.pinkButton : Color(0xFFFFFFFF),
                      ),
                      ReusableButton(
                        onPressed: () {
                          homeFilterButtonSelect.value[1] = !homeFilterButtonSelect.value[1];
                          homeFilterButtonSelect.notifyListeners();
                        },
                        text: 'Factory',
                        textColor: homeFilterButtonSelect.value[1] ? Color(0xFFFFFFFF) : AppColor.pinkButton,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: AppFont.poppins,
                        buttonBackgroundColor: homeFilterButtonSelect.value[1] ? AppColor.pinkButton : Color(0xFFFFFFFF),
                        borderSideColor: AppColor.pinkButtonShadowColor,
                      ),
                      ReusableButton(
                        onPressed: () {
                          homeFilterButtonSelect.value[2] = !homeFilterButtonSelect.value[2];
                          homeFilterButtonSelect.notifyListeners();
                        },
                        text: 'Accessories',
                        textColor: homeFilterButtonSelect.value[2] ? Color(0xFFFFFFFF) : AppColor.pinkButton,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: AppFont.poppins,
                        buttonBackgroundColor: homeFilterButtonSelect.value[2] ? AppColor.pinkButton : Color(0xFFFFFFFF),
                        borderSideColor: AppColor.pinkButtonShadowColor,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
                ReusableCheckBox(
                  optionList: HomePageFilterData.homeFilterList(),
                  value: _isSelected.value,
                  onSelected: (value) {
                    if (value == 'Time') {
                      _showTimeExpandedPopup(context);
                    } else {
                      _isSelected.value = value;
                      _isSelected.notifyListeners();
                    }
                  },
                ),
                // ReusableCheckBoc(
                //   items: HomePageFilterData.homeFilterList(),
                //   checkBoxIndex: (index) {
                //     if (HomePageFilterData.homeFilterList()[index] == 'Time') {
                //       _showTimeExpandedPopup(context);
                //     }
                //   },
                // ),
                // ReusableCheckBoc(
                //   items: HomePageFilterData.homeFilterList(),
                //   checkBoxIndex: (p0) {},
                // ),
                SizedBox(
                  height: 20.h,
                )
              ],
            ),
          );
        },
      ),
    );
  }

  void _showTimeExpandedPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: Stack(
            children: <Widget>[
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  HookBuilder(
                    builder: (context) {
                      var _isSelected = useState<String>('');
                      return Container(
                        // margin: EdgeInsets.all(8.0),
                        height: 200.h,
                        width: MediaQuery.of(context).size.width,
                        child: ReusableCheckBox(
                          optionList: HomePageFilterData.timeFilterList(),
                          value: _isSelected.value,
                          onSelected: (value) {
                            _isSelected.value = value;
                            _isSelected.notifyListeners();
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
