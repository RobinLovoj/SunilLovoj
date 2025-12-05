import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/custom_cropper/custom_cropper.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:permission_handler/permission_handler.dart';

class ReusableImagePicker {
  static const _maxDimension = 1024;
  static const _defaultQuality = 90;
  static const _compressionRetries = 3;

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<String?> _getPDF() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      return result?.files.single.path;
    } catch (e) {
      debugPrint('PDF picker error: $e');
      return null;
    }
  }

  Future<bool> _requestPermission(BuildContext context, Permission permission) async {
    if (await permission.isGranted) return true;

    try {
      final status = await permission.request();
      if (status.isPermanentlyDenied) {
        _showPermissionDeniedPopup(context, permission);
        return false;
      }
      return status.isGranted;
    } catch (e) {
      debugPrint("Permission request error: $e");
      _showPermissionDeniedPopup(context, permission);
      return false;
    }
  }

  void _showPermissionDeniedPopup(BuildContext context, Permission permission) {
    String message;
    if (permission == Permission.camera) {
      message = 'Camera Permission Denied';
    } else if (permission == Permission.microphone) {
      message = 'Microphone Permission Denied';
    } else {
      message = '${Platform.isAndroid ? 'Gallery' : 'Photos'} Permission Denied';
    }

    permissionPopup(context, message, permisionName: [message.split(' ').first]);
  }

  Future<String?> imagePicker({
    required BuildContext context,
    bool isPDF = false,
    bool enableCropping = true,
    bool isFabric = false,
    double? cropWidth,
    double? cropHeight,
  }) async {
    if (isPDF) return await _getPDF();

    final completer = Completer<String?>();
    final imagePath = ValueNotifier<String?>(null);

    unawaited(
      showDialog(
        context: context,
        builder: (context) => _ImageSourceDialog(
          onCameraSelected: () async {
            if (await _requestPermission(context, Permission.camera)) {
              final path = await getImageFromCamera(
                context,
                enableCropping,
                isFabric: isFabric,
                cropWidth: cropWidth,
                cropHeight: cropHeight,
              );
              if (path != null) {
                imagePath.value = path;
                if (context.mounted) {
                  context.pop();
                }
              }
            }
          },
          onGallerySelected: () async {
            if ((Platform.isAndroid && await _requestPermission(context, Permission.mediaLibrary)) ||
                (Platform.isIOS && await _requestPermission(context, Permission.photos))) {
              final path = await getImageFromGallery(
                context,
                enableCropping,
                isFabric: isFabric,
                cropWidth: cropWidth,
                cropHeight: cropHeight,
              );
              if (path != null) {
                imagePath.value = path;
                if (context.mounted) {
                  context.pop();
                }
              }
            }
          },
        ),
      ),
    );

    imagePath.addListener(() {
      if (!completer.isCompleted) {
        completer.complete(imagePath.value);
      }
    });

    return completer.future;
  }

  static Future<String?> getImageFromGallery(
    BuildContext context,
    bool enableCropping, {
    bool isFabric = false,
    double? cropWidth,
    double? cropHeight,
  }) async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: isFabric ? 1080 : _maxDimension.toDouble(),
        maxHeight: isFabric ? 1080 : _maxDimension.toDouble(),
        imageQuality: _defaultQuality,
      );

      if (image == null) return null;

      return await _processImage(
        context,
        image.path,
        enableCropping,
        isFabric: isFabric,
        cropWidth: cropWidth,
        cropHeight: cropHeight,
      );
    } catch (e) {
      debugPrint('Gallery image picker error: $e');
      return null;
    }
  }

  static Future<String?> getImageFromCamera(
    BuildContext context,
    bool enableCropping, {
    bool isFabric = false,
    double? cropWidth,
    double? cropHeight,
  }) async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: isFabric ? 1080 : _maxDimension.toDouble(),
        maxHeight: isFabric ? 1080 : _maxDimension.toDouble(),
        imageQuality: _defaultQuality,
      );

      if (image == null) return null;

      return await _processImage(
        context,
        image.path,
        enableCropping,
        isFabric: isFabric,
        cropWidth: cropWidth,
        cropHeight: cropHeight,
      );
    } catch (e) {
      debugPrint('Camera image picker error: $e');
      return null;
    }
  }

  static Future<String?> _processImage(
    BuildContext context,
    String imagePath,
    bool enableCropping, {
    bool isFabric = false,
    double? cropWidth,
    double? cropHeight,
  }) async {
    try {
      final dir = await path_provider.getTemporaryDirectory();
      final targetPath = '${dir.path}/${DateTime.now().microsecondsSinceEpoch}.jpg';

      // Process cropping if enabled
      String? processedPath = imagePath;
      if (enableCropping) {
        processedPath = await _cropImage(
          context,
          imagePath,
          cropWidth ?? (isFabric ? 1080 : _maxDimension.toDouble()),
          cropHeight ?? (isFabric ? 1080 : _maxDimension.toDouble()),
        );
      }

      if (processedPath == null) return null;

      // Check dimensions and compress if needed
      return await _compressImageIfNeeded(
        processedPath,
        targetPath,
        isFabric: isFabric,
        targetWidth: cropWidth,
        targetHeight: cropHeight,
      );
    } catch (e) {
      debugPrint('Image processing error: $e');
      return null;
    }
  }

  static Future<String?> _cropImage(BuildContext context, String imagePath, double width, double height) async {
    try {
      final resultPath = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ManualCropper(
            imagePath: imagePath,
            aspectRatio: width / height,
          ),
        ),
      );

      return resultPath as String?;
    } catch (e) {
      debugPrint('Image cropping error: $e');
      return null;
    }
  }

  // static Future<String?> _cropImage(String imagePath, double width, double height) async {
  //   try {
  //     final croppedFile = await ImageCropper().cropImage(
  //       sourcePath: imagePath,
  //       maxWidth: width.toInt(),
  //       maxHeight: height.toInt(),
  //       compressQuality: _defaultQuality,
  //       aspectRatio: CropAspectRatio(ratioX: width, ratioY: height),
  //       uiSettings: [
  //         AndroidUiSettings(
  //           toolbarTitle: 'Cropper',
  //           toolbarColor: AppColor.pinkButton,
  //           toolbarWidgetColor: Colors.white,
  //           hideBottomControls: true,
  //           showCropGrid: false,
  //           initAspectRatio: CropAspectRatioPreset.square,
  //           lockAspectRatio: true,
  //         ),
  //         IOSUiSettings(
  //           title: 'Cropper',
  //           aspectRatioPickerButtonHidden: true,
  //           aspectRatioLockEnabled: true,
  //           resetAspectRatioEnabled: false,
  //           aspectRatioLockDimensionSwapEnabled: false,
  //           rectHeight: width,
  //           rectWidth: height,
  //         ),
  //       ],
  //     );
  //     return croppedFile?.path;
  //   } catch (e) {
  //     debugPrint('Image cropping error: $e');
  //     return null;
  //   }
  // }

  static Future<String?> _compressImageIfNeeded(
    String imagePath,
    String targetPath, {
    bool isFabric = false,
    double? targetWidth,
    double? targetHeight,
  }) async {
    try {
      final imageFile = File(imagePath);
      final bytes = await imageFile.readAsBytes();

      // Check if file size is greater than 2 MB (2 * 1024 * 1024 bytes)
      if (bytes.length <= 2 * 1024 * 1024) {
        return imagePath;
      }

      final image = await decodeImageFromList(bytes);

      // Determine target dimensions
      final maxDimension = isFabric ? 1080 : _maxDimension;
      final desiredWidth = targetWidth?.toInt() ?? maxDimension;
      final desiredHeight = targetHeight?.toInt() ?? maxDimension;

      // Only compress if image is larger than our target dimensions
      if (image.width <= desiredWidth && image.height <= desiredHeight) {
        return imagePath;
      }

      // Calculate new dimensions maintaining aspect ratio
      double width = image.width.toDouble();
      double height = image.height.toDouble();

      if (width > height) {
        height = height * (desiredWidth / width);
        width = desiredWidth.toDouble();
      } else {
        width = width * (desiredHeight / height);
        height = desiredHeight.toDouble();
      }

      // Compress the image
      final result = await FlutterImageCompress.compressAndGetFile(
        imagePath,
        targetPath,
        minWidth: width.toInt(),
        minHeight: height.toInt(),
        quality: _defaultQuality,
        numberOfRetries: _compressionRetries,
      );

      return result?.path;
    } catch (e) {
      debugPrint('Image compression error: $e');
      return imagePath; // Return original if compression fails
    }
  }

  static Future<String?> cropAndCompress(
    BuildContext context,
    String path, {
    double? width,
    double? height,
    String? mimeType,
    bool isCompress = true,
  }) async {
    try {
      final targetWidth = width ?? _maxDimension;
      final targetHeight = height ?? _maxDimension;

      // Crop first if needed
      final croppedPath = await _cropImage(context, path, targetWidth.toDouble(), targetHeight.toDouble()) ?? path;

      if (!isCompress) return croppedPath;

      // Then compress if needed
      final dir = await path_provider.getTemporaryDirectory();
      final targetPath = '${dir.path}/${DateTime.now().microsecondsSinceEpoch}.${mimeType ?? 'jpg'}';

      return await _compressImageIfNeeded(
        croppedPath,
        targetPath,
        targetWidth: width,
        targetHeight: height,
      );
    } catch (e) {
      debugPrint('Crop and compress error: $e');
      return null;
    }
  }
}

