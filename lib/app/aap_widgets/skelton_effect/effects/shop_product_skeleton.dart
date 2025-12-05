part of '../skelton_effect.dart';
class ShopProductLoadingSekeleton extends HookWidget {
  const ShopProductLoadingSekeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.maxFinite,
          height: MediaQuery.sizeOf(context).height * 0.45,
          child: Stack(
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                period: Duration(milliseconds: 1000),
                child: Container(
                  width: double.maxFinite,
                  color: Colors.grey[300]!,
                  height: MediaQuery.sizeOf(context).height * 0.45,
                ),
              ),
              Positioned(
                top: 15,
                left: 15,
                child: ReusablebackButton(),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          period: Duration(milliseconds: 1000),
          child: Container(
            width: 150.w,
            height: 12.h,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            color: Colors.grey[300]!,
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
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            width: 170.w,
            height: 8.h,
            color: Colors.grey[300]!,
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          period: Duration(milliseconds: 1000),
          child: Container(
            width: 190.w,
            height: 20.h,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            color: Colors.grey[300]!,
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          period: Duration(milliseconds: 1000),
          child: Container(
            width: 190.w,
            height: 20.h,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            color: Colors.grey[300]!,
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          period: Duration(milliseconds: 1000),
          child: Container(
            width: double.maxFinite,
            height: 160.h,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            color: Colors.grey[300]!,
          ),
        ),
      ],
    );
  }
}
