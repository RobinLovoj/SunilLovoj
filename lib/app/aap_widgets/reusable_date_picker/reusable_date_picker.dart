import 'package:cupertino_calendar_picker/cupertino_calendar_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class ReusableDatePicker extends HookWidget {
  ReusableDatePicker({
    required this.onDateChange,
    required this.onDateChangeComplete,
    this.controller,
    this.focus,
    this.hintText,
    this.borderColor,
    this.textColor,
    this.borderStyle,
    this.hintColor,
    this.hintStyle,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.popupHelpText,
    this.dateFormat,
    this.height,
    this.excludedLabelText,
    this.labelStyle,
    this.excludedLabelStyle,
    this.excludedLabelSpace,
    this.isLabelExcluded,
    this.isRequired = false,
    this.width,
    this.excludedLabelLines,
    this.excludedLabelOverflow,
    this.enablePastDate = true,
    this.textStyle,
    this.iconWidth,
    this.iconHeight,
  });
  final Function(String date) onDateChange;
  final VoidCallback onDateChangeComplete;
  final TextEditingController? controller;
  final FocusNode? focus;
  final String? hintText;
  final Color? borderColor;
  final Color? textColor;
  final InputBorder? borderStyle;
  final Color? hintColor;
  final TextStyle? hintStyle;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? popupHelpText;
  final String? dateFormat;
  final double? height;
  final String? excludedLabelText;
  final TextStyle? labelStyle;
  final TextStyle? excludedLabelStyle;
  final TextStyle? textStyle;
  final double? excludedLabelSpace;
  final bool? isLabelExcluded;
  final bool isRequired;
  final double? width;
  final int? excludedLabelLines;
  final TextOverflow? excludedLabelOverflow;
  final bool enablePastDate;
  final double? iconWidth;
  final double? iconHeight;

  @override
  Widget build(BuildContext context) {
    var _controller = useTextEditingController();
    final _iconKey = useMemoized(() => GlobalKey());
    final tablet = useListenable(isTablet);

    void _show_DatePicker(
      BuildContext context,
    ) {
      final RenderBox? renderBox =
          _iconKey.currentContext?.findRenderObject() as RenderBox?;

      showCupertinoCalendarPicker(
        context,
        widgetRenderBox: renderBox,
        barrierColor: Colors.black.withValues(alpha: 0.6),
        minimumDateTime: firstDate ?? DateTime(0001),
        initialDateTime: initialDate,
        maximumDateTime: lastDate ?? DateTime(2060),
        containerDecoration: PickerContainerDecoration(
          backgroundColor: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          backgroundType: PickerBackgroundType.plainColor,
        ),
        mainColor: AppColor.pinkButton,
        mode: CupertinoCalendarMode.date,
        timeLabel: 'Ends',
        actions: [
          CancelCupertinoCalendarAction(
            label: 'Cancel',
          ),
          ConfirmCupertinoCalendarAction(
            label: 'Confirm',
            isDefaultAction: true,
            decoration: CalendarActionDecoration(
              labelStyle: TextStyle(
                fontSize: 16.sp,
                color: AppColor.pinkButton,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
              ),
              pressedColor: AppColor.pinkButton.withValues(alpha: 0.1),
            ),
            onPressed: (date) {
              String pickedDateString = DateFormat('yyyy-MM-dd').format(date);
              onDateChange(pickedDateString);
            },
          )
        ],
      ).whenComplete(() => onDateChangeComplete());
    }

    useEffect(() {
      Future.microtask(() {
        debugPrint(
            "${(controller ?? _controller).text.length > 0 ? (controller ?? _controller).text : (hintText ?? 'dd/mm/yyyy')}");
      });
      return null;
    }, const []);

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
        GestureDetector(
          onTap: () {
            _show_DatePicker(context);
          },
          child: Container(
            width: width ?? double.maxFinite,
            height: height ?? 58.h,
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              border: Border.all(
                color: borderColor ?? Color(0xffe8e6ea),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReusableText(
                  text: (controller ?? _controller).text.length > 0
                      ? DateFormat(dateFormat ?? 'yyyy-MM-dd').format(
                          DateTime.tryParse((controller ?? _controller).text) ??
                              (initialDate ?? DateTime.now()))
                      : (hintText ?? 'Enter D.O.B'),
                  color: (controller ?? _controller).text.length == 0
                      ? (hintColor ?? Color.fromARGB(255, 111, 110, 110))
                      : (textColor ?? Colors.black),
                  fontSize: 14.sp,
                  fontFamily: AppFont.poppins,
                  fontWeight: FontWeight.w400,
                  textStyle: textStyle,
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Container(
                    key: _iconKey,
                    height: height ?? 58.h,
                    child: ReusableSvg(
                      onTap: () {
                        _show_DatePicker(context);
                      },
                      imageName: SvgImages.calender,
                      fit: BoxFit.contain,
                      width: iconWidth ?? 20.w,
                      height: iconHeight ?? 20.w,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
