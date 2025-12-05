import 'package:cupertino_calendar_picker/cupertino_calendar_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class MyOrderDateSelectorWidget extends HookWidget {
  const MyOrderDateSelectorWidget({
    super.key,
    required this.from,
    required this.to,
    required this.onFromSelected,
    required this.onToSelected,
  });
  final String from;
  final String to;
  final Function(String from) onFromSelected;
  final Function(String to) onToSelected;

  @override
  Widget build(BuildContext context) {
    var _from = useState<String?>(from.isNotEmpty ? from : null);
    var _to = useState<String?>(to.isNotEmpty ? to : null);
    final tablet = useListenable(isTablet);
    final _fromKey = useMemoized(() => GlobalKey());
    final _toKey = useMemoized(() => GlobalKey());
    var _selectedTimeFrame = useState<String>('');

    void _updateSelectedTimeFrame(String fromDate, String toDate) {
      if (fromDate.isEmpty || toDate.isEmpty) {
        _selectedTimeFrame.value = "";
        return;
      }

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final todayString = DateFormat('dd-MM-yyyy').format(today);

      // Check if it's "Today"
      if (fromDate == todayString && toDate == todayString) {
        _selectedTimeFrame.value = "Today";
        return;
      }

      // Check if it's "This Week"
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));
      final startOfWeekString = DateFormat('dd-MM-yyyy').format(startOfWeek);
      final endOfWeekString = DateFormat('dd-MM-yyyy').format(endOfWeek);

      if (fromDate == startOfWeekString && toDate == endOfWeekString) {
        _selectedTimeFrame.value = "This Week";
        return;
      }

      // Check if it's "This Month"
      final firstDayOfMonth = DateTime(now.year, now.month, 1);
      final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);
      final firstDayString = DateFormat('dd-MM-yyyy').format(firstDayOfMonth);
      final lastDayString = DateFormat('dd-MM-yyyy').format(lastDayOfMonth);

      if (fromDate == firstDayString && toDate == lastDayString) {
        _selectedTimeFrame.value = "This Month";
        return;
      }

      // If none of the predefined ranges match
      _selectedTimeFrame.value = "";
    }

    // Update internal state when external parameters change
    useEffect(() {
      _from.value = from.isNotEmpty ? from : null;
      _to.value = to.isNotEmpty ? to : null;
      _updateSelectedTimeFrame(from, to);
      return null;
    }, [from, to]);

    Future<void> _selectDate(BuildContext context, String type) async {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final firstDatePickerDate = DateTime(2000);

      DateTime parseCustomDate(String? dateString) {
        if (dateString == null) return today;
        final components = dateString.split('-');
        if (components.length != 3) return today;
        return DateTime(
          int.parse(components[2]),
          int.parse(components[1]),
          int.parse(components[0]),
        );
      }

      final initialDate = type == "from" ? parseCustomDate(_from.value) : parseCustomDate(_to.value);

      final renderBox = type == "from"
          ? _fromKey.currentContext?.findRenderObject() as RenderBox?
          : _toKey.currentContext?.findRenderObject() as RenderBox?;

      DateTime? pickedDate;

      try {
        pickedDate = await showCupertinoCalendarPicker(
          context,
          widgetRenderBox: renderBox,
          minimumDateTime: firstDatePickerDate,
          maximumDateTime: today,
          initialDateTime: initialDate.isAfter(today) ? today : initialDate,
          barrierColor: Colors.black.withValues(alpha: 0.6),
          containerDecoration: PickerContainerDecoration(
            backgroundColor: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            backgroundType: PickerBackgroundType.plainColor,
          ),
          mainColor: AppColor.pinkButton,
          mode: CupertinoCalendarMode.date,
          timeLabel: 'Ends',
          actions: [
            CancelCupertinoCalendarAction(label: 'Cancel'),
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
              onPressed: (date) => pickedDate = date,
            ),
          ],
        );
      } catch (e) {
        debugPrint('Date picker error: $e');
        return;
      }

      if (pickedDate == null) return;

      final _date = DateTime(pickedDate!.year, pickedDate!.month, pickedDate!.day);

      final pickedDateString = DateFormat('dd-MM-yyyy').format(_date);
      final isFrom = type == "from";

      if (isFrom) {
        _from.value = pickedDateString;
        onFromSelected(pickedDateString);
      } else {
        _to.value = pickedDateString;
        onToSelected(pickedDateString);
      }
      _updateSelectedTimeFrame(_from.value ?? '', _to.value ?? '');
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ReusableText(
              text: "Date Range",
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  _from.value = "";
                  _to.value = "";
                  onFromSelected('');
                  onToSelected('');
                  _selectedTimeFrame.value = "";
                },
                splashColor: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 10.h),
                  child: ReusableText(
                    text: "Reset",
                    color: AppColor.pinkButton,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        SizedBox(
          width: double.maxFinite,
          height: tablet.value ? 100.h : 74.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 16.w,
            children: [
              Flexible(
                flex: 6,
                key: _fromKey,
                child: _DateSelectorWidget(
                    title: "From",
                    value: _from.value ?? "",
                    onDateSelected: () {
                      _selectDate(context, 'from');
                    }),
              ),
              Flexible(
                flex: 6,
                key: _toKey,
                child: _DateSelectorWidget(
                    title: "To",
                    value: _to.value ?? "",
                    onDateSelected: () {
                      _selectDate(context, 'to');
                    }),
              )
            ],
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          spacing: 10.w,
          children: [
            Flexible(
              child: _TimeLineSelector(
                title: "Today",
                isSelected: _selectedTimeFrame.value == "Today",
                onTap: (value) {
                  final now = DateTime.now();
                  final today = DateTime(now.year, now.month, now.day);
                  final pickedDateString = DateFormat('dd-MM-yyyy').format(today);
                  _from.value = pickedDateString;
                  _to.value = pickedDateString;
                  onFromSelected(pickedDateString);
                  onToSelected(pickedDateString);
                  _selectedTimeFrame.value = value;
                },
              ),
            ),
            Flexible(
              child: _TimeLineSelector(
                title: "This Week",
                isSelected: _selectedTimeFrame.value == "This Week",
                onTap: (value) {
                  final now = DateTime.now();
                  final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
                  final endOfWeek = startOfWeek.add(const Duration(days: 6));

                  final startDateString = DateFormat('dd-MM-yyyy').format(startOfWeek);
                  final endDateString = DateFormat('dd-MM-yyyy').format(endOfWeek);

                  _from.value = startDateString;
                  _to.value = endDateString;
                  onFromSelected(startDateString);
                  onToSelected(endDateString);
                  _selectedTimeFrame.value = value;
                },
              ),
            ),
            Flexible(
              child: _TimeLineSelector(
                title: "This Month",
                isSelected: _selectedTimeFrame.value == "This Month",
                onTap: (value) {
                  final now = DateTime.now();
                  final firstDayOfMonth = DateTime(now.year, now.month, 1);
                  final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);

                  final startDateString = DateFormat('dd-MM-yyyy').format(firstDayOfMonth);
                  final endDateString = DateFormat('dd-MM-yyyy').format(lastDayOfMonth);

                  _from.value = startDateString;
                  _to.value = endDateString;
                  onFromSelected(startDateString);
                  onToSelected(endDateString);
                  _selectedTimeFrame.value = value;
                },
              ),
            ),
          ],
        )
      ],
    );
  }
}

