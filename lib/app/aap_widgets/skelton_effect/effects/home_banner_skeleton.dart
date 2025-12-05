part of '../skelton_effect.dart';

class HomeBannerSkeleton extends StatelessWidget {
  const HomeBannerSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: CustomCarousel(
        items: List.generate(3, (index) => const _BannerSkeletonItem()),
        height: 160.w,
        autoPlay: false,
        infiniteScroll: false,
        showPartialNextItem: false,
        itemSpacing: 12.w,
      ),
    );
  }
}

class _BannerSkeletonItem extends StatelessWidget {
  const _BannerSkeletonItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.circular(23.r),
      ),
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.h),
                    Container(
                      width: 100.w,
                      height: 16.h,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      width: 120.w,
                      height: 20.h,
                      color: Colors.white,
                    ),
                    SizedBox(height: 4.h),
                    Container(
                      width: 150.w,
                      height: 14.h,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      width: 80.w,
                      height: 11.h,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      width: 70.w,
                      height: 25.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ]),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 30.h),
              child: Container(
                height: 85.w,
                width: 142.w,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
