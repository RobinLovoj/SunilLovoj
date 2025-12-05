import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';

enum BorderRaidusType { All, Top }

class ReusableBottomNavigation extends HookWidget {
  final double? height;
  final Function(int index)? onTap;
  final int currentIndex;
  final bool enableRadius;
  final EdgeInsets? margin;
  final TextStyle? labelStyle;
  final TextStyle? unselectedLabelStyle;
  final Color? labelColor;
  final BorderRaidusType borderRadiusType;
  final List<ReusableBottomNavItem> items;
  final double centerButtonSize;

  const ReusableBottomNavigation({
    Key? key,
    this.height,
    required this.items,
    this.onTap,
    this.margin,
    this.currentIndex = 0,
    this.enableRadius = true,
    this.labelStyle,
    this.unselectedLabelStyle,
    this.labelColor,
    this.borderRadiusType = BorderRaidusType.All,
    this.centerButtonSize = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var _centerItem = useState<ReusableBottomNavItem?>(null);
    useEffect(() {
      Future.microtask(() {
        _centerItem.value = items.where((e) => e.isDocked).firstOrNull;
      });
      return null;
    }, [items]);

    // Default text styles.
    final defaultSelectedStyle = TextStyle(
      fontSize: 13.sp,
      color: labelColor ?? AppColor.pinkButton,
      fontWeight: FontWeight.w500,
      fontFamily: AppFont.poppins,
    );
    final defaultUnselectedStyle = TextStyle(
      fontSize: 13.sp,
      color: const Color(0xff979797),
      fontWeight: FontWeight.w500,
      fontFamily: AppFont.poppins,
    );

    // Merge custom styles into defaults.
    final mergedSelectedStyle = defaultSelectedStyle.merge(labelStyle);
    final mergedUnselectedStyle = defaultUnselectedStyle.merge(unselectedLabelStyle);

    // Global key for the whole container.
    final containerKey = useMemoized(() => GlobalKey(), []);
    // One GlobalKey per label to measure width.
    final labelKeys = useMemoized(
      () => List.generate(items.length, (_) => GlobalKey()),
      [items.length],
    );

    final indicatorLeft = useState<double>(0);
    final indicatorWidth = useState<double>(0);

    // Whenever the currentIndex changes, schedule a measurement.
    useEffect(() {
      // Wait for the frame to build.
      Future.microtask(() {
        if (currentIndex != items.indexWhere((e) => e.isDocked)) {
          // Get the container's RenderBox.
          final containerBox = containerKey.currentContext?.findRenderObject() as RenderBox?;
          final selectedKey = labelKeys[currentIndex];
          if (containerBox != null && selectedKey.currentContext != null) {
            final labelBox = selectedKey.currentContext!.findRenderObject() as RenderBox;
            // Get the label's position relative to the container.
            final labelPosition = labelBox.localToGlobal(Offset.zero, ancestor: containerBox);
            indicatorLeft.value = labelPosition.dx;
            indicatorWidth.value = labelBox.size.width;
          }
        }
      });
      return null;
    }, [currentIndex, labelKeys, containerKey]);

    return Container(
      key: containerKey,
      height: height ?? 75.h,
      margin: margin,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: enableRadius
            ? borderRadiusType == BorderRaidusType.All
                ? BorderRadius.circular(16.r)
                : BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  )
            : BorderRadius.zero,
        boxShadow: [
          BoxShadow(
            offset: const Offset(4, 0),
            blurRadius: 42,
            spreadRadius: -2,
            color: Colors.black.withAlpha(15),
          ),
          BoxShadow(
            offset: const Offset(-4, 0),
            blurRadius: 42,
            spreadRadius: -2,
            color: Colors.black.withAlpha(15),
          ),
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 42,
            spreadRadius: -2,
            color: Colors.black.withAlpha(15),
          ),
          BoxShadow(
            offset: const Offset(0, -4),
            blurRadius: 42,
            spreadRadius: -2,
            color: Colors.black.withAlpha(25),
          )
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final defaultFallbackWidth = 40.w;
          final itemWidth = (constraints.maxWidth / items.length);

          return Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: indicatorLeft.value != 0
                    ? indicatorLeft.value
                    : currentIndex * itemWidth + (itemWidth - defaultFallbackWidth) / 2,
                bottom: 0,
                child: Container(
                  width: indicatorWidth.value != 0 ? indicatorWidth.value : defaultFallbackWidth,
                  height: 2.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.center,
                      colors: [
                        AppColor.pinkButton.withValues(alpha: 0.15),
                        Colors.transparent,
                      ],
                      stops: const [0.1, 0.7],
                    ),
                    border: Border(
                      bottom: BorderSide(
                        width: 2.w,
                        color: AppColor.pinkButton,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.pinkButton.withValues(alpha: 0.4),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  final isSelected = index == currentIndex;
                  final iconColor = isSelected ? AppColor.pinkButton : const Color(0xff979797);

                  return item.isDocked
                      ? SizedBox(
                          width: defaultFallbackWidth,
                        )
                      : Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (onTap != null) {
                                onTap!(index);
                              }
                            },
                            child: Container(
                              color: Colors.transparent,
                              margin: item.isDocked ? EdgeInsets.only(bottom: 30.h) : EdgeInsets.zero,
                              child: AnimatedScale(
                                scale: isSelected ? 1.1 : 1.0,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconTheme(
                                      data: IconThemeData(color: iconColor),
                                      child: item.icon,
                                    ),
                                    if (item.label != null && !item.isDocked)
                                      Padding(
                                        padding: EdgeInsets.only(top: 4.h),
                                        child: Container(
                                          key: labelKeys[index],
                                          child: Text(
                                            item.label!,
                                            style: isSelected ? mergedSelectedStyle : mergedUnselectedStyle,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                }).toList(),
              ),
              if (_centerItem.value != null)
                Positioned(
                  left: items.indexWhere((e) => e.isDocked) * itemWidth + (itemWidth - centerButtonSize) / 2,
                  bottom: ((centerButtonSize) / 2),
                  child: GestureDetector(
                    onTap: () {
                      if (onTap != null) {
                        onTap!(-1);
                      }
                    },
                    child: _centerItem.value!.icon,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ReusableBottomNavItem {
  final Widget icon;
  final String? label;
  final bool isDocked;
  ReusableBottomNavItem({required this.icon, this.label, this.isDocked = false});
}
