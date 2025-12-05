import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_camera/app_camera.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/data_constant/video_thumb_generator.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_page.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:permission_handler/permission_handler.dart';

class SplInstVideoNoteWidget extends HookWidget {
  final QuickOrderBloc bloc;
  final ValueNotifier isNote;
  final ValueNotifier isVoice;
  final List<String> instructionVideos;
  final OnRemoveInstructionItem onRemoveInstructionItem;
  final Function(String value) onVideoAPiFinished;
  const SplInstVideoNoteWidget({
    super.key,
    required this.bloc,
    required this.instructionVideos,
    required this.isNote,
    required this.isVoice,
    required this.onRemoveInstructionItem,
    required this.onVideoAPiFinished,
  });

  @override
  Widget build(BuildContext context) {
    Future<bool> _requestPermission(Permission permission) async {
      if (await permission.isGranted) {
        return true;
      } else {
        try {
          final status = await permission.request();
          debugPrint("Microphone permission ${status}");
          if (status.isPermanentlyDenied) {
            if (permission == Permission.camera) {
              permissionPopup(context, 'Camera Permission Denied', permisionName: ['Camera']);
            } else if (permission == Permission.microphone) {
              permissionPopup(context, 'Microphone Permission Denied', permisionName: ['Microphone']);
            }
            return false;
          }
          return status.isGranted;
        } catch (e) {
          if (permission == Permission.camera) {
            permissionPopup(context, 'Camera Permission Denied', permisionName: ['Camera']);
          } else if (permission == Permission.microphone) {
            permissionPopup(context, 'Microphone Permission Denied', permisionName: ['Microphone']);
          }
          debugPrint("Error Requsting permission ${e}");
          return false;
        }
      }
    }

    return BlocConsumer<QuickOrderBloc, QuickOrderState>(
      bloc: bloc,
      listener: (context, state) {},
      builder: (context, state) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1.w,
                            color: AppColor.pinkButton,
                          ),
                        ),
                        child: Center(
                          child: ReusableImage(
                            height: 22.w,
                            width: 22.w,
                            boxFit: BoxFit.contain,
                            assetsImageName: PngImages.vedioIcon,
                            reusableImageType: ReusableImageType.Assets,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableText(
                        text: "Video Notes",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
                HookBuilder(builder: (context) {
                  var _isLoadingVideo = useState<bool>(false);

                  return InkWell(
                    onTap: () async {
                      if (await _requestPermission(Permission.camera)) {
                        if (state is QuickOrderVoiceNodeUploading && !isNote.value && !isVoice.value) return;

                        _isLoadingVideo.value = true;

                        try {
                          final filePath = await AppCamera().videoPicker(context);

                          if (filePath != null) {
                            try {
                              DioClient dio = sl<DioClient>();
                              final videoBody = FormData.fromMap({
                                "adminFabricsImage": await MultipartFile.fromFile(
                                  filePath,
                                  contentType: MediaType('video', filePath.split('.').last),
                                ),
                              });

                              final imageres = await dio.post(
                                ApiUrls.universalImageUpload,
                                bodyData: videoBody,
                              );
                              final videoUrl = imageres.data['Images'][0]['adminFabricsImage'][0][0];
                              onVideoAPiFinished.call(videoUrl);
                            } catch (e) {
                              debugPrint('Video upload failed: $e');
                            }
                          }
                        } catch (e) {
                          ReusableSnackbar(
                            message: "$e",
                            isError: true,
                            isDefault: false,
                          ).showSnackMessage();
                        } finally {
                          _isLoadingVideo.value = false;
                        }
                      }
                    },
                    child: Container(
                      width: 100.w,
                      height: 37.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          width: 1.w,
                          color: AppColor.pinkButton.withAlpha(87),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: _isLoadingVideo.value
                          ? ReusableCircularProgress.dotProgressIndicator()
                          : ReusableText(
                              text: "+ Add New",
                              color: AppColor.pinkButton,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                    ),
                  );
                }),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            instructionVideos.length > 0
                ? SizedBox(
                    height: 130.w,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: instructionVideos.length,
                      separatorBuilder: (_, __) => SizedBox(width: 10.w),
                      itemBuilder: (ctx, vdIndex) {
                        final serverVideoPath = instructionVideos[vdIndex];
                        final videoPath = serverVideoPath;
                        return HookBuilder(builder: (context) {
                          final _thumbnail = useState<String>('');

                          useEffect(() {
                            Future.microtask(() async {
                              final thumb = await AppThumbnailGenerator().generate(
                                videoPath,
                                quality: 80,
                                position: 1,
                              );
                              _thumbnail.value = thumb ?? '';
                            });
                            return null;
                          }, [videoPath]);
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: const Color(0xffCBCBCB)),
                              color: Colors.white,
                            ),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: _thumbnail.value.isNotEmpty
                                      ? Image.file(
                                          File(_thumbnail.value),
                                          height: 130.w,
                                          width: 130.w,
                                          fit: BoxFit.cover,
                                        )
                                      : Container(
                                          height: 130.w,
                                          width: 130.w,
                                          color: Colors.grey[300],
                                          child: const Center(
                                            child: Icon(
                                              Feather.video,
                                              size: 40,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    displayLargeImage(
                                      context,
                                      path: serverVideoPath,
                                      type: FullScreenType.VIDEO,
                                    );
                                  },
                                  child: SizedBox(
                                    height: 130.w,
                                    width: 130.w,
                                    child: const Center(
                                      child: Icon(
                                        Feather.play_circle,
                                        size: 48,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 4.w,
                                  top: 4.h,
                                  child: ReusableCloseIcon(
                                    onTap: () {
                                      onRemoveInstructionItem(
                                        onYes: () async {
                                          if (instructionVideos.length > vdIndex) {
                                            instructionVideos.removeAt(vdIndex);
                                          }
                                        },
                                        title: 'Delete Video',
                                        message:
                                            'Are you sure you want to remove this Video? This action is permanent.',
                                      );
                                    },
                                  ),
                                ),
                                Positioned(
                                  bottom: -5.h,
                                  left: 0,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColor.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        width: 1.w,
                                        color: AppColor.pinkButton,
                                      ),
                                    ),
                                    padding: EdgeInsets.all(6.w),
                                    child: ReusableText(
                                      text: "${vdIndex + 1}",
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.normal,
                                      color: AppColor.pinkButton,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        });
                      },
                    ),
                  )
                : SizedBox.shrink(),
          ],
        );
      },
    );
  }
}
