import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';

part 'cropper_enums.dart';
part 'cropper_helpers.dart';
part 'grid_painter.dart';
part 'outside_area_painter.dart';
part 'preview_painter.dart';

class ManualCropper extends HookWidget {
  final String imagePath;
  final double? aspectRatio;

  const ManualCropper({
    super.key,
    required this.imagePath,
    this.aspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    final image = useState<ui.Image?>(null);
    final cropRect = useState<Rect>(Rect.zero);
    final undoHistory = useState<List<Rect>>([]);
    final redoHistory = useState<List<Rect>>([]);
    const maxHistoryLength = 20;
    final brightness = useState<double>(0.0);
    final contrast = useState<double>(1.0);
    final saturation = useState<double>(1.0);
    final selectedFilter = useState<String>('None');
    final showControls = useState<bool>(false);
    final showTilesPreview = useState<bool>(false);
    final handleAnimationController = useAnimationController(duration: const Duration(milliseconds: 300));
    final handleScaleAnimation = useMemoized(
      () => Tween<double>(begin: 1.0, end: 1.3).animate(
        CurvedAnimation(parent: handleAnimationController, curve: Curves.easeInOut),
      ),
    );
    final bottomSheetController = useAnimationController(duration: const Duration(milliseconds: 300));
    final bottomSheetAnimation = useMemoized(
      () => Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: bottomSheetController, curve: Curves.easeOut),
      ),
    );
    final scale = useState<double>(1.0);
    final offset = useState<Offset>(Offset.zero);
    final lastFocalPoint = useState<Offset?>(null);
    final dragOffset = useState<Offset>(Offset.zero);
    final dragType = useState<DragType>(DragType.none);
    final activeHandle = useState<DragHandle?>(null);
    final rotation = useState<double>(0.0);
    final isFlippedHorizontally = useState<bool>(false);
    final isFlippedVertically = useState<bool>(false);
    final currentAspectRatio = useState<double?>(null);
    final fixedAspectRatio = useState<bool>(false);
    final tabController = useTabController(initialLength: 2);
    const handleSize = 24.0;
    const minCropSize = 10.0;

    void _addToHistory(Rect rect) {
      undoHistory.value = [...undoHistory.value, rect];
      if (undoHistory.value.length > maxHistoryLength) {
        undoHistory.value = undoHistory.value.sublist(1);
      }
      redoHistory.value = [];
    }

    void _undo() {
      if (undoHistory.value.isEmpty) return;
      final currentRect = undoHistory.value.removeLast();
      redoHistory.value = [...redoHistory.value, currentRect];
      if (undoHistory.value.isNotEmpty) {
        cropRect.value = undoHistory.value.last;
      } else {
        undoHistory.value = [...undoHistory.value, currentRect];
      }
    }

    void _redo() {
      if (redoHistory.value.isEmpty) return;
      final rect = redoHistory.value.removeLast();
      cropRect.value = rect;
      undoHistory.value = [...undoHistory.value, rect];
    }

    Future<void> _loadImage() async {
      final data = await File(imagePath).readAsBytes();
      final loadedImage = await decodeImageFromList(data);
      final imageWidth = loadedImage.width.toDouble();
      final imageHeight = loadedImage.height.toDouble();

      double left, top, width, height;

      if (aspectRatio != null) {
        // Calculate crop rect based on aspect ratio
        if (imageWidth / imageHeight > aspectRatio!) {
          // Image is wider than desired aspect ratio
          height = imageHeight;
          width = height * aspectRatio!;
        } else {
          // Image is taller than desired aspect ratio
          width = imageWidth;
          height = width / aspectRatio!;
        }

        left = (imageWidth - width) / 2;
        top = (imageHeight - height) / 2;
      } else {
        // Default to square crop if no aspect ratio is provided
        final minDimension = math.min(imageWidth, imageHeight) * 0.6;
        width = minDimension;
        height = minDimension;
        left = (imageWidth - width) / 2;
        top = (imageHeight - height) / 2;
      }

      image.value = loadedImage;
      cropRect.value = Rect.fromLTWH(left, top, width, height);
      scale.value = 1.0;
      offset.value = Offset.zero;
      _addToHistory(cropRect.value);
    }

