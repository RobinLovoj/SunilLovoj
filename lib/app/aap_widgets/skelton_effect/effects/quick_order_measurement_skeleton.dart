part of '../skelton_effect.dart';

class QuickOrderMeasurmentSkeleton extends HookWidget {
  QuickOrderMeasurmentSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 630.h,
      margin: EdgeInsets.all(12.w),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.w),
        border: Border.all(
          width: 1.w,
          color: Colors.grey[300]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: Duration(milliseconds: 1000),
            child: Container(
              height: 38.w,
              width: 120.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6.w),
                color: Colors.grey[300]!,
                border: Border.all(
                  width: 1.w,
                  color: Colors.grey[300]!,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      period: Duration(milliseconds: 1000),
                      child: Container(
                        height: 20.w,
                        width: 80.w,
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6.w),
                          color: Colors.grey[300]!,
                          border: Border.all(
                            width: 1.w,
                            color: Colors.grey[300]!,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ImageSkeleton(
                          height: 79.w,
                          width: 79.w,
                          borderRadius: BorderRadius.circular(16.w),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          period: Duration(milliseconds: 1000),
                          child: Container(
                            height: 20.h,
                            width: 60.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.w),
                              color: Colors.grey[300]!,
                              border: Border.all(
                                width: 1.w,
                                color: Colors.grey[300]!,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          period: Duration(milliseconds: 1000),
                          child: Container(
                            height: 20.h,
                            width: 60.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.w),
                              color: Colors.grey[300]!,
                              border: Border.all(
                                width: 1.w,
                                color: Colors.grey[300]!,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          period: Duration(milliseconds: 1000),
                          child: Container(
                            height: 20.h,
                            width: 60.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.w),
                              color: Colors.grey[300]!,
                              border: Border.all(
                                width: 1.w,
                                color: Colors.grey[300]!,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(
              height: 10.h,
            ),
            itemCount: 4,
          ),
        ],
      ),
    );
  }
}
