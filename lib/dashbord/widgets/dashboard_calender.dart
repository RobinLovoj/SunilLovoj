import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';

class CalendarView extends HookWidget {
  @override
  Widget build(BuildContext context) {
    var _selectedDate = useState<DateTime>(DateTime.now());

    void _previousMonth() {
      _selectedDate.value = DateTime(_selectedDate.value.year, _selectedDate.value.month - 1, 1);
      if (_selectedDate.value.month == DateTime.now().month) {
        _selectedDate.value = DateTime(_selectedDate.value.year, _selectedDate.value.month, DateTime.now().day);
      }
    }

    void _nextMonth() {
      _selectedDate.value = DateTime(_selectedDate.value.year, _selectedDate.value.month + 1, 1);
      if (_selectedDate.value.month == DateTime.now().month) {
        _selectedDate.value = DateTime(_selectedDate.value.year, _selectedDate.value.month, DateTime.now().day);
      }
    }

    return Column(
      children: <Widget>[
        SizedBox(
          height: 20.h,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(bottom: 10.h, left: 6.w, right: 6.w),
                child: ReusableText(
                  textAlign: TextAlign.center,
                  text: 'Appointment',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: AppFont.manrope,
                  color: Color(0xff333333),
                ),
              ),
              SizedBox.shrink(),
              Container(
                width: 180.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: Color(0xffFFE6FB),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ShrinkButton(
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: Color(0xffF603CF),
                      ),
                      onPressed: _previousMonth,
                    ),
                    ReusableText(
                      text: '${DateFormat("MMMM").format(_selectedDate.value)} ${_selectedDate.value.year}',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.manrope,
                      color: Color(0xff333333),
                    ),
                    ShrinkButton(
                      child: Icon(Icons.keyboard_arrow_right),
                      onPressed: _nextMonth,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(7, (index) {
              final weekday = DateTime(_selectedDate.value.year, _selectedDate.value.month, index + 1);
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: ReusableText(
                  text: DateFormat("EEE").format(weekday).toUpperCase(),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              );
            }),
          ),
        ),
        GridView.builder(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 24.w),
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
          ),
          itemCount: DateTime(_selectedDate.value.year, _selectedDate.value.month + 1, 0).day,
          itemBuilder: (context, index) {
            final day = index + 1;
            return GestureDetector(
              onTap: () {
                _selectedDate.value = DateTime(_selectedDate.value.year, _selectedDate.value.month, day);
              },
              child: Container(
                // margin: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: _selectedDate.value.day == day ? Color(0xffF603CF) : Colors.transparent,
                ),
                child: Center(
                  child: ReusableText(
                      text: day.toString(),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: AppFont.manrope,
                      color: _selectedDate.value.day == day ? Color(0xffFFFFFFF) : Colors.black),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
