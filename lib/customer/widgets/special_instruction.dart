import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/my_order_screens/model/my_orders_response.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';

class SpecialInstructionData extends HookWidget {
  final MeasurementDatumProduct? item;
  const SpecialInstructionData({required this.item});

  @override
  Widget build(BuildContext context) {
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

    return item != null && item!.specialInstructions != null && item!.specialInstructions!.isNotEmpty
        ? Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  item!.specialInstructions![0].instructionPhoto != null &&
                          item!.specialInstructions![0].instructionPhoto!.isNotEmpty
                      ? Expanded(
                          child: Column(
                            children: [
                              ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: (item!.specialInstructions![0].instructionPhoto?.length ?? 0),
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: EdgeInsets.all(5.w),
                                    padding: EdgeInsets.all(20.w),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(16),
                                      ),
                                      border: Border.all(
                                        color: Color(0xffE8E6EA),
                                      ),
                                    ),
                                    child: ReusableImage(
                                      reusableImageType: ReusableImageType.Network,
                                      height: 85.h,
                                      width: 90.w,
                                      imageUrl: item!.specialInstructions![0].instructionPhoto![index].toString(),
                                      boxFit: BoxFit.contain,
                                      gaplessPlayback: true,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        )
                      : SizedBox.shrink(),
                  item!.specialInstructions![0].instructionNotes != null &&
                          item!.specialInstructions![0].instructionNotes!.isNotEmpty
                      ? Expanded(
                          child: Column(
                            children: [
                              ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: (item!.specialInstructions![0].instructionNotes?.length ?? 0),
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: EdgeInsets.all(5.w),
                                    padding: EdgeInsets.all(20.w),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(16),
                                      ),
                                      border: Border.all(
                                        color: Color(0xffE8E6EA),
                                      ),
                                    ),
                                    child: ReusableImage(
                                      reusableImageType: ReusableImageType.Network,
                                      height: 85.h,
                                      width: 90.w,
                                      imageUrl: item!.specialInstructions![0].instructionNotes![index].toString(),
                                      boxFit: BoxFit.contain,
                                      gaplessPlayback: true,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              ),
              SizedBox(
                height: item!.specialInstructions![0].instructionHandNotes != null &&
                        item!.specialInstructions![0].instructionHandNotes!.isNotEmpty
                    ? 20.h
                    : 0,
              ),
              item!.specialInstructions![0].instructionHandNotes != null &&
                      item!.specialInstructions![0].instructionHandNotes!.isNotEmpty
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => SizedBox(
                          height: 20.h,
                        ),
                        itemCount: (item!.specialInstructions![0].instructionHandNotes?.length ?? 0),
                        itemBuilder: (context, index) {
                          return Container(
                            width: double.maxFinite,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: ReusableText(
                                    text: "Note 1 :",
                                    fontFamily: AppFont.poppins,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xff000000),
                                  ),
                                ),
                                Expanded(
                                  flex: 8,
                                  child: ReusableText(
                                    text: item!.specialInstructions![0].instructionHandNotes![index].toString(),
                                    fontFamily: AppFont.poppins,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff8C8C8C),
                                    maxLines: 3,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: item!.specialInstructions![0].instructionVoice != null &&
                        item!.specialInstructions![0].instructionVoice!.isNotEmpty
                    ? 20.h
                    : 0,
              ),
              item!.specialInstructions![0].instructionVoice != null &&
                      item!.specialInstructions![0].instructionVoice!.isNotEmpty
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableText(
                          text: "Voices:",
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w700,
                          fontSize: 12.sp,
                          color: Colors.black,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          separatorBuilder: (context, index) => SizedBox(
                            height: 20.h,
                          ),
                          itemCount: (item!.specialInstructions![0].instructionVoice?.length ?? 0),
                          itemBuilder: (context, index) {
                            return HookBuilder(builder: (context) {
                              var _audioPlayer = useAudio();
                              var formattedDuration = useState<String>('');
                              var isPlaying = useState<bool>(false);
                              var _duration = useState<Duration>(Duration.zero);
                              var _current = useState<Duration>(Duration.zero);

                              Future<void> playRecord() async {
                                try {
                                  if (!isPlaying.value) {
                                    _audioPlayer.setUrl(item!.specialInstructions![0].instructionVoice![index]);
                                    _audioPlayer.play();
                                    await _audioPlayer.positionStream.listen((event) {
                                      _current.value = event;
                                      _current.notifyListeners();
                                    });
                                    await _audioPlayer.playerStateStream.listen((event) {
                                      if (!event.playing) {
                                        isPlaying.value = false;
                                      }
                                    });
                                  } else {
                                    _audioPlayer.pause();
                                  }
                                } catch (e) {
                                  debugPrint("Audio Play Error ${e}");
                                }
                              }

                              useEffect(() {
                                WidgetsBinding.instance.addPostFrameCallback((_) async {
                                  _audioPlayer.setUrl(item!.specialInstructions![0].instructionVoice![index]);
                                  Duration? audioDuration = await _audioPlayer.duration;
                                  _duration.value = audioDuration ?? Duration.zero;
                                  _duration.notifyListeners();
                                  if (audioDuration != null) {
                                    formattedDuration.value = formatDuration(audioDuration);
                                    formattedDuration.notifyListeners();
                                  }
                                });
                                return () {};
                              }, []);

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: MediaQuery.sizeOf(context).width * 0.68,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        ReusableText(
                                          text: "Audio ${index + 1}",
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.sp,
                                          color: Colors.black,
                                        ),
                                        ReusableText(
                                          text: formattedDuration.value,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.sp,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 8,
                                        child: ProgressBar(
                                          baseBarColor: Colors.grey.withValues(alpha: 0.5),
                                          progressBarColor: AppColor.pinkButton,
                                          thumbColor: Colors.transparent,
                                          thumbGlowColor: Colors.transparent,
                                          timeLabelTextStyle: TextStyle(color: Colors.transparent),
                                          barHeight: 15.w,
                                          progress: _current.value,
                                          total: _duration.value,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 25.w,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  Center(
                                    child: GestureDetector(
                                      onTap: () {
                                        playRecord();
                                        isPlaying.value = !isPlaying.value;
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(5),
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
                                                  Icons.pause,
                                                  key: Key('pause_icon_key'),
                                                  color: AppColor.pinkButton,
                                                )
                                              : Icon(
                                                  Icons.play_arrow_rounded,
                                                  key: Key('play_icon_key'),
                                                  color: AppColor.pinkButton,
                                                ),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              );
                            });
                          },
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
            ],
          )
        : SizedBox.shrink();
  }
}
