// ignore_for_file: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member

import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/data_constant/video_thumb_generator.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';

class StitchingSpecialInstruction extends HookWidget {
  final Data item;
  const StitchingSpecialInstruction({required this.item});

  @override
  Widget build(BuildContext context) {
    return item.specialInstructions != null && item.specialInstructions!.isNotEmpty
        ? ListView.separated(
            separatorBuilder: (context, index) => SizedBox(
              height: 15.h,
            ),
            itemCount: item.specialInstructions!.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            addRepaintBoundaries: true,
            itemBuilder: (context, index) {
              SpecialInstruction spl = item.specialInstructions![index];
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey[300]!,
                    ),
                    borderRadius: BorderRadius.circular(10.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReusableText(
                      text: "Instruction ${index + 1}",
                      fontSize: 16.sp,
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    spl.instructionPhoto != null && spl.instructionPhoto!.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Sketch Camera",
                                fontSize: 16.sp,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              SizedBox(
                                height: 80.h,
                                child: ListView.separated(
                                  physics: ClampingScrollPhysics(),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.zero,
                                  addRepaintBoundaries: true,
                                  addAutomaticKeepAlives: true,
                                  itemBuilder: (context, pIndex) {
                                    String photo = spl.instructionPhoto![pIndex];
                                    return Container(
                                      width: 80.w,
                                      height: 80.w,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12.r),
                                        border: Border.all(
                                          color: Color(0xff979797),
                                        ),
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          final imageUrl = photo;
                                          displayLargeImage(
                                            context,
                                            path: imageUrl,
                                            imageType: ReusableImageType.Network,
                                          );
                                        },
                                        child: Center(
                                          child: ReusableImage(
                                            imageUrl: photo,
                                            width: 80.w,
                                            height: 80.w,
                                            boxFit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  separatorBuilder: (context, index) => SizedBox(
                                    width: 10.w,
                                  ),
                                  itemCount: spl.instructionPhoto?.length ?? 0,
                                ),
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                    SizedBox(
                      height: 15.h,
                    ),
                    spl.instructionNotes != null && spl.instructionNotes!.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Video Notes",
                                fontSize: 16.sp,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              SizedBox(
                                height: 80.h,
                                child: ListView.separated(
                                  physics: ClampingScrollPhysics(),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.zero,
                                  addRepaintBoundaries: true,
                                  addAutomaticKeepAlives: true,
                                  itemBuilder: (context, pIndex) {
                                    String video = spl.instructionNotes![pIndex];
                                    return HookBuilder(builder: (context) {
                                      var _thumbnail = useState<String>('');
                                      useEffect(() {
                                        Future.microtask(() async {
                                          final _thumbnailFile = await AppThumbnailGenerator().generate(
                                            video,
                                            quality: 80,
                                            position: 1,
                                          );
                                          _thumbnail.value = _thumbnailFile ?? '';
                                          _thumbnail.notifyListeners();
                                        });
                                        return null;
                                      }, [video]);
                                      return Container(
                                        width: 80.w,
                                        height: 80.w,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.r),
                                          border: Border.all(
                                            color: Color(0xff979797),
                                          ),
                                        ),
                                        child: Center(
                                          child: Stack(
                                            children: [
                                              ReusableImage(
                                                imagePath: _thumbnail.value,
                                                reusableImageType: ReusableImageType.File,
                                                width: 80.w,
                                                height: 80.w,
                                                boxFit: BoxFit.cover,
                                                fullScreen: true,
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  displayLargeImage(context, path: video, type: FullScreenType.VIDEO);
                                                },
                                                child: Container(
                                                  width: 80.w,
                                                  height: 80.w,
                                                  child: Center(
                                                    child: Icon(
                                                      Feather.play_circle,
                                                      size: 48.sp,
                                                      color: AppColor.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    });
                                  },
                                  separatorBuilder: (context, index) => SizedBox(
                                    width: 10.w,
                                  ),
                                  itemCount: spl.instructionNotes?.length ?? 0,
                                ),
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Divider(),
                    ),
                    spl.instructionVoice != null && spl.instructionVoice!.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Voice Notes",
                                fontSize: 16.sp,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                addRepaintBoundaries: true,
                                addAutomaticKeepAlives: true,
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, vIndex) {
                                  String e = spl.instructionVoice![vIndex];
                                  return HookBuilder(builder: (context) {
                                    var _audioPlayer = useAudio();
                                    var formattedDuration = useState<String>('');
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

                                    String formatDuration(Duration duration) {
                                      int hours = duration.inHours;
                                      int minutes = duration.inMinutes.remainder(60);
                                      int seconds = duration.inSeconds.remainder(60);
                                      if (hours > 0) {
                                        return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
                                      } else {
                                        return '$minutes:${seconds.toString().padLeft(2, '0')}';
                                      }
                                    }

                                    useEffect(() {
                                      Future.microtask(() async {
                                        await _audioPlayer.setUrl(e);
                                        _duration.value = await _audioPlayer.duration ?? Duration.zero;
                                        _duration.notifyListeners();

                                        formattedDuration.value = formatDuration(_duration.value);
                                        formattedDuration.notifyListeners();
                                      });
                                      return () {
                                        _audioPlayer.dispose();
                                      };
                                    }, [e]);

                                    return GestureDetector(
                                      onTap: () {
                                        displayLargeImage(context, path: e, type: FullScreenType.AUDIO);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(10.w),
                                        decoration: BoxDecoration(
                                            border: Border.all(color: Colors.grey[300]!),
                                            borderRadius: BorderRadius.circular(12.r)),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            ReusableText(
                                              text: "Audio ${vIndex + 1}",
                                              fontFamily: AppFont.poppins,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14.sp,
                                              color: Colors.black,
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    playRecord();
                                                  },
                                                  child: Container(
                                                    padding: EdgeInsets.all(6.w),
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(color: AppColor.black, width: 2.w),
                                                    ),
                                                    child: AnimatedSwitcher(
                                                      duration: Duration(milliseconds: 300),
                                                      child: isPlaying.value
                                                          ? Icon(
                                                              Feather.pause_circle,
                                                              key: Key('pause_icon_key'),
                                                              color: AppColor.pinkButton,
                                                              size: 24.sp,
                                                            )
                                                          : Icon(
                                                              Feather.play_circle,
                                                              key: Key('play_icon_key'),
                                                              color: AppColor.pinkButton,
                                                              size: 24.sp,
                                                            ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 15.w,
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: ProgressBar(
                                                    baseBarColor: Colors.grey.withValues(alpha: 0.5),
                                                    progressBarColor: AppColor.pinkButton,
                                                    thumbColor: Colors.transparent,
                                                    thumbGlowColor: Colors.transparent,
                                                    timeLabelLocation: TimeLabelLocation.above,
                                                    timeLabelTextStyle: TextStyle(
                                                      fontSize: 10.sp,
                                                      color: AppColor.pinkButton,
                                                      fontFamily: AppFont.poppins,
                                                    ),
                                                    barHeight: 6.w,
                                                    progress: _current.value,
                                                    total: _duration.value,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                    // Container(
                                    //   padding: EdgeInsets.all(10.w),
                                    //   decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(12.r)),
                                    //   child: Column(
                                    //     crossAxisAlignment: CrossAxisAlignment.start,
                                    //     mainAxisAlignment: MainAxisAlignment.center,
                                    //     children: [
                                    //       Container(
                                    //         width: (MediaQuery.sizeOf(context).width * 0.65).w,
                                    //         child: Row(
                                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //           children: [
                                    //             ReusableText(
                                    //               text: "Audio ${vIndex + 1}",
                                    //               fontFamily: AppFont.poppins,
                                    //               fontWeight: FontWeight.w700,
                                    //               fontSize: 14.sp,
                                    //               color: Colors.black,
                                    //             ),
                                    //             ReusableText(
                                    //               text: formattedDuration.value,
                                    //               fontFamily: AppFont.poppins,
                                    //               fontWeight: FontWeight.w500,
                                    //               fontSize: 14.sp,
                                    //               color: Colors.black,
                                    //             ),
                                    //           ],
                                    //         ),
                                    //       ),
                                    //       SizedBox(
                                    //         height: 10.h,
                                    //       ),
                                    //       Row(
                                    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //         crossAxisAlignment: CrossAxisAlignment.start,
                                    //         children: [
                                    //           Expanded(
                                    //             flex: 8,
                                    //             child: ProgressBar(
                                    //               baseBarColor: Colors.grey.withValues(alpha: 0.5),
                                    //               progressBarColor: AppColor.pinkButton,
                                    //               thumbColor: Colors.transparent,
                                    //               thumbGlowColor: Colors.transparent,
                                    //               timeLabelTextStyle: TextStyle(color: Colors.transparent),
                                    //               barHeight: 15.w,
                                    //               progress: _current.value,
                                    //               total: _duration.value,
                                    //             ),
                                    //           ),
                                    //           SizedBox(
                                    //             width: 15.w,
                                    //           ),
                                    //           GestureDetector(
                                    //             onTap: () {
                                    //               playRecord();
                                    //             },
                                    //             child: AnimatedSwitcher(
                                    //               duration: Duration(milliseconds: 300),
                                    //               child: isPlaying.value
                                    //                   ? Icon(
                                    //                       Feather.pause_circle,
                                    //                       key: Key('pause_icon_key'),
                                    //                       color: AppColor.pinkButton,
                                    //                       size: 20.sp,
                                    //                     )
                                    //                   : Icon(
                                    //                       Feather.play_circle,
                                    //                       key: Key('play_icon_key'),
                                    //                       color: AppColor.pinkButton,
                                    //                       size: 20.sp,
                                    //                     ),
                                    //             ),
                                    //           )
                                    //         ],
                                    //       ),
                                    //     ],
                                    //   ),
                                    // );
                                  });
                                },
                                separatorBuilder: (context, index) => SizedBox(
                                  height: 10.h,
                                ),
                                itemCount: spl.instructionVoice?.length ?? 0,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: Divider(),
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                    spl.instructionHandNotes != null && spl.instructionHandNotes!.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: 'Hand Notes',
                                fontSize: 16.sp,
                                fontFamily: AppFont.jost,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              ListView.separated(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                addRepaintBoundaries: true,
                                addAutomaticKeepAlives: true,
                                padding: EdgeInsets.zero,
                                itemBuilder: (context, nIndex) {
                                  String handNotes = spl.instructionHandNotes![nIndex];
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: ReusableText(
                                          text: "Note ${nIndex + 1}: ",
                                          fontFamily: AppFont.poppins,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff000000),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 9,
                                        child: ReusableText(
                                          text: "${handNotes}",
                                          fontFamily: AppFont.poppins,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff8C8C8C),
                                          maxLines: 10,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                                separatorBuilder: (context, index) => SizedBox.shrink(),
                                itemCount: spl.instructionHandNotes?.length ?? 0,
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              );
            },
          )
        : SizedBox.shrink();
  }
}
