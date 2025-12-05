import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_page.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pro_image_editor/core/enums/editor_mode.dart';
import 'package:pro_image_editor/core/models/editor_callbacks/pro_image_editor_callbacks.dart';
import 'package:pro_image_editor/features/main_editor/main_editor.dart';

class SplInstSketchCametaWidget extends HookWidget {
  final QuickOrderBloc bloc;
  final ValueNotifier isNote;
  final ValueNotifier isVoice;
  final List<String> instructionPhoto;
  final OnRemoveInstructionItem onRemoveInstructionItem;
  const SplInstSketchCametaWidget({
    super.key,
    required this.bloc,
    required this.isNote,
    required this.isVoice,
    required this.instructionPhoto,
    required this.onRemoveInstructionItem,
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
                          child: ReusableSvg(
                            imageName: 'assets/new_svg/camera_sketch.svg',
                            width: 22.w,
                            height: 22.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableText(
                        text: "Sketch Camera",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: () async {
                    if (await _requestPermission(Permission.camera)) {
                      if (state is QuickOrderVoiceNodeUploading && isNote.value == false && isVoice.value == false)
                        return;

                      ReusableImagePicker()
                          .imagePicker(context: context, enableCropping: false)
                          .then((imagePath) async {
                        if (imagePath != null) {
                          isNote.value = true;
                          isVoice.value = false;

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProImageEditor.file(
                                File(imagePath),
                                callbacks: ProImageEditorCallbacks(
                                  onCloseEditor: (EditorMode? onCloseEditor) {
                                    context.pop();
                                  },
                                  onImageEditingComplete: (bytes) async {
                                    Directory dir = await getTemporaryDirectory();
                                    File tempPath =
                                        File("${dir.absolute.path}/${DateTime.now().microsecondsSinceEpoch}.jpeg");
                                    tempPath.writeAsBytesSync(bytes);

                                    bloc.add(
                                      QuickOrderUploadNotesEvent(
                                        isNotes: false,
                                        isVoice: false,
                                        file: tempPath.path,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        }
                      });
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
                        )),
                    alignment: Alignment.center,
                    child: state is QuickOrderVoiceNodeUploading && isNote.value == false && isVoice.value == false
                        ? ReusableCircularProgress.dotProgressIndicator()
                        : ReusableText(
                            text: "+ Add New",
                            color: AppColor.pinkButton,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            instructionPhoto.length > 0
                ? SizedBox(
                    height: 130.w,
                    child: ListView.separated(
                      key: ValueKey('network_images_${instructionPhoto.length}'),
                      scrollDirection: Axis.horizontal,
                      itemCount: instructionPhoto.length,
                      separatorBuilder: (ctx, index) => SizedBox(width: 10.w),
                      itemBuilder: (ctx, pIndex) {
                        debugPrint("🌐 Showing network image at index $pIndex");
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Color(0xffCBCBCB)),
                            color: Colors.white,
                          ),
                          child: Stack(
                            children: [
                              ReusableImage(
                                fullScreen: true,
                                reusableImageType: ReusableImageType.Network,
                                imageUrl: instructionPhoto[pIndex],
                                boxFit: BoxFit.cover,
                                height: 130.w,
                                width: 130.w,
                                borderRadius: BorderRadius.circular(12.r),
                                gaplessPlayback: true,
                              ),
                              Positioned(
                                right: 4.w,
                                top: 4.h,
                                child: ReusableCloseIcon(
                                  onTap: () {
                                    onRemoveInstructionItem(
                                      onYes: () {
                                        instructionPhoto.removeAt(pIndex);
                                      },
                                      title: 'Delete Sketch',
                                      message: 'Are you sure you want to remove this Sketch? This action is permanent.',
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
                                    text: "${pIndex + 1}",
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.normal,
                                    color: AppColor.pinkButton,
                                  ),
                                ),
                              )
                            ],
                          ),
                        );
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
