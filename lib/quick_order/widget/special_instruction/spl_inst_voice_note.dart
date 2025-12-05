import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_page.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';
import 'package:permission_handler/permission_handler.dart';

class SplInstVoiceNoteWidget extends HookWidget {
  final QuickOrderBloc bloc;
  final ValueNotifier isNote;
  final ValueNotifier isVoice;
  final List<String> instructionVoices;
  final OnRemoveInstructionItem onRemoveInstructionItem;
  final Function(String value) onVoiceSaved;
  const SplInstVoiceNoteWidget({
    super.key,
    required this.bloc,
    required this.instructionVoices,
    required this.isNote,
    required this.isVoice,
    required this.onRemoveInstructionItem,
    required this.onVoiceSaved,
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
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1.w,
                            color: AppColor.pinkButton,
                          ),
                        ),
                        child: Center(
                          child: ReusableSvg(
                            imageName: 'assets/new_svg/micPinkIcon.svg',
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ReusableText(
                        text: "Voice Notes",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: () async {
                    if (state is QuickOrderVoiceNodeUploading) return;

                    if (await _requestPermission(Permission.microphone)) {
                      showModalBottomSheet(
                        context: context,
                        isDismissible: true,
                        barrierColor: Colors.black.withValues(alpha: 0.7),
                        enableDrag: true,
                        showDragHandle: true,
                        builder: (ctx) {
                          return HookBuilder(builder: (ctx) {
                            var _audio = useState<AudioRecord?>(null);
                            var isSaving = useState<bool>(false);
                            var isRecording = useState<bool>(false);
                            var _audioPlayer = useAudio();
                            var isPlaying = useState<bool>(false);
                            var _duration = useState<Duration>(Duration.zero);
                            var _current = useState<Duration>(Duration.zero);
                            Future<void> playRecord() async {
                              try {
                                if (!isPlaying.value) {
                                  _audioPlayer.play();
                                  isPlaying.value = true;
                                  isPlaying.notifyListeners();
                                  try {
                                    await _audioPlayer.positionStream.listen((event) {
                                      try {
                                        _current.value = event;
                                        _current.notifyListeners();
                                      } catch (e) {
                                        debugPrint("Error in changing State $e");
                                      }
                                    });
                                  } catch (e) {
                                    debugPrint("Error in Postion Stream $e");
                                  }
                                  try {
                                    await _audioPlayer.playerStateStream.listen((event) {
                                      debugPrint("Event ${event}");
                                      if (event.processingState == ProcessingState.completed) {
                                        try {
                                          _audioPlayer.seek(Duration.zero);
                                          _audioPlayer.pause();
                                        } catch (e) {
                                          debugPrint("Error in Stopping State $e");
                                        }

                                        try {
                                          isPlaying.value = false;
                                          _current.value = Duration.zero;
                                          _current.notifyListeners();
                                          isPlaying.notifyListeners();
                                        } catch (e) {
                                          debugPrint("Error in changing State $e");
                                        }
                                      }
                                    });
                                  } catch (e) {
                                    debugPrint("Error in Player State Stream $e");
                                  }
                                } else {
                                  _audioPlayer.pause();
                                  isPlaying.value = false;
                                  isPlaying.notifyListeners();
                                }
                              } catch (e) {
                                debugPrint("Audio Play Error ${e}");
                              }
                            }

                            return Container(
                              padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
                              height: 350.h,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ReusableText(
                                    text: "Voice Notes",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 20.sp,
                                  ),
                                  SizedBox(
                                    height: 45.h,
                                  ),
                                  _audio.value == null
                                      ? Center(
                                          child: ModernAudioRecorder(
                                            size: 50.sp,
                                            showTimer: true,
                                            startOnTap: true,
                                            onTapStopRecord: (path, time) async {
                                              isVoice.value = true;
                                              isNote.value = false;
                                              isSaving.value = true;
                                              isSaving.notifyListeners();
                                              Dio dio = sl<Dio>();
                                              FormData form = FormData();
                                              form.files.add(
                                                  MapEntry('InstructionVoice', await MultipartFile.fromFile(path)));

                                              try {
                                                var response = await dio.post(
                                                  ApiUrls.quickOrderInstructionUpload,
                                                  data: form,
                                                );
                                                _audio.value = AudioRecord(
                                                  path: response.data['specialInstructions'][0]['instructionVoice'][0]
                                                      [0],
                                                  time: time,
                                                );
                                                _audio.notifyListeners();
                                              } catch (e) {
                                                debugPrint("Audio Upload Error  ${e}");
                                                ReusableSnackbar(
                                                        message: "Audio Upload Error  ${e}",
                                                        isDefault: false,
                                                        isError: true)
                                                    .showSnackMessage();
                                              }
                                              try {
                                                await _audioPlayer.setUrl(_audio.value!.path);
                                                _duration.value = await _audioPlayer.duration ?? Duration.zero;
                                                _duration.notifyListeners();
                                              } catch (e) {
                                                debugPrint("Error Playing Audio ${e}");
                                                ReusableSnackbar(message: "${e}", isDefault: false, isError: true)
                                                    .showSnackMessage();
                                              }
                                              isSaving.value = false;
                                              isSaving.notifyListeners();
                                            },
                                            onStart: () {
                                              isRecording.value = true;
                                              isRecording.notifyListeners();
                                            },
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(
                                    height: _audio.value == null ? 25.h : 0,
                                  ),
                                  isSaving.value
                                      ? Center(child: ReusableCircularProgress.circularProgressIndicator())
                                      : SizedBox.shrink(),
                                  _audio.value == null
                                      ? Align(
                                          alignment: Alignment.center,
                                          child: ReusableText(
                                            text: isRecording.value ? "Tap to Stop Recording.." : "Tap to Record",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                  _audio.value != null
                                      ? Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: MediaQuery.sizeOf(context).width,
                                              child: ReusableText(
                                                text: "Recorded Audio",
                                                fontFamily: AppFont.poppins,
                                                fontWeight: FontWeight.w700,
                                                fontSize: 14.sp,
                                                color: Colors.black,
                                              ),
                                            ),
                                            ProgressBar(
                                              baseBarColor: Colors.grey.withValues(alpha: 0.5),
                                              progressBarColor: AppColor.pinkButton,
                                              thumbColor: Colors.transparent,
                                              thumbGlowColor: Colors.transparent,
                                              timeLabelLocation: TimeLabelLocation.above,
                                              timeLabelTextStyle:
                                                  TextStyle(color: AppColor.pinkButton, fontSize: 12.sp),
                                              barHeight: 6.w,
                                              progress: _current.value,
                                              total: _duration.value,
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Center(
                                              child: GestureDetector(
                                                onTap: () {
                                                  playRecord();
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Color(0xffFFFFFF),
                                                    border: Border.all(width: 2.w, color: AppColor.greyBackground),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Color.fromARGB(10, 0, 0, 0),
                                                        blurRadius: 4.r,
                                                        spreadRadius: 0,
                                                      ),
                                                    ],
                                                  ),
                                                  child: AnimatedSwitcher(
                                                    duration: Duration(milliseconds: 300),
                                                    child: isPlaying.value
                                                        ? Icon(
                                                            Feather.pause_circle,
                                                            key: Key('pause_icon_key'),
                                                            color: AppColor.pinkButton,
                                                            size: 35.sp,
                                                          )
                                                        : Icon(
                                                            Feather.play_circle,
                                                            key: Key('play_icon_key'),
                                                            color: AppColor.pinkButton,
                                                            size: 35.sp,
                                                          ),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        )
                                      : SizedBox.shrink(),
                                  SizedBox(
                                    height: 25.h,
                                  ),
                                  _audio.value != null
                                      ? Align(
                                          alignment: Alignment.center,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              ReusableButton(
                                                hight: 47.h,
                                                width: 160.w,
                                                buttonBackgroundColor: Colors.white,
                                                borderSideColor: AppColor.pinkButton,
                                                textColor: AppColor.pinkButton,
                                                fontWeight: FontWeight.w400,
                                                onPressed: () {
                                                  _audio.value = null;
                                                  _audio.notifyListeners();
                                                },
                                                text: 'Record Again',
                                                fontSize: 16.sp,
                                              ),
                                              SizedBox(
                                                width: 10.w,
                                              ),
                                              ReusableButton(
                                                hight: 47.h,
                                                width: 120.w,
                                                fontWeight: FontWeight.w500,
                                                onPressed: () async {
                                                  if (_audio.value != null) {
                                                    onVoiceSaved.call(_audio.value!.path);
                                                    context.pop();
                                                  }
                                                },
                                                text: 'Save',
                                              ),
                                            ],
                                          ),
                                        )
                                      : SizedBox.shrink(),
                                ],
                              ),
                            );
                          });
                        },
                      );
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
                    child: ReusableText(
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
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (ctx, vIndex) {
                final voicePath = instructionVoices[vIndex];
                return HookBuilder(
                  builder: (context) {
                    var _audioPlayer = useAudio();
                    var isPlaying = useState<bool>(false);
                    var _duration = useState<Duration>(Duration.zero);
                    var _current = useState<Duration>(Duration.zero);
                    Future<void> playRecord() async {
                      try {
                        if (!isPlaying.value) {
                          _audioPlayer.play();
                          isPlaying.value = true;
                          isPlaying.notifyListeners();
                          try {
                            await _audioPlayer.positionStream.listen((event) {
                              try {
                                _current.value = event;
                                _current.notifyListeners();
                              } catch (e) {
                                debugPrint("Error in changing State $e");
                              }
                            });
                          } catch (e) {
                            debugPrint("Error in Postion Stream $e");
                          }
                          try {
                            await _audioPlayer.playerStateStream.listen((event) {
                              if (event.processingState == ProcessingState.completed) {
                                try {
                                  _audioPlayer.seek(Duration.zero);
                                  _audioPlayer.pause();
                                } catch (e) {
                                  debugPrint("Error in Stopping State $e");
                                }
                                try {
                                  isPlaying.value = false;
                                  _current.value = Duration.zero;
                                  _current.notifyListeners();
                                  isPlaying.notifyListeners();
                                } catch (e) {
                                  debugPrint("Error in changing State $e");
                                }
                              }
                            });
                          } catch (e) {
                            debugPrint("Error in Player State Stream $e");
                          }
                        } else {
                          _audioPlayer.pause();
                          isPlaying.value = false;
                          isPlaying.notifyListeners();
                        }
                      } catch (e) {
                        debugPrint("Audio Play Error here");
                      }
                    }

                    useEffect(() {
                      Future.microtask(() async {
                        try {
                          await _audioPlayer.setUrl(voicePath);
                          _duration.value = await _audioPlayer.duration ?? Duration.zero;
                          _duration.notifyListeners();
                        } catch (e) {
                          debugPrint("Error Playing Audio $e");
                        }
                      });
                      return null;
                    }, [voicePath]);

                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(color: Color(0xffCBCBCB)),
                        color: Colors.white,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          displayLargeImage(
                            context,
                            path: voicePath,
                            type: FullScreenType.AUDIO,
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: MediaQuery.sizeOf(context).width,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: ReusableText(
                                      text: "Voice Note",
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14.sp,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(width: 15.w),
                                  ReusableCloseIcon(
                                    icon: Feather.trash,
                                    onTap: () {
                                      onRemoveInstructionItem(
                                        onYes: () {
                                          if (instructionVoices.length > vIndex) {
                                            instructionVoices.removeAt(vIndex);
                                          }
                                        },
                                        title: 'Delete Voice Note',
                                        message:
                                            'Are you sure you want to remove this Voice Note? This action is permanent.',
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: ProgressBar(
                                    baseBarColor: Colors.grey.withValues(alpha: 0.5),
                                    progressBarColor: AppColor.pinkButton,
                                    thumbColor: Colors.transparent,
                                    timeLabelLocation: TimeLabelLocation.below,
                                    timeLabelTextStyle: TextStyle(color: AppColor.pinkButton, fontSize: 10.sp),
                                    barHeight: 6.w,
                                    progress: _current.value,
                                    total: _duration.value,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                GestureDetector(
                                  onTap: () {
                                    playRecord();
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffFFFFFF),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color.fromARGB(10, 0, 0, 0),
                                          blurRadius: 4,
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadiusDirectional.circular(100.w),
                                    ),
                                    child: AnimatedSwitcher(
                                      duration: Duration(milliseconds: 300),
                                      child: isPlaying.value
                                          ? Icon(
                                              Feather.pause_circle,
                                              size: 24.sp,
                                              key: Key('pause_icon_key'),
                                              color: AppColor.pinkButton,
                                            )
                                          : Icon(
                                              Feather.play_circle,
                                              size: 24.sp,
                                              key: Key('play_icon_key'),
                                              color: AppColor.pinkButton,
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              separatorBuilder: (ctx, index) => SizedBox(height: 10.h),
              itemCount: instructionVoices.length,
              shrinkWrap: true,
              addRepaintBoundaries: true,
            ),
          ],
        );
      },
    );
  }
}
