part of 'custom_cropper.dart';

final Map<String, List<double>> _filters = {
  'None': [1, 1, 1],
  'Vivid': [1.2, 1.2, 1.1],
  'Cool': [0.9, 1, 1.2],
  'Warm': [1.2, 1.1, 0.9],
  'Mono': [0.33, 0.33, 0.33],
};

bool _isRectWithinBounds(Rect rect, ui.Image? image) {
  return rect.left >= 0 &&
      rect.top >= 0 &&
      rect.right <= image!.width.toDouble() &&
      rect.bottom <= image.height.toDouble();
}

List<double> _enhanceColorMatrixForP3(List<double> originalMatrix) {
  return [
    originalMatrix[0] * 1.1,
    originalMatrix[1],
    originalMatrix[2],
    originalMatrix[3],
    originalMatrix[4],
    originalMatrix[5],
    originalMatrix[6] * 1.1,
    originalMatrix[7],
    originalMatrix[8],
    originalMatrix[9],
    originalMatrix[10],
    originalMatrix[11],
    originalMatrix[12] * 1.1,
    originalMatrix[13],
    originalMatrix[14],
    originalMatrix[15],
    originalMatrix[16],
    originalMatrix[17],
    originalMatrix[18],
    originalMatrix[19],
  ];
}

List<double> _getColorMatrix(String selectedFilter, double brightness, double contrast, double saturation) {
  final filter = _filters[selectedFilter] ?? [1, 1, 1];
  final matrix = List<double>.filled(20, 0);
  final brightnessOffset = brightness * 255;
  final contrastFactor = contrast;
  final saturationFactor = saturation;

  // Red channel
  matrix[0] = filter[0] * contrastFactor;
  matrix[1] = 0;
  matrix[2] = 0;
  matrix[3] = 0;
  matrix[4] = brightnessOffset;

  // Green channel
  matrix[5] = 0;
  matrix[6] = filter[1] * contrastFactor;
  matrix[7] = 0;
  matrix[8] = 0;
  matrix[9] = brightnessOffset;

  // Blue channel
  matrix[10] = 0;
  matrix[11] = 0;
  matrix[12] = filter[2] * contrastFactor;
  matrix[13] = 0;
  matrix[14] = brightnessOffset;

  // Alpha channel
  matrix[15] = 0;
  matrix[16] = 0;
  matrix[17] = 0;
  matrix[18] = 1;
  matrix[19] = 0;

  if (saturationFactor != 1) {
    final sr = 0.213;
    final sg = 0.715;
    final sb = 0.072;

    matrix[0] = (1 - saturationFactor) * sr + saturationFactor * matrix[0];
    matrix[1] = (1 - saturationFactor) * sr;
    matrix[2] = (1 - saturationFactor) * sr;

    matrix[5] = (1 - saturationFactor) * sg;
    matrix[6] = (1 - saturationFactor) * sg + saturationFactor * matrix[6];
    matrix[7] = (1 - saturationFactor) * sg;

    matrix[10] = (1 - saturationFactor) * sb;
    matrix[11] = (1 - saturationFactor) * sb;
    matrix[12] = (1 - saturationFactor) * sb + saturationFactor * matrix[12];
  }

  return matrix;
}

Offset _getHandlePosition(DragHandle handle, Rect cropRect) {
  switch (handle) {
    case DragHandle.TOP_LEFT_CORNER:
      return cropRect.topLeft;
    case DragHandle.TOP_RIGHT_CORNER:
      return cropRect.topRight;
    case DragHandle.BOTTOM_LEFT_CORNER:
      return cropRect.bottomLeft;
    case DragHandle.BOTTOM_RIGHT_CORNER:
      return cropRect.bottomRight;
    case DragHandle.LEFT:
      return Offset(cropRect.left, cropRect.center.dy);
    case DragHandle.TOP:
      return Offset(cropRect.center.dx, cropRect.top);
    case DragHandle.RIGHT:
      return Offset(cropRect.right, cropRect.center.dy);
    case DragHandle.BOTTOM:
      return Offset(cropRect.center.dx, cropRect.bottom);
  }
}

List<Widget> _buildHandles(
  Rect cropRect,
  double handleSize,
  Animation<double> handleScaleAnimation, {
  required Function(ScaleStartDetails details, DragHandle handle) onScaleStart,
  required Function(ScaleUpdateDetails details, DragHandle handle) onScaleUpdate,
  required Function(ScaleEndDetails details, DragHandle handle) onScaleEnd,
}) {
  return DragHandle.values.where((handle) => handle.toString().contains('CORNER')).map((handle) {
    final position = _getHandlePosition(handle, cropRect);
    return Positioned(
      left: position.dx - handleSize / 2,
      top: position.dy - handleSize / 2,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onScaleStart: (details) => onScaleStart(details, handle),
        onScaleUpdate: (details) => onScaleUpdate(details, handle),
        onScaleEnd: (details) => onScaleEnd(details, handle),
        child: ScaleTransition(
          scale: handleScaleAnimation,
          child: Container(
            width: handleSize.w,
            height: handleSize.h,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColor.pinkButton,
                width: 2.w,
              ),
            ),
          ),
        ),
      ),
    );
  }).toList();
}
