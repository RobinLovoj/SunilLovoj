import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/quick_order/widget/country_list.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class CountryPciker {
  BuildContext context;
  final String? selectedCountry;
  final FocusNode? focusNode;
  final Function(String country) onCountrySelected;
  CountryPciker(
    this.context, {
    this.selectedCountry,
    this.focusNode,
    required this.onCountrySelected,
  });

  void showCountryPicker() {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        enableDrag: false,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        showDragHandle: false,
        useSafeArea: true,
        useRootNavigator: true,
        isDismissible: true,
        isScrollControlled: true,
        elevation: 5,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.w),
          topRight: Radius.circular(16.w),
          bottomLeft: Radius.zero,
          bottomRight: Radius.zero,
        )),
        builder: (_) {
          return HookBuilder(builder: (context) {
            var _filterCountry = useState<List<Map<String, dynamic>>>(List.from(countryCodes));
            final tablet = useListenable(isTablet);

            return Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                height: 550.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    ReusableText(
                      text: "Choose Country",
                      fontSize: tablet.value ? 24.sp : 18.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.poppins,
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    ReusableTextField(
                      boderRadius: 15.r,
                      inputType: TextInputType.text,
                      textFormFiledHeight: 47.h,
                      textStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      hintStyle: TextStyle(fontSize: tablet.value ? 18.sp : 14.sp),
                      focusNode: focusNode,
                      hintText: 'Search Country',
                      onChanged: (value) {
                        if (value.isNotEmpty) {
                          List<Map<String, dynamic>> _temp = List.from(_filterCountry.value);
                          _filterCountry.value = _temp
                              .where(
                                  (e) => e['name'].toString().trim().toLowerCase().contains(value.trim().toLowerCase()))
                              .toList();
                          _filterCountry.notifyListeners();
                        } else {
                          _filterCountry.value = List.from(countryCodes);
                        }
                      },
                      focusedBorderColor: AppColor.pinkButton,
                      color: Color(0xffe8e6ea),
                      enableBorderColor: Color(0xffe8e6ea),
                      hintColor: Color(0xff8C8C8C),
                      borderWidth: 1.w,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.w),
                        borderSide: BorderSide(
                          width: 1.w,
                          color: Color(0xffe8e6ea),
                        ),
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Container(height: 58.h, child: SizedBox.shrink()),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: _filterCountry.value.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            minTileHeight: 47.h,
                            leading: ReusableText(
                              text: countryCodeToEmoji(_filterCountry.value[index]["iso2_cc"]),
                              fontSize: tablet.value ? 28.sp : 24.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            title: ReusableText(
                              text: _filterCountry.value[index]["name"],
                              fontSize: tablet.value ? 24.sp : 16.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            trailing: selectedCountry != null && selectedCountry == _filterCountry.value[index]["name"]
                                ? Icon(
                                    Ionicons.checkmark,
                                    size: tablet.value ? 28.sp : 24.sp,
                                    color: AppColor.pinkButton,
                                  )
                                : null,
                            onTap: () {
                              onCountrySelected(_filterCountry.value[index]["name"]);
                              Navigator.pop(context);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ));
          });
        });
  }
}
