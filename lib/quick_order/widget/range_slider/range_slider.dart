import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class rangeSlider extends StatefulWidget {
  const rangeSlider({super.key});

  @override
  State<rangeSlider> createState() => _rangeSliderState();
}

class _rangeSliderState extends State<rangeSlider> {
  RangeValues values = RangeValues(10, 90);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: ReusableAppBar(
          title: Text(
            "Price",
            style: TextStyle(
              fontFamily: AppFont.poppins,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ReusableText(
                  text: "Rs.500",
                  fontFamily: AppFont.poppins,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(
                  width: 164.w,
                ),
                ReusableText(
                  text: "Rs.5000",
                  fontFamily: AppFont.poppins,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            SizedBox(
              height: 22.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: 31.w, right: 31.w),
              child: RangeSlider(
                values: values,
                min: 0.0,
                max: 5000.0,
                activeColor: Color(0xffF603D0),
                inactiveColor: Color(0xffD9D9D9),
                labels: RangeLabels(
                  values.start.round().toString(),
                  values.end.round().toString(),
                ),
                onChanged: (values) => setState(() => this.values = values),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