    void _handleDragStart(ScaleStartDetails details) {
      if (image.value == null) return;
      dragOffset.value = details.localFocalPoint - cropRect.value.topLeft;
      lastFocalPoint.value = details.localFocalPoint;
      dragType.value = DragType.move;
      handleAnimationController.forward();
    }

    void _handleDragUpdate(ScaleUpdateDetails details) {
      if (image.value == null || dragType.value != DragType.move) return;

      double newLeft = details.localFocalPoint.dx - dragOffset.value.dx;
      double newTop = details.localFocalPoint.dy - dragOffset.value.dy;

      newLeft = newLeft.clamp(0, image.value!.width.toDouble() - cropRect.value.width);
      newTop = newTop.clamp(0, image.value!.height.toDouble() - cropRect.value.height);

      if (newLeft != cropRect.value.left || newTop != cropRect.value.top) {
        final newRect = Rect.fromLTWH(
          newLeft,
          newTop,
          cropRect.value.width,
          cropRect.value.height,
        );
        cropRect.value = newRect;
        _addToHistory(cropRect.value);
      }
    }

    void _handleDragEnd(ScaleEndDetails details) {
      dragType.value = DragType.none;
      activeHandle.value = null;
      lastFocalPoint.value = null;
      dragOffset.value = Offset.zero;
      handleAnimationController.reverse();
    }

    void _handleResizeStart(ScaleStartDetails details, DragHandle handle) {
      if (image.value == null) return;
      final localPos = details.localFocalPoint;
      dragType.value = DragType.resize;
      activeHandle.value = handle;
      lastFocalPoint.value = localPos;
      handleAnimationController.forward();
    }

    void _handleResizeUpdate(ScaleUpdateDetails details, DragHandle handle) {
      if (image.value == null || activeHandle.value == null) return;
      final delta = details.localFocalPoint - lastFocalPoint.value!;
      lastFocalPoint.value = details.localFocalPoint;

      double left = cropRect.value.left;
      double top = cropRect.value.top;
      double right = cropRect.value.right;
      double bottom = cropRect.value.bottom;

      switch (activeHandle.value!) {
        case DragHandle.TOP_LEFT_CORNER:
          left += delta.dx;
          top += delta.dy;
          break;
        case DragHandle.TOP_RIGHT_CORNER:
          right += delta.dx;
          top += delta.dy;
          break;
        case DragHandle.BOTTOM_LEFT_CORNER:
          left += delta.dx;
          bottom += delta.dy;
          break;
        case DragHandle.BOTTOM_RIGHT_CORNER:
          right += delta.dx;
          bottom += delta.dy;
          break;
        default:
          break;
      }

      if (right - left < minCropSize) {
        if (activeHandle.value.toString().contains('LEFT')) {
          left = right - minCropSize;
        } else {
          right = left + minCropSize;
        }
      }

      if (bottom - top < minCropSize) {
        if (activeHandle.value.toString().contains('TOP')) {
          top = bottom - minCropSize;
        } else {
          bottom = top + minCropSize;
        }
      }

      final newRect = Rect.fromLTRB(left, top, right, bottom);
      if (_isRectWithinBounds(newRect, image.value)) {
        cropRect.value = newRect;
        _addToHistory(cropRect.value);
      }
    }

    void _handleResizeEnd(ScaleEndDetails details, DragHandle handle) {
      dragType.value = DragType.none;
      activeHandle.value = null;
      lastFocalPoint.value = null;
      handleAnimationController.reverse();
    }

