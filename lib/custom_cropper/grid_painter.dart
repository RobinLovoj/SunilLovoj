part of 'custom_cropper.dart';

class GridPainter extends CustomPainter {
  final Color gridColor;
  final double strokeWidth;

  const GridPainter({
    this.gridColor = Colors.white,
    this.strokeWidth = 1.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor.withValues(alpha: (0.5))
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    // Draw border
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Draw vertical lines
    for (int i = 1; i < 3; i++) {
      final x = size.width * i / 3;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    // Draw horizontal lines
    for (int i = 1; i < 3; i++) {
      final y = size.height * i / 3;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) =>
      gridColor != oldDelegate.gridColor || strokeWidth != oldDelegate.strokeWidth;
}
