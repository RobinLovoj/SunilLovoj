import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

typedef StepperCallBack = void Function(String, int);

class RadioWidgetDemo extends StatefulWidget {
  final List<String> stepLabels;
  final StepperCallBack? callBack;
  final int slectedIndex;
  final double? fontSize;
  final double? radioSize;
  final double? spacing;
  RadioWidgetDemo({
    Key? key,
    required this.stepLabels,
    this.callBack,
    this.slectedIndex = -1,
    this.fontSize,
    this.radioSize,
    this.spacing,
  }) : super();

  @override
  RadioWidgetDemoState createState() => RadioWidgetDemoState();
}

class RadioWidgetDemoState extends State<RadioWidgetDemo> {
  String? selectedUser;

  @override
  void initState() {
    if (widget.slectedIndex > -1) {
      selectedUser = widget.stepLabels[widget.slectedIndex];
    }
    super.initState();
  }

  setSelectedUser(String? user) {
    setState(() {
      selectedUser = user;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: GridView.builder(
        physics: BouncingScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: widget.stepLabels.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 4,
          mainAxisSpacing: 10.w,
          crossAxisSpacing: 10.w,
        ),
        itemBuilder: (context, index) {
          debugPrint('index-> $index ${widget.slectedIndex}');
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: widget.radioSize ?? 24.w,
                child: Transform.scale(
                  scale: 1.3,
                  child: Opacity(
                    opacity: index >= widget.slectedIndex ? 1 : 0.2,
                    child: Radio(
                      value: widget.stepLabels[index],
                      groupValue: selectedUser,
                      onChanged: (currentUser) {
                        if (index >= widget.slectedIndex) {
                          setSelectedUser(currentUser);
                          widget.callBack!(currentUser ?? '', index);
                        }
                      },
                      activeColor: AppColor.pinkText,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: widget.spacing ?? 10.w,
              ),
              ReusableText(
                text: widget.stepLabels[index],
                color: index >= widget.slectedIndex ? Color(0xff8C8C8C) : Color(0xff8C8C8C).withValues(alpha: 0.2),
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
                fontSize: widget.fontSize ?? 14.sp,
              )
            ],
          );
        },
      ),
    );
  }
}
