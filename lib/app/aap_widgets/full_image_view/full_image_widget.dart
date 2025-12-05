import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gal/gal.dart';
import 'package:just_audio/just_audio.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/button_animation.dart/button_animation.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

part 'audio_preview.dart';

part 'video_preview_widget.dart';

enum FullScreenType {
  IMAGE,
  AUDIO,
  VIDEO,
}

void displayLargeImage(BuildContext context,
    {required String path,
    Uint8List? memory,
    ReusableImageType imageType = ReusableImageType.Network,
    FullScreenType type = FullScreenType.IMAGE}) {
  Navigator.push(
      context,
      MaterialPageRoute(
        allowSnapshotting: true,
        fullscreenDialog: true,
        barrierDismissible: true,
        builder: (context) {
          return FullScreenImageViewer(
            imagePath: path,
            imageType: imageType,
            type: type,
            memory: memory,
          );
        },
      ));
}

class FullScreenImageViewer extends HookWidget {
  final String imagePath;
  final ReusableImageType imageType;
  final Uint8List? memory;
  final FullScreenType type;

  const FullScreenImageViewer({
    Key? key,
    required this.imagePath,
    required this.imageType,
    required this.type,
    this.memory,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var isSaving = useState<bool>(false);
    var isSharing = useState<bool>(false);

    Future<String> getCachedFile(String url, String extension) async {
      final tempDir = await getTemporaryDirectory();
      final cachedFile = File('${tempDir.path}/${url.hashCode}.$extension');

      if (await cachedFile.exists()) {
        return cachedFile.path;
      }

      await Dio().download(url, cachedFile.path);
      return cachedFile.path;
    }

    void _writeFile(List<dynamic> args) async {
      final sendPort = args[0] as SendPort;
      final bytes = args[1] as Uint8List;
      final extension = args[2] as String;

      final tempDir = await getTemporaryDirectory();
      final filePath = '${tempDir.path}/file_${DateTime.now().microsecondsSinceEpoch}.$extension';
      await File(filePath).writeAsBytes(bytes);
      sendPort.send(filePath);
    }

    Future<String> saveInIsolate(Uint8List bytes, String extension) async {
      final response = ReceivePort();
      await Isolate.spawn(_writeFile, [response.sendPort, bytes, extension]);
      return await response.first as String;
    }

    Future<void> handleFile(String path, String fileType, {bool isShare = false}) async {
      try {
        if (isShare) {
          Share.shareXFiles([XFile(path)], subject: 'Share');
        } else {
          switch (fileType) {
            case 'image':
              await Gal.putImage(path);
              break;
            case 'video':
              await Gal.putVideo(path);
              break;
            case 'audio':
              final downloadDir = await getApplicationDocumentsDirectory();
              final newPath = '${downloadDir.path}/${path.split('/').last}';
              await File(path).copy(newPath);
              break;
            default:
              throw Exception("Unsupported file type");
          }
          ReusableSnackbar(message: "${fileType.toTitleCase()} Saved to Gallery", isDefault: false).showSnackMessage();
        }
      } catch (e) {
        ReusableSnackbar(
          message: "Failed to Save ${fileType.toTitleCase()} in Gallery",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
      }
    }

    Future<void> saveToGalleryorShare({bool isShare = false}) async {
      isSharing.value = isShare;
      isSaving.value = !isShare;

      try {
        String filePath;
        switch (type) {
          case FullScreenType.IMAGE:
            if (imageType == ReusableImageType.Network) {
              filePath = await getCachedFile(imagePath, imagePath.split('.').last);
            } else if (imageType == ReusableImageType.Memory && memory != null) {
              filePath = await saveInIsolate(memory!, 'png');
            } else {
              filePath = imagePath;
            }
            await handleFile(filePath, 'image', isShare: isShare);
            break;

          case FullScreenType.AUDIO:
            if (imageType == ReusableImageType.Network) {
              filePath = await getCachedFile(imagePath, imagePath.split('.').last);
            } else {
              filePath = imagePath;
            }
            await handleFile(filePath, 'audio', isShare: isShare);
            break;

          case FullScreenType.VIDEO:
            if (imageType == ReusableImageType.Network) {
              filePath = await getCachedFile(imagePath, imagePath.split('.').last);
            } else {
              filePath = imagePath;
            }
            await handleFile(filePath, 'video', isShare: isShare);
            break;
        }
      } catch (e) {
        ReusableSnackbar(
          message: "Failed to Save or Share",
          isDefault: false,
          isError: true,
        ).showSnackMessage();
      } finally {
        isSaving.value = false;
        isSharing.value = false;
      }
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: ReusableAppBar(
        backGroundColor: Colors.transparent,
        leading: ReusablebackButton(),
        actions: imageType != ReusableImageType.Assets
            ? [
                isSaving.value
                    ? LoadingAnimationWidget.bouncingBall(color: AppColor.white, size: 24.sp)
                    : ShrinkButton(
                        child: Icon(
                          AntDesign.download,
                          size: 24.sp,
                          color: AppColor.white,
                        ),
                        onPressed: () async {
                          await saveToGalleryorShare();
                        },
                      ),
                SizedBox(
                  width: 15.w,
                ),
                isSharing.value
                    ? LoadingAnimationWidget.bouncingBall(color: AppColor.white, size: 24.sp)
                    : ShrinkButton(
                        child: Icon(
                          AntDesign.sharealt,
                          size: 24.sp,
                          color: AppColor.white,
                        ),
                        onPressed: () async {
                          await saveToGalleryorShare(isShare: true);
                        },
                      ),
                SizedBox(
                  width: 20.w,
                ),
              ]
            : [],
      ),
      body: Center(
        child: type == FullScreenType.IMAGE
            ? InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: ReusableImage(
                  height: MediaQuery.of(context).size.height * 0.8,
                  width: double.infinity,
                  reusableImageType: imageType,
                  imagePath: imagePath,
                  imageUrl: imagePath,
                  memoryImage: memory,
                  assetsImageName: imagePath,
                  boxFit: BoxFit.contain,
                  fullScreen: false,
                ),
              )
            : type == FullScreenType.AUDIO
                ? AudioPreviewWidget(imagePath: imagePath)
                : VideoPreviewWidget(imagePath: imagePath),
      ),
    );
  }
}
