part of '../skelton_effect.dart';

class CutterListCardSkeleton extends HookWidget {
  const CutterListCardSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
      height: 430.h,
      decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            width: 1.w,
            color: Colors.grey[300]!,
          )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: Duration(milliseconds: 1000),
            child: Container(
              width: 150.w,
              height: 15.h,
              decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: Duration(milliseconds: 1000),
            child: Container(
              width: double.maxFinite,
              height: 130.h,
              decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(12.r)),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 130.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 150.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 90.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 130.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 130.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 160.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15.h,
          ),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: Duration(milliseconds: 1000),
            child: Container(
              width: 160.w,
              height: 25.h,
              decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 160.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 25.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 160.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 25.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 160.w,
                  height: 15.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: 80.w,
                  height: 25.h,
                  decoration: BoxDecoration(color: Colors.grey[300]!, borderRadius: BorderRadius.circular(6.r)),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
        ],
      ),
    );
  }
}
