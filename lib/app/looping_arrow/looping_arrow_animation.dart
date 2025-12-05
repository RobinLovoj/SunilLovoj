import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class LoopingDownArrow extends HookWidget {
  final double? iconsSize;
  final Color? iconColor;
  LoopingDownArrow({super.key, this.iconsSize, this.iconColor});

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    final offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, 0.2),
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    ));

    return SlideTransition(
      position: offsetAnimation,
      child: Icon(
        Icons.arrow_forward_ios,
        size: iconsSize ?? (tablet.value ? 32.sp : 28.sp),
        color: iconColor ?? Colors.black,
      ),
    );
  }
}
