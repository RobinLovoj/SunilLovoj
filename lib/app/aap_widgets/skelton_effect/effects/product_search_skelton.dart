part of '../skelton_effect.dart';

class ShimmerEffect extends HookWidget {
  final double width;
  final double height;
  final double borderRadius;
  final EdgeInsets margin;

  const ShimmerEffect({
    Key? key,
    required this.width,
    required this.height,
    this.borderRadius = 4.0,
    this.margin = EdgeInsets.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class ProductSearchShimmer extends StatelessWidget {
  const ProductSearchShimmer({
    Key? key,
    this.isTablet = false,
  }) : super(key: key);

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header shimmer
          Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ShimmerEffect(
                  width: 150.w,
                  height: isTablet ? 20.h : 16.h,
                  borderRadius: 4.r,
                ),
                ShimmerEffect(
                  width: 80.w,
                  height: isTablet ? 32.h : 28.h,
                  borderRadius: 20.r,
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          // Grid shimmer
          GridView.builder(
            itemCount: 6, // Number of shimmer items
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isTablet ? 4 : 3,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 20.h,
              childAspectRatio: isTablet ? 0.75 : 0.95,
            ),
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    width: 1.w,
                    color: Colors.grey.withValues(alpha: 0.15),
                  ),
                ),
                child: Column(
                  children: [
                    // Image shimmer
                    Expanded(
                      flex: 2,
                      child: Container(
                        width: double.infinity,
                        child: ShimmerEffect(
                          width: double.infinity,
                          height: double.infinity,
                          borderRadius: 12.r,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    // Text shimmer
                    ShimmerEffect(
                      width: double.infinity,
                      height: isTablet ? 16.h : 13.h,
                      borderRadius: 4.r,
                      margin: EdgeInsets.only(bottom: 4.h),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
