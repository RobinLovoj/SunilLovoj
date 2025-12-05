import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';

class MyOrderTabSwitch extends HookWidget {
  final String? value;
  final Function(String value)? onSelect;
  const MyOrderTabSwitch({
    super.key,
    this.value,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> items = ["Store", "Lovoj"];
    return SizedBox(
      width: double.maxFinite,
      height: 48.h,
      child: Row(
          children: items.map<Widget>((item) {
        final isSelected = value == item;
        final index = items.indexOf(item);
        return Flexible(
          flex: 6,
          fit: FlexFit.tight,
          child: TweenAnimationBuilder<Color?>(
              duration: const Duration(milliseconds: 500),
              tween: ColorTween(
                begin: isSelected ? AppColor.black : AppColor.pinkButton,
                end: isSelected ? AppColor.pinkButton : AppColor.black,
              ),
              builder: (context, color, child) {
                return Material(
                  color: color,
                  borderRadius: BorderRadius.only(
                    topLeft: index == 0 ? Radius.circular(4.r) : Radius.zero,
                    topRight: index == 1 ? Radius.circular(4.r) : Radius.zero,
                    bottomLeft: index == 0 ? Radius.circular(4.r) : Radius.zero,
                    bottomRight: index == 1 ? Radius.circular(4.r) : Radius.zero,
                  ),
                  child: InkWell(
                    onTap: () => onSelect?.call(item),
                    child: Align(
                      alignment: Alignment.center,
                      child: ReusableText(
                        text: item,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                );
              }),
        );
      }).toList()),
    );
  }
}
