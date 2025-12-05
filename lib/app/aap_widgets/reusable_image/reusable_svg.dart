import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';

class ReusableSvg extends StatelessWidget {
  final String imageName;
  final BoxFit? fit;
  final double? height;
  final double? width;
  final Color? color;
  final Color? backgroundColor;
  final Color? splashColor;
  final void Function()? onTap;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsets? padding;
  const ReusableSvg(
      {super.key,
      required this.imageName,
      this.borderRadius,
      this.fit,
      this.height,
      this.color,
      this.backgroundColor,
      this.splashColor,
      this.onTap,
      this.padding,
      this.width});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      borderRadius: borderRadius ?? BorderRadius.circular(5.r),
      child: InkWell(
        splashColor: splashColor ?? Colors.transparent,
        onTap: onTap,
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: 2.w, vertical: 4.h),
          child: ClipRRect(
            borderRadius: borderRadius ?? BorderRadius.circular(5.r),
            child: SvgPicture.asset(
              imageName,
              fit: fit ?? BoxFit.none,
              height: height,
              width: width,
              colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
              placeholderBuilder: (context) => ReusableCircularProgress.circularProgressIndicator(),
            ),
          ),
        ),
      ),
    );
  }
}
