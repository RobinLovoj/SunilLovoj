import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class MyOrderTabBar extends HookWidget {
  final Function(String type) onTabChange;
  const MyOrderTabBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    var _selectedTab = useState<int>(0);
    final tabWidth = MediaQuery.sizeOf(context).width / 2;
    final tablet = useListenable(isTablet);

    return SizedBox(
      width: double.maxFinite,
      height: 47.h,
      child: Stack(
        children: [
          // Background container
          Container(
            width: double.maxFinite,
            height: 47.h,
            decoration: BoxDecoration(
              color: AppColor.white,
            ),
          ),
          // Animated indicator
          AnimatedPositioned(
            right: _selectedTab.value == 1 ? 0 : tabWidth,
            top: 0,
            bottom: 0,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              width: tabWidth,
              height: 47.h,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide.none,
                  top: BorderSide(width: 5.w, color: AppColor.pinkButton),
                  left: BorderSide.none,
                  right: BorderSide.none,
                ),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(_selectedTab.value == 0 ? 12.r : 0),
                  topLeft: Radius.circular(_selectedTab.value == 1 ? 12.r : 0),
                  bottomLeft: Radius.zero,
                  bottomRight: Radius.zero,
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            left: _selectedTab.value == 1 ? 0 : tabWidth,
            top: 0,
            bottom: 0,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              width: tabWidth,
              height: 47.h,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide.none,
                  bottom: BorderSide(width: 5.w, color: AppColor.pinkButton),
                  left: BorderSide.none,
                  right: BorderSide.none,
                ),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(_selectedTab.value == 1 ? 40.r : 0),
                  bottomLeft: Radius.circular(_selectedTab.value == 0 ? 40.r : 0),
                  topLeft: Radius.zero,
                  topRight: Radius.zero,
                ),
              ),
            ),
          ),
          // Tab options
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // "Store" tab
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _selectedTab.value = 0;
                    onTabChange('b2b');
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 500),
                    height: 47.h,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    alignment: Alignment.center,
                    child: AnimatedDefaultTextStyle(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      style: TextStyle(
                        fontSize: tablet.value ? 20.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                        color: _selectedTab.value == 0 ? AppColor.pinkButton : AppColor.greyText.withValues(alpha: 0.5),
                      ),
                      child: Text("Store"),
                    ),
                  ),
                ),
              ),
              // "Lovoj" tab
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _selectedTab.value = 1;
                    onTabChange('b2c');
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 500),
                    height: 47.h,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    alignment: Alignment.center,
                    child: AnimatedDefaultTextStyle(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      style: TextStyle(
                        fontSize: tablet.value ? 20.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                        color: _selectedTab.value == 1 ? AppColor.pinkButton : AppColor.greyText.withValues(alpha: 0.5),
                      ),
                      child: Text("Lovoj"),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PointerTabShape extends ShapeBorder {
  final bool pointRight;

  // Adjust these for pointer size & shape
  final double pointerWidth;
  final double pointerHeight;

  PointerTabShape({
    required this.pointRight,
    this.pointerWidth = 12.0,
    this.pointerHeight = 6.0,
  });

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final path = Path();

    if (pointRight) {
      // Pointer on the top-right corner
      path.moveTo(rect.left, rect.top);
      path.lineTo(rect.right - pointerWidth, rect.top);
      path.lineTo(rect.right, rect.top - pointerHeight);
      path.lineTo(rect.right, rect.top + pointerHeight);
      path.lineTo(rect.right - pointerWidth, rect.top);
      path.lineTo(rect.right, rect.top);
      path.lineTo(rect.right, rect.bottom);
      path.lineTo(rect.left, rect.bottom);
      path.close();
    } else {
      // Pointer on the top-left corner
      path.moveTo(rect.left + pointerWidth, rect.top);
      path.lineTo(rect.left, rect.top - pointerHeight);
      path.lineTo(rect.left, rect.top + pointerHeight);
      path.lineTo(rect.left + pointerWidth, rect.top);
      path.lineTo(rect.left, rect.top);
      path.lineTo(rect.left, rect.bottom);
      path.lineTo(rect.right, rect.bottom);
      path.close();
    }

    return path;
  }

  // If you don't need a different inner path, just return the same as the outer path:
  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect, textDirection: textDirection);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    // The fill is handled by ShapeDecoration's color.
  }

  @override
  ShapeBorder scale(double t) => this;
}
