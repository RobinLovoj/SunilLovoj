part of '../skelton_effect.dart';

class QuickOrderSkeleten extends HookWidget {
  QuickOrderSkeleten();
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      period: Duration(milliseconds: 1000),
      child: Container(
        height: 60.w,
        padding: EdgeInsets.symmetric(
          vertical: 18.h,
          horizontal: 20.w,
        ),
        decoration: BoxDecoration(
          color: Colors.grey[300]!,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            width: 1.w,
            color: Color(0xffE8E6EA),
          ),
        ),
      ),
    );
  }
}