class _ImageSourceDialog extends HookWidget {
  final VoidCallback onCameraSelected;
  final VoidCallback onGallerySelected;

  const _ImageSourceDialog({
    required this.onCameraSelected,
    required this.onGallerySelected,
  });

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
      titlePadding: EdgeInsets.only(left: 24.w, bottom: 6.h, right: 0.w, top: 6.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ReusableText(
            text: 'Camera/Gallery',
            textStyle: TextStyle(
              color: Colors.black,
              fontSize: tablet.value ? 20.sp : 18.sp,
              fontWeight: FontWeight.w700,
              fontFamily: AppFont.poppins,
            ),
          ),
          IconButton(
            icon: Icon(MaterialIcons.cancel, color: AppColor.pinkButton, size: tablet.value ? 26.sp : 24.sp),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      content: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _ImageSourceButton(
              icon: SvgImages.cameraImg,
              onPressed: onCameraSelected,
            ),
            _ImageSourceButton(
              icon: SvgImages.galleryImg,
              onPressed: onGallerySelected,
            ),
          ],
        ),
      ),
    );
  }
}

class _ImageSourceButton extends StatelessWidget {
  final String icon;
  final VoidCallback onPressed;

  const _ImageSourceButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ReusableSvg(
          onTap: onPressed,
          imageName: icon,
        ),
      ],
    );
  }
}