class _DateSelectorWidget extends HookWidget {
  final String title;
  final String value;
  final VoidCallback onDateSelected;
  const _DateSelectorWidget({required this.title, required this.value, required this.onDateSelected});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReusableText(
          text: title,
          fontSize: tablet.value ? 16.sp : 12.sp,
          color: Color(0xff555E67),
          fontWeight: FontWeight.w500,
          fontFamily: AppFont.poppins,
        ),
        SizedBox(
          height: 10.h,
        ),
        Material(
          color: Color(0xfffafafa),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(
              color: Color(0xffECEDF0),
              width: 1.w,
            ),
          ),
          child: InkWell(
            onTap: onDateSelected,
            splashColor: AppColor.greyBackground.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: ReusableText(
                      text: value,
                      fontSize: tablet.value ? 18.sp : 14.sp,
                      textAlign: TextAlign.center,
                      color: Color(0xff555E67),
                      fontWeight: FontWeight.w400,
                      fontFamily: AppFont.poppins,
                    ),
                  ),
                  SizedBox(
                    width: tablet.value ? 45.w : 37.w,
                    height: tablet.value ? 45.w : 37.w,
                    child: Material(
                      color: Color(0xffefefef),
                      borderRadius: BorderRadius.circular(12.r),
                      child: InkWell(
                        onTap: onDateSelected,
                        splashColor: AppColor.greyBackground.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(12.r),
                        child: Icon(
                          Feather.calendar,
                          size: tablet.value ? 24.sp : 18.sp,
                          color: Color(0xff555E67),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimeLineSelector extends HookWidget {
  final Function(String value) onTap;
  final String title;
  final bool isSelected;
  const _TimeLineSelector({required this.onTap, required this.title, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColor.pinkButton : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12.r),
        side: BorderSide(
          width: 1.w,
          color: isSelected ? AppColor.pinkButton : Color(0xffECEDF0),
        ),
      ),
      child: InkWell(
        onTap: () {
          onTap.call(title);
        },
        splashColor: AppColor.greyBackground.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
          child: Center(
            child: ReusableText(
              text: title,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppColor.white : Color(0xff555e67),
            ),
          ),
        ),
      ),
    );
  }
}
