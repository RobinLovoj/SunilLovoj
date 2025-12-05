import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/count_down/use_count_down_hook.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

typedef TimerItemChild = Widget Function(BuildContext context, String time, String title);

class ReusableTimerWidget extends HookWidget {
  ReusableTimerWidget({
    super.key,
    this.backroundColor,
    this.startTime,
    this.showTimertext = true,
    this.timerColor = Colors.black,
    this.seperator,
    this.child,
    this.timeHeight,
    this.countDown = false,
    this.enableAlert = false,
    this.showDay = true,
    this.showHour = true,
    this.showMilliseconds = false,
    this.showSeonds = true,
    this.countDownStartAt = const Duration(minutes: 30),
    this.onAlert,
    this.onChange,
  });
  final Color? backroundColor;
  final DateTime? startTime;
  final bool showTimertext;
  final Color? timerColor;
  final Widget? seperator;
  final TimerItemChild? child;
  final double? timeHeight;
  final bool countDown;
  final bool enableAlert;
  final bool showDay;
  final bool showHour;
  final bool showMilliseconds;
  final bool showSeonds;
  final Duration countDownStartAt;
  final Function(CountdownResult timer)? onAlert;
  final Function(CountdownResult timer)? onChange;

  @override
  Widget build(BuildContext context) {
    var _timer = useIncrementalCountdown(context, startTime ?? DateTime.now());
    var _counter = useDecrementalCountdown(context, DateTime.now().add(countDownStartAt));
    final tablet = useListenable(isTablet);

    useEffect(() {
      if (enableAlert) {
        if (onAlert != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            onAlert!(_counter);
          });
        }
      }

      return () {};
    }, [_counter]);

    useEffect(() {
      if (onChange != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          onChange!(_timer);
        });
      }
      return () {};
    }, [_timer]);

    Widget _renderText(String item, String title) {
      if (child != null) {
        return child!(context, item, title);
      } else {
        return Container(
          width: tablet.value ? 87.w : 47.w,
          height: tablet.value ? 107.w : 47.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6.r),
            color: backroundColor ?? Colors.black.withValues(alpha: 0.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ReusableText(
                text: item.padLeft(2, '0'),
                fontWeight: FontWeight.w500,
                color: Colors.white,
                fontFamily: AppFont.poppins,
                fontSize: tablet.value ? 22.sp : 18.sp,
              ),
              showTimertext
                  ? ReusableText(
                      text: title,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      fontFamily: AppFont.poppins,
                      fontSize: tablet.value ? 12.sp : 8.sp,
                    )
                  : SizedBox.shrink(),
            ],
          ),
        );
      }
    }

    Widget _renderSeperator() {
      if (seperator != null) {
        return seperator!;
      } else {
        return Container(
          width: tablet.value ? 20.sp : 10.w,
          height: tablet.value ? 87.w : 47.w,
          alignment: Alignment.center,
          child: ReusableText(
            text: ":",
            fontWeight: FontWeight.w600,
            color: backroundColor ?? Colors.black.withValues(alpha: 0.5),
            fontFamily: AppFont.poppins,
            fontSize: 32.sp,
          ),
        );
      }
    }

    return Container(
      height: timeHeight ?? 47.h,
      child: countDown
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _renderText(_counter.minutes.toString().padLeft(0, '0'), 'MINS'),
                _renderSeperator(),
                _renderText(_counter.seconds.toString().padLeft(0, '0'), "SEC"),
                showMilliseconds ? _renderSeperator() : SizedBox.shrink(),
                showMilliseconds ? _renderText(_counter.milliseconds.toString(), "ms") : SizedBox.shrink(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                showDay ? _renderText(_timer.days.toString().padLeft(0, '0'), 'Days') : SizedBox.shrink(),
                showDay ? _renderSeperator() : SizedBox.shrink(),
                showHour ? _renderText(_timer.hours.toString().padLeft(0, '0'), "HRS") : SizedBox.shrink(),
                showHour ? _renderSeperator() : SizedBox.shrink(),
                _renderText(_timer.minutes.toString().padLeft(0, '0'), "MINS"),
                showSeonds ? _renderSeperator() : SizedBox.shrink(),
                showSeonds ? _renderText(_timer.seconds.toString().padLeft(0, '0'), "SEC") : SizedBox.shrink(),
                showMilliseconds ? _renderSeperator() : SizedBox.shrink(),
                showMilliseconds ? _renderText(_timer.milliseconds.toString(), "ms") : SizedBox.shrink(),
              ],
            ),
    );
  }
}
