import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class DateSelectorWidget extends HookWidget {
  const DateSelectorWidget({
    super.key,
    required this.from,
    required this.to,
    required this.onFromSelected,
    required this.onToSelected,
    required this.onFromRemove,
    required this.onToRemove,
  });
  final String from;
  final String to;
  final Function(String from) onFromSelected;
  final Function(String to) onToSelected;
  final VoidCallback onFromRemove;
  final VoidCallback onToRemove;

  @override
  Widget build(BuildContext context) {
    var _from = useState<String?>(from.isNotEmpty ? from : null);
    var _to = useState<String?>(to.isNotEmpty ? to : null);
    final tablet = useListenable(isTablet);

    Future<void> _selectDate(BuildContext context, String type) async {
      DateTime? firstDatePickerDate = DateTime(2000);
      DateTime initialDatePickerDate = DateTime.now();

      final DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: initialDatePickerDate,
        firstDate: firstDatePickerDate,
        lastDate: DateTime.now().add(Duration(days: 365)),
      );

      if (pickedDate != null) {
        String pickedDateString = DateFormat('dd-MM-yyyy').format(pickedDate);

        if (type == "from") {
          _from.value = pickedDateString;
          _from.notifyListeners();
          onFromSelected(_from.value!);
        } else {
          _to.value = pickedDateString;
          _to.notifyListeners();
          onToSelected(_to.value!);
        }
      }
    }

    return Container(
      width: 210.w,
      height: 50.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          width: 1.w,
          color: Color(0xffE8E8F7),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                _selectDate(context, 'from');
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                height: 50.h,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: _from.value ?? "From",
                      fontSize: tablet.value ? 15.sp : 11.sp,
                      color: Color(0xff000000),
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.poppins,
                    ),
                    GestureDetector(
                      onTap: () {
                        if (_from.value == null) {
                          _selectDate(context, 'from');
                        } else {
                          _from.value = null;
                          _from.notifyListeners();
                          _to.value = null;
                          _to.notifyListeners();
                          onFromRemove();
                        }
                      },
                      child: Icon(
                        _from.value != null ? AntDesign.close : Feather.calendar,
                        size: tablet.value ? 20.sp : 16.sp,
                        color: AppColor.pinkButton,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: 1.w,
            height: 50.h,
            color: Color(0xffE8E8F7),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                _selectDate(context, 'to');
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                height: 50.h,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: _to.value ?? "To",
                      fontSize: tablet.value ? 15.sp : 11.sp,
                      color: Color(0xff000000),
                      // color: Color(0xff636363),
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.poppins,
                    ),
                    GestureDetector(
                      onTap: () {
                        if (_to.value == null) {
                          _selectDate(context, 'to');
                        } else {
                          _to.value = null;
                          _to.notifyListeners();
                          onToRemove();
                        }
                      },
                      child: Icon(
                        _to.value != null ? AntDesign.close : Feather.calendar,
                        size: tablet.value ? 20.sp : 16.sp,
                        color: AppColor.pinkButton,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
