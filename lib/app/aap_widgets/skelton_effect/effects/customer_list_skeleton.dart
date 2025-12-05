part of '../skelton_effect.dart';

class CustomerListSkeleton extends HookWidget {
  CustomerListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          period: Duration(milliseconds: 1000),
          child: Container(
            width: double.maxFinite,
            height: 80.h,
            decoration: BoxDecoration(
              color: Colors.grey[300]!,
              borderRadius: BorderRadius.circular(10.w),
              border: Border.all(
                width: 1.w,
                color: Color(0xffE8E6EA),
              ),
            ),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              period: Duration(milliseconds: 1000),
              child: Padding(
                padding: EdgeInsets.only(right: 13.w, top: 13.w, bottom: 13.w),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  period: Duration(milliseconds: 1000),
                  child: Container(
                    width: 95.w,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 20.w,
                          height: 20.h,
                          child: Container(),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        Container(
                          alignment: Alignment.center,
                          width: 45.w,
                          height: 45.h,
                          child: Container(
                            height: 10.h,
                            width: 20.w,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
