import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_function/count_down/use_count_down_hook.dart';
import 'package:lovoj/app/avatar_glow/avatar_glow.dart';

class RecordTimerWidget extends HookWidget {
  final int timerMx;
  final Function(int value) onTimer;
  const RecordTimerWidget({
    required this.timerMx,
    required this.onTimer,
  });

  @override
  Widget build(BuildContext context) {
    var _counter = useDecrementalCountdown(context, DateTime.now().add(Duration(seconds: timerMx)));

    useEffect(() {
      Future.microtask(() {
        onTimer(_counter.seconds);
      });
      return () {};
    }, [_counter]);

    useEffect(() {
      return () {};
    }, [timerMx]);

    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColor.white,
        ),
      ),
      child: AvatarGlow(
        child: Center(
          child: ReusableText(
            text: "${_counter.seconds}s",
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppColor.white,
          ),
        ),
      ),
    );
  }
}