    Future<void> _cropImage() async {
      if (image.value == null) return;

      try {
        final recorder = ui.PictureRecorder();
        final canvas = Canvas(recorder);
        final imageWidth = image.value!.width.toDouble();
        final imageHeight = image.value!.height.toDouble();

        canvas.save();
        canvas.translate(imageWidth / 2, imageHeight / 2);
        canvas.rotate(rotation.value);
        canvas.scale(
          isFlippedHorizontally.value ? -1.0 : 1.0,
          isFlippedVertically.value ? -1.0 : 1.0,
        );
        canvas.translate(-imageWidth / 2, -imageHeight / 2);

        final colorMatrix = _getColorMatrix(selectedFilter.value, brightness.value, contrast.value, saturation.value);
        final paint = Paint()..filterQuality = FilterQuality.none;

        if (Platform.isIOS) {
          paint.colorFilter = ColorFilter.matrix(_enhanceColorMatrixForP3(colorMatrix));
        } else {
          paint.colorFilter = ColorFilter.matrix(colorMatrix);
        }

        canvas.drawImage(image.value!, Offset.zero, paint);
        canvas.restore();

        final picture = recorder.endRecording();
        final transformedImage = await picture.toImage(
          image.value!.width,
          image.value!.height,
        );

        final cropRecorder = ui.PictureRecorder();
        final cropCanvas = Canvas(cropRecorder);
        cropCanvas.drawImageRect(
          transformedImage,
          cropRect.value,
          Rect.fromLTWH(0, 0, cropRect.value.width, cropRect.value.height),
          Paint()..filterQuality = FilterQuality.none,
        );

        final croppedPicture = cropRecorder.endRecording();
        final croppedImage = await croppedPicture.toImage(
          cropRect.value.width.round(),
          cropRect.value.height.round(),
        );

        final byteData = await croppedImage.toByteData(format: ui.ImageByteFormat.png);
        final uint8List = byteData!.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes);

        final tempDir = await Directory.systemTemp.createTemp();
        final tempFile = File('${tempDir.path}/cropped_image.png');
        await tempFile.writeAsBytes(uint8List);

        Navigator.pop(context, tempFile.path);
      } catch (e) {
        Navigator.pop(context);
      }
    }

    void _toggleControls() {
      showControls.value = !showControls.value;
      if (showControls.value) {
        bottomSheetController.forward();
      } else {
        bottomSheetController.reverse();
      }
    }

    void _resetAdjustments() {
      brightness.value = 0.0;
      contrast.value = 1.0;
      saturation.value = 1.0;
      selectedFilter.value = 'None';
    }

    useEffect(() {
      currentAspectRatio.value = aspectRatio;
      fixedAspectRatio.value = aspectRatio != null;
      _loadImage();
      return null;
    }, []);

    if (image.value == null) {
      return ReusableCircularProgress.circularProgressIndicator();
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: ReusableAppBar(
          backGroundColor: Colors.black,
          leadingWidth: 70.w,
          leading: Padding(
            padding: EdgeInsets.only(left: 8.w),
            child: ReusablebackButton(
              backgroundColor: Colors.transparent,
              iconColor: Colors.white,
              icon: AntDesign.close,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.grid_on,
                color: showTilesPreview.value ? AppColor.pinkButton : Colors.white,
                size: 24.sp,
              ),
              onPressed: () => showTilesPreview.value = !showTilesPreview.value,
            ),
            IconButton(
              icon: Icon(Icons.tune, color: Colors.white, size: 24.sp),
              onPressed: () {
                showControls.value = !showControls.value;
                if (showControls.value) {
                  bottomSheetController.forward();
                } else {
                  bottomSheetController.reverse();
                }
              },
            ),
            IconButton(
              icon: Icon(Icons.undo, color: undoHistory.value.isEmpty ? Colors.white30 : Colors.white, size: 24.sp),
              onPressed: undoHistory.value.isEmpty ? null : _undo,
            ),
            IconButton(
              icon: Icon(Icons.redo, color: redoHistory.value.isEmpty ? Colors.white30 : Colors.white, size: 24.sp),
              onPressed: redoHistory.value.isEmpty ? null : _redo,
            ),
            Container(
              padding: EdgeInsets.only(right: 16.w),
              height: 37.h,
              child: TextButton(
                onPressed: _cropImage,
                style: TextButton.styleFrom(
                  backgroundColor: AppColor.black,
                  padding: EdgeInsets.only(
                    left: 20.w,
                    top: 8.h,
                    bottom: 8.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  'Done',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColor.pinkButton,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.black,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: SizedBox(
                          width: image.value!.width.toDouble(),
                          height: image.value!.height.toDouble(),
                          child: Stack(
                            children: [
                              Transform(
                                transform: Matrix4.identity()
                                  ..scale(scale.value)
                                  ..translate(offset.value.dx, offset.value.dy),
                                alignment: Alignment.center,
                                child: Transform(
                                  transform: Matrix4.identity()
                                    ..rotateZ(rotation.value)
                                    ..scale(
                                      isFlippedHorizontally.value ? -1.0 : 1.0,
                                      isFlippedVertically.value ? -1.0 : 1.0,
                                    ),
                                  alignment: Alignment.center,
                                  child: ColorFiltered(
                                    colorFilter: ColorFilter.matrix(_getColorMatrix(
                                        selectedFilter.value, brightness.value, contrast.value, saturation.value)),
                                    child: RawImage(
                                      image: image.value,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              Stack(
                                fit: StackFit.expand,
                                clipBehavior: Clip.none,
                                children: [
                                  CustomPaint(
                                    painter: OutsideAreaPainter(cropRect.value),
                                  ),
                                  Positioned(
                                    left: cropRect.value.left,
                                    top: cropRect.value.top,
                                    width: cropRect.value.width,
                                    height: cropRect.value.height,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2.w,
                                        ),
                                      ),
                                      child: GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onScaleStart: _handleDragStart,
                                        onScaleEnd: _handleDragEnd,
                                        onScaleUpdate: _handleDragUpdate,
                                        child: Container(
                                          color: Colors.transparent,
                                        ),
                                      ),
                                    ),
                                  ),
                                  ..._buildHandles(
                                    cropRect.value,
                                    handleSize.w,
                                    handleScaleAnimation,
                                    onScaleStart: _handleResizeStart,
                                    onScaleUpdate: _handleResizeUpdate,
                                    onScaleEnd: _handleResizeEnd,
                                  ),
                                  if (showTilesPreview.value)
                                    Positioned(
                                      top: 16.h,
                                      right: 16.w,
                                      child: Container(
                                        width: 250.w,
                                        height: 250.h,
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: (0.7)),
                                          borderRadius: BorderRadius.circular(8.r),
                                          border: Border.all(color: Colors.white54, width: 1.w),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(6.r),
                                          child: FittedBox(
                                            fit: BoxFit.cover,
                                            child: SizedBox(
                                              width: cropRect.value.width,
                                              height: cropRect.value.height,
                                              child: CustomPaint(
                                                painter: PreviewPainter(
                                                  image: image.value!,
                                                  cropRect: cropRect.value,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  color: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildCropOption(
                              icon: Icons.crop_free,
                              label: 'Full',
                              onTap: () {
                                if (image.value != null) {
                                  cropRect.value = Rect.fromLTWH(
                                      0, 0, image.value!.width.toDouble(), image.value!.height.toDouble());
                                  _addToHistory(cropRect.value);
                                }
                              },
                            ),
                            SizedBox(width: 12.w),
                            _buildCropOption(
                              icon: Icons.center_focus_strong,
                              label: 'Center',
                              onTap: () {
                                if (image.value != null) {
                                  final imageWidth = image.value!.width.toDouble();
                                  final imageHeight = image.value!.height.toDouble();
                                  final minDimension = math.min(imageWidth, imageHeight) * 0.5;

                                  cropRect.value = Rect.fromCenter(
                                    center: Offset(imageWidth / 2, imageHeight / 2),
                                    width: minDimension,
                                    height: minDimension,
                                  );
                                  _addToHistory(cropRect.value);
                                }
                              },
                            ),
                            SizedBox(width: 12.w),
                            _buildCropOption(
                              icon: Icons.photo_size_select_large,
                              label: 'Large',
                              onTap: () {
                                if (image.value != null) {
                                  final imageWidth = image.value!.width.toDouble();
                                  final imageHeight = image.value!.height.toDouble();

                                  cropRect.value = Rect.fromCenter(
                                    center: Offset(imageWidth / 2, imageHeight / 2),
                                    width: imageWidth * 0.9,
                                    height: imageHeight * 0.9,
                                  );
                                  _addToHistory(cropRect.value);
                                }
                              },
                            ),
                            SizedBox(width: 12.w),
                            _buildCropOption(
                              icon: Icons.photo_size_select_small,
                              label: 'Small',
                              onTap: () {
                                if (image.value != null) {
                                  final imageWidth = image.value!.width.toDouble();
                                  final imageHeight = image.value!.height.toDouble();
                                  final minDimension = math.min(imageWidth, imageHeight) * 0.3;

                                  cropRect.value = Rect.fromCenter(
                                    center: Offset(imageWidth / 2, imageHeight / 2),
                                    width: minDimension,
                                    height: minDimension,
                                  );
                                  _addToHistory(cropRect.value);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildTransformOption(
                              icon: Icons.rotate_left,
                              label: 'Left',
                              onTap: () => rotation.value -= math.pi / 2,
                            ),
                            SizedBox(width: 12.w),
                            _buildTransformOption(
                              icon: Icons.rotate_right,
                              label: 'Right',
                              onTap: () => rotation.value += math.pi / 2,
                            ),
                            SizedBox(width: 12.w),
                            _buildTransformOption(
                              icon: Icons.flip,
                              label: 'Flip H',
                              onTap: () => isFlippedHorizontally.value = !isFlippedHorizontally.value,
                            ),
                            SizedBox(width: 12.w),
                            _buildTransformOption(
                              icon: Icons.flip,
                              label: 'Flip V',
                              rotation: math.pi / 2,
                              onTap: () => isFlippedVertically.value = !isFlippedVertically.value,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 40.h,
                      )
                    ],
                  ),
                ),
              ],
            ),
            if (showControls.value)
              SlideTransition(
                position: bottomSheetAnimation,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onVerticalDragUpdate: (details) {
                      final dragPercentage = details.primaryDelta! / (MediaQuery.of(context).size.height * 0.5);
                      bottomSheetController.value -= dragPercentage * 0.5;
                    },
                    onVerticalDragEnd: (details) {
                      if (details.primaryVelocity! > 300 || bottomSheetController.value < 0.7) {
                        _toggleControls();
                      } else {
                        bottomSheetController.forward();
                      }
                    },
                    child: Container(
                      constraints: BoxConstraints(
                        maxHeight: (MediaQuery.of(context).size.height * 0.5).h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                        border: Border.all(color: Colors.white12, width: 1),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: _toggleControls,
                            child: Container(
                              margin: EdgeInsets.symmetric(vertical: 8.h),
                              width: 40.w,
                              height: 4.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[600],
                                borderRadius: BorderRadius.circular(2.r),
                              ),
                            ),
                          ),
                          TabBar(
                            controller: tabController,
                            labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                            unselectedLabelStyle: TextStyle(fontSize: 14.sp),
                            indicatorColor: AppColor.pinkButton,
                            labelColor: AppColor.pinkButton,
                            unselectedLabelColor: Colors.white70,
                            tabs: const [
                              Tab(text: 'Adjustments'),
                              Tab(text: 'Filters'),
                            ],
                          ),
                          Expanded(
                            child: TabBarView(
                              controller: tabController,
                              children: [
                                Stack(
                                  children: [
                                    SingleChildScrollView(
                                      physics: ClampingScrollPhysics(),
                                      padding: EdgeInsets.all(16.r),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(height: 40.h),
                                          _buildSliderControl(
                                            icon: Icons.brightness_6,
                                            label: 'Brightness',
                                            value: brightness.value,
                                            min: -1.0,
                                            max: 1.0,
                                            onChanged: (value) => brightness.value = value,
                                          ),
                                          SizedBox(height: 16.h),
                                          _buildSliderControl(
                                            icon: Icons.contrast,
                                            label: 'Contrast',
                                            value: contrast.value - 1,
                                            min: -0.5,
                                            max: 1.0,
                                            onChanged: (value) => contrast.value = value + 1,
                                          ),
                                          SizedBox(height: 16.h),
                                          _buildSliderControl(
                                            icon: Icons.color_lens,
                                            label: 'Saturation',
                                            value: saturation.value - 1,
                                            min: -1.0,
                                            max: 1.0,
                                            onChanged: (value) => saturation.value = value + 1,
                                          ),
                                          SizedBox(height: 24.h),
                                          Center(
                                            child: TextButton(
                                              onPressed: _resetAdjustments,
                                              style: TextButton.styleFrom(
                                                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 12.h),
                                                backgroundColor: Colors.white10,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(12.r),
                                                ),
                                              ),
                                              child: Text(
                                                'Reset All',
                                                style: TextStyle(color: Colors.white, fontSize: 14.sp),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      top: 8.h,
                                      right: 8.w,
                                      child: IconButton(
                                        icon: Icon(Icons.close, color: Colors.white, size: 24.sp),
                                        onPressed: _toggleControls,
                                      ),
                                    ),
                                  ],
                                ),
                                // Filters Tab
                                GridView.builder(
                                  padding: EdgeInsets.all(16.r),
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio: 0.9,
                                    crossAxisSpacing: 12.w,
                                    mainAxisSpacing: 12.h,
                                  ),
                                  itemCount: _filters.length,
                                  physics: ClampingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final filterName = _filters.keys.elementAt(index);
                                    final isSelected = selectedFilter.value == filterName;

                                    return GestureDetector(
                                      onTap: () => selectedFilter.value = filterName,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.r),
                                          border: Border.all(
                                            color: isSelected ? AppColor.pinkButton : Colors.transparent,
                                            width: 2.w,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10.r),
                                          child: Stack(
                                            fit: StackFit.expand,
                                            children: [
                                              if (image.value != null)
                                                ColorFiltered(
                                                  colorFilter: ColorFilter.matrix(
                                                    _getColorMatrix(
                                                        filterName, brightness.value, contrast.value, saturation.value),
                                                  ),
                                                  child: SizedBox(
                                                    width: double.infinity,
                                                    height: double.infinity,
                                                    child: RawImage(
                                                      image: image.value,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              Container(
                                                color: Colors.black.withValues(alpha: 0.3),
                                                alignment: Alignment.bottomCenter,
                                                padding: EdgeInsets.all(8.w),
                                                child: Text(
                                                  filterName,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            if (showControls.value)
              Container(
                color: Colors.transparent,
                width: double.maxFinite,
                height: (MediaQuery.sizeOf(context).height * 0.34).h,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCropOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 18.sp),
            SizedBox(width: 8.w),
            Text(label, style: TextStyle(color: Colors.white, fontSize: 14.sp)),
          ],
        ),
      ),
    );
  }

  Widget _buildTransformOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    double rotation = 0.0,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Transform.rotate(
              angle: rotation,
              child: Icon(icon, color: Colors.white, size: 18.sp),
            ),
            SizedBox(width: 8.w),
            Text(label, style: TextStyle(color: Colors.white, fontSize: 14.sp)),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderControl({
    required IconData icon,
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20.sp),
            SizedBox(width: 12.w),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
              ),
            ),
            Spacer(),
            Text(
              '${value.toStringAsFixed(1)}',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4.h,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.r),
            overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
            activeTrackColor: AppColor.pinkButton,
            inactiveTrackColor: Colors.white30,
            thumbColor: Colors.white,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
