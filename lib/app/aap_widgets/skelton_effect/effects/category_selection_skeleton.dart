part of '../skelton_effect.dart';

class CategorySelectionSkeleton extends HookWidget {
  final double? width;
  final double? height;
  final BorderRadiusGeometry? borderRadius;

  CategorySelectionSkeleton(
      {super.key,
      required this.width,
      required this.height,
      required this.borderRadius});
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned(
          top: 40.h,
          child: Shimmer.fromColors(
            highlightColor: Colors.grey[100]!,
            enabled: true,
            baseColor: Colors.grey[300]!,
            direction: ShimmerDirection.ltr,
            period: Duration(milliseconds: 800),
            child: Container(
              width: width,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                color: Colors.grey[100]!,
                border: Border.all(
                  width: 1.w,
                  color: Colors.grey[300]!,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 89.h,
                  ),
                  Container(
                    height: 10.h,
                    width: 150.w,
                    color: Colors.grey[100]!,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Container(
                    width: 150.w,
                    height: 20.h,
                    color: Colors.grey[100]!,
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  Container(
                    height: 56.h,
                    width: 125.w,
                    decoration: BoxDecoration(
                      color: Colors.grey[100]!,
                      borderRadius: BorderRadius.circular(
                        16.w,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 40.h,
          child: Container(
            width: width,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              // color: Colors.grey[100]!,
              border: Border.all(width: 1.w, color: Colors.grey[300]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 89.h,
                ),
                Shimmer.fromColors(
                  highlightColor: Colors.grey[100]!,
                  enabled: true,
                  baseColor: Colors.grey[300]!,
                  direction: ShimmerDirection.ltr,
                  period: Duration(milliseconds: 600),
                  child: Container(
                    height: 10.h,
                    width: 150.w,
                    color: Colors.grey[100]!,
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
                Shimmer.fromColors(
                  highlightColor: Colors.grey[100]!,
                  enabled: true,
                  baseColor: Colors.grey[300]!,
                  direction: ShimmerDirection.ltr,
                  period: Duration(milliseconds: 800),
                  child: Container(
                    width: 150.w,
                    height: 20.h,
                    color: Colors.grey[100]!,
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                Shimmer.fromColors(
                  highlightColor: Colors.grey[100]!,
                  enabled: true,
                  baseColor: Colors.grey[300]!,
                  direction: ShimmerDirection.ltr,
                  period: Duration(milliseconds: 1000),
                  child: Container(
                    height: 56.h,
                    width: 125.w,
                    decoration: BoxDecoration(
                      color: Colors.grey[100]!,
                      borderRadius: BorderRadius.circular(
                        16.w,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -0,
          child: AnimatedContainer(
            duration: Duration(microseconds: 300),
            alignment: Alignment.centerRight,
            height: 101.h,
            width: 101.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: ImageSkeleton(
              width: 101.w,
              height: 101.h,
              borderRadius: BorderRadius.circular(101.w),
            ),
          ),
        ),
      ],
    );
  }
}
