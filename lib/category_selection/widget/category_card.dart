import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/category_selection/widget/show_data_alert.dart';

class CategoryCircleWidget extends HookWidget {
  final String title;
  final String? subtitle;
  final String iconpath;
  final String iconOverflowpath;
  const CategoryCircleWidget({
    required this.title,
    required this.iconpath,
    required this.iconOverflowpath,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState(0);

    var _getImageListForCategory = useCallback((String title) {
      switch (title.toLowerCase()) {
        case 'designer':
          return designerImageList;
        case 'fabric':
          return fabricImageList;
        case 'factory':
          return factoryImageList;
        default:
          return accessoriesImageList;
      }
    }, []);

    return GestureDetector(
      onTap: () {
        ShowDataAlert.showDataAlert(
          context: context,
          title: title,
          imageList: _getImageListForCategory(title),
          subtexts: subtitle,
          index: selectedIndex,
        );
        // if (title == 'Stylist') {
        //   context.push('${AppRouteName.stylistPage}/stylish');
        // } else {
        //   context.push('${AppRouteName.flipCardRouteName}/$title');
        // }
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100.r),
        child: Container(
          width: 160.w,
          height: 160.w,
          decoration: BoxDecoration(
            color: AppColor.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                blurRadius: 10.r,
                spreadRadius: 0.r,
                offset: Offset(0, 1),
                color: Colors.black.withValues(alpha: 0.3),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned(
                top: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100.r),
                  child: ReusableImage(
                    assetsImageName: iconpath,
                    reusableImageType: ReusableImageType.Assets,
                    width: 101.w,
                    height: 108.h,
                    boxFit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned.fill(
                top: (subtitle?.length ?? 0) > 30 ? -5.h : 0.h,
                child: SmoothRandomWave(),
              ),
              Positioned(
                bottom: (subtitle?.length ?? 0) > 30 ? 8.h : 18.h,
                child: Column(
                  children: [
                    ReusableText(
                      text: title,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.white,
                    ),
                    SizedBox(
                      width: 90.w,
                      child: ReusableText(
                        text: subtitle,
                        fontSize: 10.sp,
                        textAlign: TextAlign.center,
                        maxLines: (subtitle?.length ?? 0) > 28 ? 3 : 2,
                        fontWeight: FontWeight.w500,
                        color: AppColor.white,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class SmoothRandomWave extends HookWidget {
  const SmoothRandomWave({super.key});

  @override
  Widget build(BuildContext context) {
    const wavePoints = 6;
    const minAmplitude = 20.0;
    const maxAmplitude = 35.0;

    final controller = useAnimationController(
      duration: const Duration(seconds: 3),
    );

    useEffect(() {
      controller.repeat();
      return () {
        if (controller.isAnimating) {
          try {
            controller.stop();
          } catch (e) {
            debugPrint("Error Stoping Animation $e");
          }
        }
      };
    }, [controller]);

    final phaseAnimation = useMemoized(
      () => Tween<double>(
        begin: 0.0,
        end: 2 * pi,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.linear,
      )),
      [controller],
    );

    final phase = useValueListenable(phaseAnimation);

    final amplitudes = useMemoized(() {
      final amps = <double>[];
      for (int i = 0; i < wavePoints; i++) {
        final x = (i / (wavePoints - 1)) * 4 * pi;
        final amplitude = minAmplitude + (maxAmplitude - minAmplitude) * (0.5 + 0.5 * sin(x + phase));
        amps.add(amplitude);
      }
      return amps;
    }, [phase]);

    return ClipPath(
      clipper: OscillatingWaveClipper(amplitudes),
      child: Container(
        width: double.infinity,
        height: 120.h,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColor.pinkButton.withValues(alpha: 0.6),
              AppColor.pinkButton,
              // Color(0xffF0FFFF).withValues(alpha: 0.6),
              // Color(0xffF0FFFF),
            ],
          ),
        ),
      ),
    );
  }
}

class OscillatingWaveClipper extends CustomClipper<Path> {
  final List<double> amplitudes;

  OscillatingWaveClipper(this.amplitudes);

  @override
  Path getClip(Size size) {
    final path = Path();

    if (amplitudes.isEmpty) {
      // Return a simple rectangle if no amplitudes
      path.addRect(Rect.fromLTWH(0, 0, size.width, size.height));
      return path;
    }

    final segmentWidth = size.width / (amplitudes.length - 1);
    final baseY = size.height * 0.7; // Wave baseline

    // Start from bottom-left
    path.moveTo(0, size.height);
    path.lineTo(0, baseY - amplitudes[0]);

    // Create smooth wave using cubic bezier curves
    for (int i = 0; i < amplitudes.length - 1; i++) {
      final x1 = i * segmentWidth;
      final x2 = (i + 1) * segmentWidth;
      final y1 = baseY - amplitudes[i];
      final y2 = baseY - amplitudes[i + 1];

      // Control points for smooth cubic curve
      final cp1x = x1 + segmentWidth * 0.5;
      final cp1y = y1;
      final cp2x = x2 - segmentWidth * 0.5;
      final cp2y = y2;

      path.cubicTo(cp1x, cp1y, cp2x, cp2y, x2, y2);
    }

    // Complete the path to fill the entire bottom area
    path.lineTo(size.width, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return oldClipper is OscillatingWaveClipper && !_listEquals(oldClipper.amplitudes, amplitudes);
  }

  bool _listEquals(List<double> a, List<double> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if ((a[i] - b[i]).abs() > 0.001) return false;
    }
    return true;
  }
}
