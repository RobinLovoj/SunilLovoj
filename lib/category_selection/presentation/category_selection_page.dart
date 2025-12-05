import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_exit/showExitPopup.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/auth/bloc/auth_bloc_bloc.dart';
import 'package:lovoj/auth/state/auth_bloc_state.dart';
import 'package:lovoj/category_selection/widget/category_card.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class CategorySelectionPage extends HookWidget {
  CategorySelectionPage({super.key});

  static const _catImages = [
    'assets/images/designerCatImg.png',
    'assets/images/fabricCatImg.png',
    'assets/images/stylistCatImg.png',
    'assets/images/accessoriesCatImg.png',
    'assets/images/factoryCatImg.png',
    'assets/images/moving_wave.png',
  ];

  static const _titles = ['Designer', 'Fabric', 'Stylist', 'Accessories', 'Factory'];
  static const _subtitles = [
    'Tailor/Boutique/Sartorial/Alteration',
    'Manufacturer/Wholesaler/Retailer',
    'Full-time/Freelancer',
    'Manufacturer/Wholesaler/Retailer',
    'Manufacturer/Warehouse/Producer',
  ];

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);

    final size = MediaQuery.of(context).size;
    final scaleFactor = useMemoized(() {
      if (tablet.value) return 1.35;
      return 1.0;
    }, [size, tablet.value]);

    final baseDotCount = 7;
    final dynamicDotCount = (baseDotCount * scaleFactor).round().clamp(5, 10);
    final dynamicSpacing = 8.w * scaleFactor;

    final topLeftAnimCtrl = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    final bottomLeftAnimCtrl = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    final topRightAnimCtrl = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    final bottomRightAnimCtrl = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    final positions = useMemoized(() {
      final centerX = size.width / 2;
      final centerY = size.height / 2;

      return {
        'topLeft': Offset(centerX * 0.5, centerY * 0.8),
        'bottomLeft': Offset(centerX * 0.4, centerY * 1.25),
        'topRight': Offset(centerX * 1.05, centerY * 0.8),
        'bottomRight': Offset(centerX * 1.04, centerY * 1.25),
      };
    }, [size]);

    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) => didPop ? null : showExitPopup(context),
        child: BlocConsumer<AuthBlocBloc, AuthBlocState>(
          listener: (_, __) {},
          builder: (context, _) {
            return Stack(
              children: [
                Positioned.fill(
                  child: ReusableImage(
                    assetsImageName: PngImages.stylistBack,
                    reusableImageType: ReusableImageType.Assets,
                    boxFit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: positions['topLeft']!.dx,
                  top: positions['topLeft']!.dy,
                  child: Transform.rotate(
                    angle: 4.2,
                    child: _CustomDotConnector(
                      controller: topLeftAnimCtrl,
                      dotCount: dynamicDotCount,
                      dotSize: 6.w,
                      spacing: dynamicSpacing,
                      color: AppColor.pinkButton.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Positioned(
                  left: positions['bottomLeft']!.dx,
                  top: positions['bottomLeft']!.dy,
                  child: Transform.rotate(
                    angle: 2.2,
                    child: _CustomDotConnector(
                      controller: bottomLeftAnimCtrl,
                      dotCount: dynamicDotCount,
                      dotSize: 6.w,
                      spacing: dynamicSpacing,
                      color: AppColor.pinkButton.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Positioned(
                  left: positions['topRight']!.dx,
                  top: positions['topRight']!.dy,
                  child: Transform.rotate(
                    angle: 5.2,
                    child: _CustomDotConnector(
                      controller: topRightAnimCtrl,
                      dotCount: dynamicDotCount,
                      dotSize: 6.w,
                      spacing: dynamicSpacing,
                      color: AppColor.pinkButton.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Positioned(
                  left: positions['bottomRight']!.dx,
                  top: positions['bottomRight']!.dy,
                  child: Transform.rotate(
                    angle: 0.9,
                    child: _CustomDotConnector(
                      controller: bottomRightAnimCtrl,
                      dotCount: dynamicDotCount,
                      dotSize: 6.w,
                      spacing: dynamicSpacing,
                      color: AppColor.pinkButton.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: tablet.value ? 84.w : 24.w,
                      vertical: tablet.value ? 26.h : 16.h,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildCategoryCard(2, scaleFactor),
                            _buildCategoryCard(1, scaleFactor),
                          ],
                        ),
                        SizedBox(height: 40.h),
                        _buildCategoryCard(0, scaleFactor),
                        SizedBox(height: 40.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildCategoryCard(3, scaleFactor),
                            _buildCategoryCard(4, scaleFactor),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoryCard(int index, double scaleFactor) {
    return Transform.scale(
      scale: scaleFactor,
      child: CategoryCircleWidget(
        title: _titles[index],
        subtitle: _subtitles[index],
        iconpath: _catImages[index],
        iconOverflowpath: _catImages[5],
      ),
    );
  }
}

class _CustomDotConnector extends HookWidget {
  final AnimationController controller;
  final int dotCount;
  final double dotSize;
  final double spacing;
  final Color color;

  const _CustomDotConnector({
    required this.controller,
    required this.dotCount,
    required this.dotSize,
    required this.spacing,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final animation = useMemoized(
      () => Tween(begin: 0.0, end: 1.0).animate(controller),
      [controller],
    );

    return SizedBox(
      width: dotSize * dotCount + spacing * (dotCount - 1),
      height: dotSize * 2,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          return CustomPaint(
            painter: _DotConnectorPainter(
              progress: animation.value,
              dotCount: dotCount,
              dotSize: dotSize,
              spacing: spacing,
              color: color,
            ),
          );
        },
      ),
    );
  }
}

class _DotConnectorPainter extends CustomPainter {
  final double progress;
  final int dotCount;
  final double dotSize;
  final double spacing;
  final Color color;

  _DotConnectorPainter({
    required this.progress,
    required this.dotCount,
    required this.dotSize,
    required this.spacing,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final totalWidth = (dotSize * dotCount) + (spacing * (dotCount - 1));
    final startX = (size.width - totalWidth) / 2;
    final centerY = size.height / 2;

    // Draw faint connecting line
    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.2)
      ..strokeWidth = 1.0;
    canvas.drawLine(
      Offset(startX, centerY),
      Offset(startX + totalWidth, centerY),
      linePaint,
    );

    // Draw blinking dots in sequence
    for (int i = 0; i < dotCount; i++) {
      final x = startX + i * (dotSize + spacing);
      final y = centerY;

      // Calculate dot visibility based on progress and position
      final dotVisibility = 1.0 - (2 * (progress - (i / dotCount)).abs()).clamp(0.0, 1.0);

      if (dotVisibility > 0) {
        paint.color = color.withValues(alpha: dotVisibility * 0.6);
        canvas.drawCircle(
          Offset(x, y),
          dotSize / 2,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotConnectorPainter oldDelegate) {
    return progress != oldDelegate.progress ||
        dotCount != oldDelegate.dotCount ||
        dotSize != oldDelegate.dotSize ||
        spacing != oldDelegate.spacing ||
        color != oldDelegate.color;
  }
}
