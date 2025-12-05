import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lovoj/app/aap_widgets/popover_dropdown/custom_popup.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class PopOverDropDown extends HookWidget {
  final double? itemMenuHeight;
  final double? itemMenuWidth;
  final double? itemHeight;
  final double? height;
  final double? width;
  final EdgeInsets? padding;
  final Color? itemMenuBarrierColor;
  final Color? itemMenuBackgroundColor;
  final double? verticalMargin;
  final double? horizontalMargin;
  final double? borderRadius;
  final double? itemBorderRadius;
  final FocusNode? focusNode;
  final List<PopOverMenuItem>? items;
  final Color? selectedColor;
  final Color? selectedTextColor;
  final Widget? suffixIcon;
  final double? textFontSize;
  final double? subtitleFontSize;
  final FontWeight? textFontWeight;
  final Color? textColor;
  final String? textFamily;
  final String? value;
  final ValueChanged<String>? onChange;
  final String? hintText;
  final BoxDecoration? borderDecoration;
  final TextStyle? selectedTextStyle;
  final TextStyle? hintTextStyle;
  final String? excludedLabelText;
  final TextStyle? labelStyle;
  final TextStyle? excludedLabelStyle;
  final double? excludedLabelSpace;
  final bool? isLabelExcluded;
  final int? excludedLabelLines;
  final TextOverflow? excludedLabelOverflow;
  final bool isRequired;
  final Widget? selectedPrefix;

  PopOverDropDown({
    this.itemMenuHeight,
    this.itemMenuWidth,
    this.itemHeight,
    this.height,
    this.width,
    this.padding,
    this.itemMenuBarrierColor,
    this.itemMenuBackgroundColor,
    this.verticalMargin,
    this.horizontalMargin,
    this.borderRadius,
    this.itemBorderRadius,
    this.focusNode,
    this.items = const [],
    this.selectedColor,
    this.selectedTextColor,
    this.suffixIcon,
    this.textFontSize,
    this.textFontWeight,
    this.textColor,
    this.subtitleFontSize,
    this.textFamily,
    required this.value,
    required this.onChange,
    this.hintText,
    this.borderDecoration,
    this.selectedTextStyle,
    this.hintTextStyle,
    this.excludedLabelText,
    this.labelStyle,
    this.excludedLabelStyle,
    this.excludedLabelSpace,
    this.isLabelExcluded = false,
    this.excludedLabelLines,
    this.excludedLabelOverflow,
    this.selectedPrefix,
    this.isRequired = false,
  })  : assert(value != null, 'value must not be null'),
        assert(onChange != null, 'onChange must not be null'),
        assert(items != null, 'items must not be null or empty');

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
    var isOpen = useState<bool>(false);
    final tablet = useListenable(isTablet);

    final _deafultexludedLabelStyle = useMemoized(() => TextStyle(
          fontSize: ScreenUtil().setSp(14),
          color: AppColor.black,
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ));

    return Column(
      children: [
        if (isLabelExcluded == true)
          Row(
            children: [
              ReusableText(
                text: excludedLabelText ?? "",
                maxLines: excludedLabelLines ?? 2,
                overflow: excludedLabelOverflow ?? TextOverflow.ellipsis,
                textStyle: _deafultexludedLabelStyle.merge(excludedLabelStyle),
              ),
              if (isRequired)
                ReusableText(
                  text: "*",
                  textStyle: TextStyle(
                    fontSize: tablet.value ? 16.sp : 14.sp,
                    color: Color(0xffc80404),
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                  ),
                )
              else
                SizedBox.shrink(),
            ],
          ),
        if (isLabelExcluded == true)
          SizedBox(
            height: excludedLabelSpace ?? ScreenUtil().setHeight(10),
          ),
        Focus(
          focusNode: focusNode,
          autofocus: true,
          child: Container(
            width: width ?? double.maxFinite,
            height: height ?? 47.w,
            padding: padding ?? EdgeInsets.symmetric(horizontal: 12.w),
            decoration: borderDecoration ??
                BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
                  color: AppColor.white,
                  border: Border.all(
                    width: 1,
                    color: focusNode?.hasFocus ?? false ? AppColor.pinkButton : Colors.grey.withAlpha(50),
                  ),
                ),
            child: CustomPopup(
              showArrow: false,
              isLongPress: false,
              backgroundColor: itemMenuBackgroundColor ?? Colors.white,
              barrierColor: itemMenuBarrierColor ?? Colors.transparent,
              borderRadius: borderRadius ?? 12.r,
              horizontalMargin: horizontalMargin ?? 12.w,
              verticalMargin: verticalMargin ?? 2.h,
              onTap: () {
                if (isOpen.value) {
                  isOpen.value = false;
                  animationController.reverse();
                } else {
                  isOpen.value = true;
                  animationController.forward();
                }
              },
              content: Container(
                height: itemMenuHeight != null
                    ? itemMenuHeight
                    : ((items!.length * (itemHeight ?? 75.w))) < 300.w
                        ? ((items!.length * (itemHeight ?? 75.w)))
                        : 300.w,
                width: itemMenuWidth ?? double.maxFinite,
                child: Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(borderRadius ?? 12.r)),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: ((items!.length *
                                (itemHeight ??
                                    (items!.any((element) => element.subTitle != null && element.subTitle!.isEmpty)
                                        ? 75.h
                                        : 55.h)))) <
                            300.h
                        ? NeverScrollableScrollPhysics()
                        : ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          onChange!(items![index].value);
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: double.maxFinite,
                          height: itemHeight ?? 72.w,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(itemBorderRadius ?? 12.r),
                            color: value == items![index].value ? (selectedColor ?? AppColor.pinkButton) : Colors.white,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  items![index].prefix ?? SizedBox.shrink(),
                                  ReusableText(
                                    text: items![index].title,
                                    fontFamily: textFamily ?? AppFont.poppins,
                                    fontWeight: textFontWeight ?? FontWeight.w400,
                                    color: value == items![index].value
                                        ? (selectedTextColor ?? AppColor.white)
                                        : textColor ?? Colors.black,
                                    fontSize: textFontSize ?? 14.sp,
                                  ),
                                  items![index].suffix ?? SizedBox.shrink(),
                                ],
                              ),
                              if (items![index].subTitle != null && items![index].subTitle!.isNotEmpty)
                                ReusableText(
                                  text: "${items![index].subTitle}",
                                  fontFamily: textFamily ?? AppFont.poppins,
                                  fontWeight: FontWeight.w400,
                                  color: value == items![index].value
                                      ? (selectedTextColor ?? AppColor.white)
                                      : Colors.black,
                                  fontSize: subtitleFontSize ?? 12.sp,
                                )
                              else
                                SizedBox.shrink(),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      height: 0.h,
                    ),
                    itemCount: items!.length,
                  ),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 9,
                    child: Row(
                      children: [
                        selectedPrefix ?? SizedBox.shrink(),
                        ReusableText(
                          text: value?.isNotEmpty == true ? value! : hintText ?? "Select item",
                          textStyle: (value?.isNotEmpty == true ? selectedTextStyle : hintTextStyle) ??
                              TextStyle(
                                color: value?.isNotEmpty == true ? AppColor.black : Colors.grey,
                                fontSize: textFontSize ?? 14.sp,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: AnimatedBuilder(
                      animation: animationController,
                      builder: (context, child) => Transform.rotate(
                        angle: animationController.value * 1.6,
                        child: suffixIcon ??
                            Icon(
                              Icons.arrow_forward_ios,
                              size: tablet.value ? 20.sp : 16.sp,
                              color: AppColor.pinkButton,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
