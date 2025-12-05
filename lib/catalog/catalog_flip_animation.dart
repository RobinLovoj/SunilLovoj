import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FlipBook extends HookWidget {
  final Size containerSize;
  final Size bookSize;
  final Color? bookInColor;
  final Color? bookOutColor;
  final Color? bookdividerColor;
  final List<Widget> pages; 
  final double? scaleAspect;

  const FlipBook({
    required this.containerSize,
    required this.bookSize,
    this.bookInColor,
    this.bookOutColor,
    this.bookdividerColor,
    required this.pages,
    this.scaleAspect,
  });

  @override
  Widget build(BuildContext context) {
    final vSync = useSingleTickerProvider();
    final animationController = useAnimationController(
      duration: Duration(milliseconds: 700),
      vsync: vSync,
    );

    final currentPage = useState(0);

    void _flipPage() {
      if (currentPage.value < pages.length) {
        animationController.forward(from: 0.0);
        currentPage.value++;
      } else {
        currentPage.value = 0;
        animationController.reset();
      }
    }

    return GestureDetector(
      onTap: _flipPage,
      child: SizedBox(
        width: containerSize.width,
        height: containerSize.height,
        child: Stack(
          children: [
            Container(
              width: bookSize.width,
              height: bookSize.height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(6.r),
                  bottomRight: Radius.circular(6.r),
                  topLeft: Radius.circular(4.r),
                  bottomLeft: Radius.circular(4.r),
                ),
                color: bookInColor ?? Colors.green,
              ),
              child: currentPage.value == 0
                  ? pages[0] 
                  : null,
            ),
            if (currentPage.value > 0)
              AnimatedBuilder(
                animation: animationController,
                builder: (context, child) {
                  final flipAngle = Tween<double>(begin: 0.0, end: 3.14)
                      .animate(CurvedAnimation(
                        parent: animationController,
                        curve: Curves.easeInOut,
                      ))
                      .value;

                  return Transform(
                    alignment: Alignment.centerLeft,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(flipAngle),
                    child: Container(
                      width: bookSize.width,
                      height: bookSize.height,
                      decoration: BoxDecoration(
                        color: bookOutColor ?? Colors.red,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(6.r),
                          bottomRight: Radius.circular(6.r),
                          topLeft: Radius.circular(4.r),
                          bottomLeft: Radius.circular(4.r),
                        ),
                      ),
                      child: flipAngle >= 3.14 / 2
                          ? pages[currentPage.value % pages.length] 
                          : pages[(currentPage.value - 1) % pages.length], 
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
