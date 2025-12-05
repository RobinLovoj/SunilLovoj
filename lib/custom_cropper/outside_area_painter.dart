part of 'custom_cropper.dart';

class OutsideAreaPainter extends CustomPainter {
  final Rect cropRect;
  final double overlayOpacity;

  const OutsideAreaPainter(
    this.cropRect, {
    this.overlayOpacity = 0.6,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withValues(alpha:(overlayOpacity))
      ..style = PaintingStyle.fill;

    // Create a path for the outside area
    final path = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRect(cropRect);

    // Draw the semi-transparent overlay outside the crop area
    canvas.drawPath(
      Path.combine(PathOperation.difference, path, Path()..addRect(cropRect)),
      paint,
    );

    // Add a subtle border around the crop area
    final borderPaint = Paint()
      ..color = Colors.white.withValues(alpha:(0.8))
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawRect(cropRect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant OutsideAreaPainter oldDelegate) =>
      cropRect != oldDelegate.cropRect || overlayOpacity != oldDelegate.overlayOpacity;
}
