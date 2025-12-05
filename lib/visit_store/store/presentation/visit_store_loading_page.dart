// ignore_for_file: must_be_immutable, override_on_non_overriding_member, unused_local_variable, deprecated_member_use_from_same_package

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_Searchbox/reusable_searchBox.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:shimmer/shimmer.dart';

class VisitStoreLoadingPage extends HookWidget {
  VisitStoreLoadingPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    return Scaffold(
      body: SingleChildScrollView(
        child: Shimmer.fromColors(
          child: Column(
            children: [
              ///////////  Visit Store Details Screen  \\\
              SizedBox(
                width: double.infinity,
                height: 450.h,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    CustomPaint(
                      size: Size(double.infinity, 400.h),
                      painter: RPSCustomPainter(),
                    ),
                    Positioned(
                      top: 320.h,
                      child: CircleAvatar(
                        backgroundColor: AppColor.white,
                        radius: 60.w,
                        child: ClipRRect(
                          child: ReusableImage(
                            boxFit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  Container(
                    child: ReusableSearchBox(
                      searchHint: 'Search',
                      onSearchTap: (query) {},
                      onSearchQuery: (value) {},
                      isFilter: true,
                      onFilterTap: () {},
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ReusableText(
                        text: 'Products for you',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff0E0E0E),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),
            ],
          ),
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
        ),
      ),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  // Dashed Line CustomDraw Path

  Path createDashedPath(Path originalPath, {required double gapLength, required double dashLength}) {
    final Path dashedPath = Path();
    for (final PathMetric metric in originalPath.computeMetrics()) {
      double start = 0.0;
      while (start < metric.length) {
        final double end = start + dashLength;
        dashedPath.addPath(metric.extractPath(start, end), Offset.zero);
        start += gapLength + dashLength;
      }
    }
    return dashedPath;
  }

  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width, 0);
    path_0.lineTo(0, 0);
    path_0.lineTo(0, size.height * 0.2293814);
    path_0.lineTo(size.width * 0.00004094897, size.height * 0.2293814);
    path_0.lineTo(size.width * 0.00004094897, size.height * 0.2368070);
    path_0.cubicTo(size.width * 0.00003664179, size.height * 0.2745490, size.width * 0.00003161718,
        size.height * 0.3122912, size.width * 0.00002659231, size.height * 0.3500335);
    path_0.cubicTo(size.width * 0.000001465769, size.height * 0.5387680, size.width * -0.00002366246,
        size.height * 0.7275155, size.width * 0.00004094897, size.height * 0.9162448);
    path_0.cubicTo(size.width * 0.00006679308, size.height * 0.9709304, size.width * 0.04547487, size.height * 1.005709,
        size.width * 0.09845513, size.height * 0.9943763);
    path_0.lineTo(size.width * 0.1000969, size.height * 0.9940258);
    path_0.cubicTo(size.width * 0.1698464, size.height * 0.9790670, size.width * 0.2396487, size.height * 0.9640954,
        size.width * 0.3097564, size.height * 0.9509175);
    path_0.cubicTo(size.width * 0.3149769, size.height * 0.9499304, size.width * 0.3190077, size.height * 0.9457191,
        size.width * 0.3198103, size.height * 0.9404175);
    path_0.cubicTo(size.width * 0.3329385, size.height * 0.8544356, size.width * 0.4091795, size.height * 0.7884407,
        size.width * 0.5012872, size.height * 0.7884407);
    path_0.cubicTo(size.width * 0.5931615, size.height * 0.7884407, size.width * 0.6692744, size.height * 0.8540696,
        size.width * 0.6826615, size.height * 0.9397423);
    path_0.cubicTo(size.width * 0.6835128, size.height * 0.9450954, size.width * 0.6876231, size.height * 0.9493325,
        size.width * 0.6929718, size.height * 0.9502423);
    path_0.cubicTo(size.width * 0.7622333, size.height * 0.9619381, size.width * 0.8309026, size.height * 0.9769613,
        size.width * 0.8992590, size.height * 0.9937268);
    path_0.cubicTo(size.width * 0.9547205, size.height * 1.007320, size.width * 0.9999487, size.height * 0.9721804,
        size.width * 0.9999744, size.height * 0.9151005);
    path_0.cubicTo(
        size.width, size.height * 0.6894871, size.width, size.height * 0.4638479, size.width, size.height * 0.2382366);
    path_0.lineTo(size.width, size.height * 0.2293814);
    path_0.lineTo(size.width, size.height * 0.2242528);
    path_0.lineTo(size.width, size.height * 0.2242268);
    path_0.lineTo(size.width, 0);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Color(0xffF4EFEC).withValues(alpha: 1.0);
    canvas.drawPath(path_0, paint_0_fill);

    Path path_1 = Path();
    path_1.moveTo(size.width * 0.8666667, size.height * 0.9858247);
    path_1.cubicTo(size.width * 0.8666667, size.height * 0.9858247, size.width * 0.9269231, size.height * 1.007639,
        size.width * 0.9666667, size.height * 0.9819588);
    path_1.cubicTo(size.width * 1.002564, size.height * 0.9587629, size.width, size.height * 0.9072165, size.width,
        size.height * 0.9072165);

    Paint paint_1_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.01025641;
    paint_1_stroke.color = Color(0xffE91D74).withValues(alpha: 1.0);
    paint_1_stroke.strokeCap = StrokeCap.round;
    canvas.drawPath(createDashedPath(path_1, gapLength: 6.0, dashLength: 2.0), paint_1_stroke);

    Path path_2 = Path();
    path_2.moveTo(size.width * 0.1359374, size.height * 0.9858247);
    path_2.cubicTo(size.width * 0.1359374, size.height * 0.9858247, size.width * 0.07568103, size.height * 1.007639,
        size.width * 0.03593744, size.height * 0.9819588);
    path_2.cubicTo(size.width * 0.00004006410, size.height * 0.9587629, size.width * 0.002604154,
        size.height * 0.9072165, size.width * 0.002604154, size.height * 0.9072165);

    Paint paint_2_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.01025641;
    paint_2_stroke.color = Color(0xffE91D74).withValues(alpha: 1.0);
    paint_2_stroke.strokeCap = StrokeCap.round;

    canvas.drawPath(createDashedPath(path_2, gapLength: 6.0, dashLength: 2.0), paint_2_stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
