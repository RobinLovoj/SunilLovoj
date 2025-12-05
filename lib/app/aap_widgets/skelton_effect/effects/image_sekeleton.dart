part of '../skelton_effect.dart';

class ImageSkeleton extends HookWidget {
  final double? width;
  final double? height;
  final BorderRadiusGeometry? borderRadius;

  ImageSkeleton({
    required this.width,
    required this.height,
    required this.borderRadius,
  });
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      highlightColor: Colors.grey[100]!,
      baseColor: Colors.grey[300]!,
      enabled: true,
      direction: ShimmerDirection.ltr,
      period: Duration(milliseconds: 800),
      child: Container(
        height: height ?? 0,
        width: width ?? 0,
        decoration: BoxDecoration(
          color: Colors.grey[100]!,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}
