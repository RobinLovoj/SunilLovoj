import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_compress/video_compress.dart';

class AppCamera {
  Future<String?>? videoPicker(BuildContext context, {bool enableCompression = true}) async {
    ValueNotifier<String?> _videoPath = ValueNotifier<String?>(null);

    await showDialog(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
          titlePadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
            12.r,
          )),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ReusableText(
                text: 'Camera/Gallery',
                textStyle: TextStyle(
                  color: Color(0xff0000000),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
                fontFamily: AppFont.poppins,
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context, rootNavigator: true).pop(false);
                },
                child: Icon(
                  MaterialIcons.cancel,
                  color: AppColor.pinkButton,
                  size: 24.sp,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                height: 10.h,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () async {
                          if (await _requestPermission(context, Permission.camera)) {
                            await _recordVideo(context, source: ImageSource.camera, isCompressing: enableCompression)
                                .then((imagePath) {
                              if (imagePath != null) {
                                _videoPath.value = imagePath.toString();
                                context.pop();
                              }
                            });
                          }
                        },
                        child: ReusableSvg(imageName: SvgImages.cameraImg),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () async {
                          if ((Platform.isAndroid && await _requestPermission(context, Permission.mediaLibrary)) ||
                              (Platform.isIOS && await _requestPermission(context, Permission.photos))) {
                            await _recordVideo(context, source: ImageSource.gallery, isCompressing: enableCompression)
                                .then((videoPath) {
                              if (videoPath != null) {
                                _videoPath.value = videoPath.toString();
                                Navigator.of(context).pop();
                              }
                            });
                          } else {
                            debugPrint("Media Permission Denied");
                          }
                        },
                        child: ReusableSvg(
                          imageName: SvgImages.galleryImg,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
            ],
          ),
        );
      },
    );

    return _videoPath.value;
  }
}

/// Record a video from the camera after handling permissions and compress it.
Future<String?> _recordVideo(BuildContext context,
    {ImageSource source = ImageSource.gallery, bool isCompressing = true}) async {
  // Request microphone permission
  final micGranted = await _requestPermission(context, Permission.microphone);
  if (!micGranted) return null;
  final _picker = ImagePicker();

  try {
    // Pick video with max 12 sec duration
    final XFile? file = await _picker.pickVideo(
      source: source,
      maxDuration: const Duration(seconds: 12),
    );

    if (file == null) {
      debugPrint("No video recorded.");
      return null;
    }

    // Compress the video
    if (!isCompressing) return file.path;
    final compressedVideo = await VideoCompress.compressVideo(
      file.path,
      quality: VideoQuality.MediumQuality,
      deleteOrigin: false,
      includeAudio: true,
    );

    return compressedVideo?.path ?? file.path;
  } catch (e) {
    debugPrint("Error while recording or compressing video: $e");
    return null;
  }
}

/// Request a specific permission and handle permission popups.
Future<bool> _requestPermission(BuildContext context, Permission permission) async {
  if (await permission.isGranted) return true;

  try {
    final status = await permission.request();
    debugPrint("${permission.toString()} permission status: $status");

    if (status.isPermanentlyDenied) {
      _showPermissionPopup(context, permission);
      return false;
    }

    return status.isGranted;
  } catch (e) {
    debugPrint("Error requesting permission $permission: $e");
    _showPermissionPopup(context, permission);
    return false;
  }
}

/// Show permission popup based on the denied permission
void _showPermissionPopup(BuildContext context, Permission permission) {
  if (permission == Permission.camera) {
    permissionPopup(context, 'Camera Permission Denied', permisionName: ['Camera']);
  } else if (permission == Permission.microphone) {
    permissionPopup(context, 'Microphone Permission Denied', permisionName: ['Microphone']);
  } else if (permission == Permission.photos ||
      permission == Permission.mediaLibrary ||
      permission == Permission.accessMediaLocation) {
    permissionPopup(
      context,
      '${Platform.isAndroid ? 'Gallery' : 'Photos'} Permission Denied',
      permisionName: ['Media'],
    );
  }
}
