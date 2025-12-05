part of 'custom_cropper.dart';

class PreviewPainter extends CustomPainter {
  final ui.Image image;
  final Rect cropRect;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;

  const PreviewPainter({
    required this.image,
    required this.cropRect,
    this.borderRadius = 0,
    this.borderWidth = 0,
    this.borderColor = Colors.transparent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..filterQuality = FilterQuality.high
      ..isAntiAlias = true;

    final src = cropRect;
    final tileWidth = size.width / 3;
    final tileHeight = size.height / 3;

    // Save layer for rounded corners
    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Draw the tiled preview
    for (int row = 0; row < 3; row++) {
      for (int col = 0; col < 3; col++) {
        final dx = col * tileWidth;
        final dy = row * tileHeight;
        final dst = Rect.fromLTWH(dx, dy, tileWidth, tileHeight);
        canvas.drawImageRect(image, src, dst, paint);
      }
    }

    // Apply rounded corners if needed
    if (borderRadius > 0) {
      final clipPath = Path()
        ..addRRect(RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ));
      canvas.clipPath(clipPath);
    }

    // Draw border if needed
    if (borderWidth > 0) {
      final borderPaint = Paint()
        ..color = borderColor
        ..strokeWidth = borderWidth
        ..style = PaintingStyle.stroke
        ..isAntiAlias = true;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
        borderPaint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant PreviewPainter oldDelegate) =>
      cropRect != oldDelegate.cropRect ||
      image != oldDelegate.image ||
      borderRadius != oldDelegate.borderRadius ||
      borderWidth != oldDelegate.borderWidth ||
      borderColor != oldDelegate.borderColor;
}
