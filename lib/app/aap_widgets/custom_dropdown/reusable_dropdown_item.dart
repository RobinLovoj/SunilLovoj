import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';

class ReusableDropdownItem extends StatelessWidget {
  final String title;
  final String subtitle;

  const ReusableDropdownItem({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReusableText(
            text: title,
            textStyle: TextStyle(
              fontSize: 14.sp,
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w500,
              color: Color(0xff000000),
            ),
          ),
          ReusableText(
            maxLines: 2,
            text: subtitle,
            textStyle: TextStyle(
              fontSize: 12.sp,
              fontFamily: AppFont.poppins,
              fontWeight: FontWeight.w400,
              color: Color(0xff8E8E8E),
            ),
          ),
        ],
      ),
    );
  }
}
