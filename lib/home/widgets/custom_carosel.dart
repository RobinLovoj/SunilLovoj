import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/app_color/app_color.dart';

enum IndicatorAlignment { left, center, right }

class CustomCarousel extends HookWidget {
  final List<Widget> items;
  final double height;
  final Duration autoPlayDuration;
  final bool autoPlay;
  final bool infiniteScroll;
  final double itemSpacing;
  final IndicatorAlignment indicatorAlignment;
  final double activeIndicatorWidth;
  final bool showPartialNextItem;

  const CustomCarousel({
    Key? key,
    required this.items,
    this.height = 200,
    this.autoPlay = false,
    this.infiniteScroll = true,
    this.autoPlayDuration = const Duration(seconds: 3),
    this.itemSpacing = 8.0,
    this.indicatorAlignment = IndicatorAlignment.center,
    this.activeIndicatorWidth = 12.0,
    this.showPartialNextItem = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return SizedBox(height: height);
    final screenWidth = MediaQuery.of(context).size.width;
    final controller = usePageController(viewportFraction: showPartialNextItem ? 0.85 : 1.0);
    final currentPage = useState(0);

    useEffect(() {
      if (!autoPlay) return null;
      final timer = Timer.periodic(autoPlayDuration, (_) {
        final nextPage = (currentPage.value + 1) % items.length;
        controller.animateToPage(nextPage, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
      });
      return timer.cancel;
    }, [autoPlay, autoPlayDuration, items.length]);

    useEffect(() {
      void listener() {
        final page = controller.page?.round() ?? 0;
        currentPage.value = page % items.length;
      }

      controller.addListener(listener);
      return () => controller.removeListener(listener);
    }, [controller]);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: height,
          width: screenWidth,
          child: PageView.builder(
            controller: controller,
            itemCount: infiniteScroll ? null : items.length,
            itemBuilder: (context, index) {
              final item = items[index % items.length];
              return Align(
                alignment: Alignment.centerLeft,
                child: Padding(padding: EdgeInsets.symmetric(horizontal: itemSpacing / 2), child: item),
              );
            },
          ),
        ),
        SizedBox(height: 8.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: itemSpacing / 2),
          child: Align(
            alignment: _mapAlignment(indicatorAlignment),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(items.length, (index) {
                final isActive = index == currentPage.value;
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: isActive ? activeIndicatorWidth : 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: isActive ? AppColor.pinkButton : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }

  Alignment _mapAlignment(IndicatorAlignment? alignment) {
    switch (alignment) {
      case IndicatorAlignment.left:
        return Alignment.centerLeft;
      case IndicatorAlignment.right:
        return Alignment.centerRight;
      case IndicatorAlignment.center:
      default:
        return Alignment.center;
    }
  }
}
