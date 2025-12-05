import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/quick_order/model/drawing_point.dart';

class DrawingRoomScreen extends StatefulWidget {
  final String? imagePath;
  final bool addBackgroundColor;
  final bool isSignature;

  const DrawingRoomScreen({
    Key? key,
    this.imagePath,
    this.addBackgroundColor = false,
    this.isSignature = false,
  }) : super(key: key);

  @override
  State<DrawingRoomScreen> createState() => _DrawingRoomScreenState();
}

class _DrawingRoomScreenState extends State<DrawingRoomScreen> {
  final List<Color> availableColors = [
    Colors.black,
    Colors.red,
    Colors.amber,
    Colors.blue,
    Colors.green,
    Colors.brown,
  ];

  List<DrawingPoint> historyDrawingPoints = [];
  List<DrawingPoint> drawingPoints = [];
  double imageOffsetY = 0.0;
  double imageOffsetX = 0.0;

  Color selectedColor = Colors.black;
  double selectedWidth = 2.0;
  DrawingPoint? currentDrawingPoint;
  ui.Image? image;

  final GlobalKey canvasGlobalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.imagePath != null) {
      _handleImage(widget.imagePath!);
    }
    // Set default signature width
    if (widget.isSignature) {
      selectedWidth = 3.0;
    }
  }

  void _handleImage(String imagePath) async {
    final byteData = await File(imagePath).readAsBytes();
    final codec = await ui.instantiateImageCodec(byteData);
    final frameInfo = await codec.getNextFrame();
    setState(() {
      image = frameInfo.image;
      imageOffsetY = MediaQuery.of(context).padding.top;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isSignature ? Colors.grey.shade50 : Colors.white,
      body: Column(
        children: [
          /// Top App Bar
          Container(
            padding: EdgeInsets.only(
              top: (MediaQuery.of(context).padding.top + 8).h,
              bottom: 12.h,
              left: 16.w,
              right: 16.w,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.shade200,
                  width: 1.w,
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
                if (!widget.isSignature) SizedBox(width: 16.w),
                if (widget.isSignature)
                  Expanded(
                    child: Center(
                      child: Column(
                        children: [
                          Text(
                            "Signature Pad",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Container(
                            width: 120.w,
                            height: 4.h,
                            decoration: BoxDecoration(
                              color: AppColor.pinkButton,
                              borderRadius: BorderRadius.circular(2.r),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: availableColors.map((color) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: ColorChoice(
                              color: color,
                              isSelected: selectedColor == color,
                              onTap: () => setState(() => selectedColor = color),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                if (!widget.isSignature)
                  IconButton(
                    icon: Icon(
                      Feather.camera,
                      color: AppColor.pinkButton,
                      size: 24.sp,
                    ),
                    onPressed: _pickImage,
                  ),
              ],
            ),
          ),

          /// Main Content Area
          Expanded(
            child: widget.isSignature ? _buildSignatureUI() : _buildDrawingUI(),
          ),

          /// Bottom Controls
          if (!widget.isSignature) _buildDrawingControls(),
          if (widget.isSignature) _buildSignatureControls(),
        ],
      ),
    );
  }

  Widget _buildSignatureUI() {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        children: [
          SizedBox(height: 20.h),
          Text(
            "Draw your signature below",
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 32.h),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: Colors.grey.shade300,
                  width: 2.w,
                  style: BorderStyle.solid,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Container(
                margin: EdgeInsets.all(16.w),
                child: CustomPaint(
                  painter: DashedBorderPainter(),
                  child: GestureDetector(
                    onPanStart: _onPanStart,
                    onPanUpdate: _onPanUpdate,
                    onPanEnd: _onPanEnd,
                    child: RepaintBoundary(
                      key: canvasGlobalKey,
                      child: CustomPaint(
                        painter: DrawingPainter(
                          drawingPoints: drawingPoints,
                          image: image,
                          offsetX: imageOffsetX,
                          offsetY: imageOffsetY,
                          addBackgroundColor: widget.addBackgroundColor,
                        ),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildDrawingUI() {
    return GestureDetector(
      onPanStart: _onPanStart,
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: RepaintBoundary(
        key: canvasGlobalKey,
        child: CustomPaint(
          painter: DrawingPainter(
            drawingPoints: drawingPoints,
            image: image,
            offsetX: imageOffsetX,
            offsetY: imageOffsetY,
            addBackgroundColor: widget.addBackgroundColor,
          ),
          child: Container(color: Colors.transparent),
        ),
      ),
    );
  }

  Widget _buildSignatureControls() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
            width: 1.w,
          ),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.pinkButton,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                elevation: 0,
              ),
              onPressed: drawingPoints.isEmpty ? null : _saveDrawing,
              child: Text(
                'Confirm Signature',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 16.h),
              ),
              onPressed: _clearSignature,
              child: Text(
                'Clear Signature',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }

  Widget _buildDrawingControls() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Colors.grey.shade200,
            width: 1.w,
          ),
        ),
      ),
      child: Column(
        children: [
          /// Brush Size Slider
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              children: [
                Icon(Icons.brush, size: 20.sp, color: Colors.grey.shade600),
                SizedBox(width: 12.w),
                Expanded(
                  child: Slider(
                    value: selectedWidth,
                    min: 1,
                    max: 20,
                    activeColor: AppColor.pinkButton,
                    inactiveColor: Colors.grey.shade300,
                    onChanged: (value) => setState(() => selectedWidth = value),
                  ),
                ),
                Text(
                  '${selectedWidth.toInt()}px',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ControlButton(
                icon: Icons.undo,
                onPressed: _undo,
              ),
              _ControlButton(
                icon: Icons.redo,
                onPressed: _redo,
              ),
              SizedBox(
                width: 120.w,
                height: 37.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.pinkButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                  onPressed: _saveDrawing,
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.h,
          )
        ],
      ),
    );
  }

  void _onPanStart(DragStartDetails details) {
    setState(() {
      currentDrawingPoint = DrawingPoint(
        id: DateTime.now().microsecondsSinceEpoch,
        offsets: [details.localPosition],
        color: widget.isSignature ? AppColor.pinkButton : selectedColor,
        width: selectedWidth,
      );
      drawingPoints.add(currentDrawingPoint!);
      historyDrawingPoints = List.of(drawingPoints);
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      if (currentDrawingPoint == null) return;
      currentDrawingPoint = currentDrawingPoint!.copyWith(
        offsets: [...currentDrawingPoint!.offsets, details.localPosition],
      );
      drawingPoints.last = currentDrawingPoint!;
      historyDrawingPoints = List.of(drawingPoints);
    });
  }

  void _onPanEnd(DragEndDetails _) {
    currentDrawingPoint = null;
  }

  void _undo() {
    if (drawingPoints.isNotEmpty) {
      setState(() => drawingPoints.removeLast());
    }
  }

  void _redo() {
    if (drawingPoints.length < historyDrawingPoints.length) {
      setState(() {
        drawingPoints.add(historyDrawingPoints[drawingPoints.length]);
      });
    }
  }

  void _clearSignature() {
    setState(() {
      drawingPoints.clear();
      historyDrawingPoints.clear();
    });
  }

  void _pickImage() {
    ReusableImagePicker().imagePicker(context: context).then((file) {
      if (file != null) _handleImage(file);
    });
  }

  Future<void> _saveDrawing() async {
    final pngBytes = await getBytes();
    if (pngBytes != null && mounted) {
      Navigator.of(context).pop(pngBytes);
    }
  }

  Future<Uint8List?> getBytes() async {
    try {
      final boundary = canvasGlobalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      debugPrint('Error capturing image: $e');
      return null;
    }
  }
}

class ColorChoice extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const ColorChoice({
    required this.color,
    required this.isSelected,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32.w,
        height: 32.w,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 3.w) : null,
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: color.withValues(alpha: 0.5),
                blurRadius: 4,
                spreadRadius: 2,
              ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _ControlButton({
    required this.icon,
    required this.onPressed,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: 24.sp),
      style: IconButton.styleFrom(
        backgroundColor: Colors.grey.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.all(12.w),
      ),
      onPressed: onPressed,
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 4.0;
    const cornerRadius = 8.0;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          const Radius.circular(cornerRadius),
        ),
      );

    final dashPath = Path();
    for (final pathMetric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final nextDistance = distance + dashWidth;
        final extractPath = pathMetric.extractPath(
          distance,
          nextDistance > pathMetric.length ? pathMetric.length : nextDistance,
        );
        dashPath.addPath(extractPath, Offset.zero);
        distance = nextDistance + dashSpace;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DrawingPainter extends CustomPainter {
  final List<DrawingPoint> drawingPoints;
  final ui.Image? image;
  final double offsetX;
  final double offsetY;
  final bool addBackgroundColor;

  DrawingPainter({
    required this.drawingPoints,
    required this.image,
    required this.offsetX,
    required this.offsetY,
    required this.addBackgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Clip the canvas to the size bounds to prevent overflow
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, size.height));

    if (image != null) {
      canvas.drawImage(
        image!,
        Offset(
          size.width / 2 - image!.width / 2 + offsetX,
          size.height / 2 - image!.height / 2 + offsetY,
        ),
        Paint(),
      );
    }

    for (var drawingPoint in drawingPoints) {
      final paint = Paint()
        ..color = drawingPoint.color
        ..isAntiAlias = true
        ..strokeWidth = drawingPoint.width
        ..strokeCap = StrokeCap.round;

      for (var i = 0; i < drawingPoint.offsets.length - 1; i++) {
        final current = drawingPoint.offsets[i];
        final next = drawingPoint.offsets[i + 1];

        if (addBackgroundColor) {
          canvas.drawColor(Colors.white, BlendMode.dst);
        }

        canvas.drawLine(current, next, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
