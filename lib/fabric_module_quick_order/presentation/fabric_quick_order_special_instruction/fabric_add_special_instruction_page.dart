import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';
import 'package:lovoj/quick_order/widget/drawing_room/drawing_room_screen.dart';

class FabricAddSpecialInstructionPage extends HookWidget {
  FabricAddSpecialInstructionPage();

  @override
  Widget build(BuildContext context) {
    var _notesController = useTextEditingController();
    var _audioPaths = useState<List<AudioRecord>>([]);
    var cameraImage = useState<List<String>>([]);
    var skatechImage = useState<List<Uint8List>>([]);
    var isAddingNotes = useState<bool>(false);
    var notes = useState<List<String>>([]);
    var _isRunning = useState<bool>(false);
    var _isVisible = useState<bool>(false);
    var _isVoice = useState<bool>(false);
    var _isNote = useState<bool>(false);

    void _startTimer() {
      print("Timer started");
      _isVisible.value = true;
      _isRunning.value = true;
    }

    void _pauseTimer() {
      print("Timer paused");
      _isRunning.value = true;
      _isVisible.value = false;
    }

    void _stopTimer() {
      _isRunning.value = false;
    }

    void deleteRecording(index) {
      _audioPaths.value.removeAt(index);
      _audioPaths.notifyListeners();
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

    return Scaffold(
        appBar: ReusableAppBar(
          title: ReusableText(
            text: 'Special Instruction',
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: Color(0xff252836),
          ),
          leading: ReusablebackButton(),
        ),
        body: SafeArea(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                      margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23.w),
                          border: Border.all(
                            color: Color(0xffCBCBCB),
                          ),
                          color: Colors.white),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    height: 109.h,
                                    width: 109.w,
                                    alignment: Alignment.topRight,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.w),
                                      color: Colors.grey.withAlpha(70),
                                      image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                            'https://s3-alpha-sig.figma.com/img/6b73/00c2/064645f11cbb51d1e2122479d70c0243?Expires=1701648000&Signature=UJCYUuZhCz0dcaCMEKg6n2Ev2ut-etKqNuoPXq1KPDv9~Fk58-0P0~79sf8FpO9CL72ZCZQlugD9e6W8b0OOqKfR5M5YhbX5ywVY-9i3qh6XeHNyLNs2Q1pX66sUhLv~XwdxZnkAiqZ4WJqYXBzHcrNf-rSIQtN681OqzYCZYWzclXzEqL0EpRKTLAC9WduWxro5QBZ8RvzsUqGZFSPlz205XGmZEX7qaPaiXlrPHSmjZEUSeWvt2KfRrTro2Ps8~04LzcyoFHEcRp~Y4WsgCOYZQcDhvv3m3NV0uqsrT2-0~HK-tJu8jkQ3Eyq~cgBIibFlt9m4OjcB-kMUtGKI4Q__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4'),
                                      ),
                                    ),
                                  )),
                              SizedBox(
                                width: 25.w,
                              ),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 92.w,
                                      decoration: BoxDecoration(
                                          color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                      child: ReusableText(
                                        textAlign: TextAlign.center,
                                        text: 'Shirt',
                                        fontSize: 16.sp,
                                        color: Colors.white,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    ReusableText(
                                      text: 'Fabric Name: Cotton',
                                      fontSize: 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 3.h,
                                    ),
                                    ReusableText(
                                      text: 'Fabric Material: Cotton',
                                      fontSize: 14.sp,
                                      fontFamily: AppFont.poppins,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                    SizedBox(
                                      height: 3.h,
                                    ),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: "Fabric Quantity",
                                          maxLines: 1,
                                          fontSize: 14.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        ReusableText(
                                          text: "67",
                                          maxLines: 1,
                                          fontSize: 14.sp,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      height: 140.h,
                                      width: 143.w,
                                      margin: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(16),
                                        ),
                                        border: Border.all(
                                          color: Color(0xffE8E6EA),
                                        ),
                                      ),
                                      child: InkWell(
                                          onTap: () {
                                            ReusableImagePicker().imagePicker(context: context).then((imagePath) {
                                              cameraImage.value.add(imagePath!);
                                              cameraImage.notifyListeners();
                                            });
                                          },
                                          child: ReusableSvg(
                                            imageName: SvgImages.camera,
                                            fit: BoxFit.none,
                                          )),
                                    ),
                                    ListView.builder(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: cameraImage.value.length,
                                      itemBuilder: (context, index) {
                                        return Stack(
                                          children: [
                                            Container(
                                              height: 140.h,
                                              width: 142.w,
                                              margin: EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                              ),
                                              child: ReusableImage(
                                                reusableImageType: ReusableImageType.File,
                                                imagePath: cameraImage.value[index],
                                                boxFit: BoxFit.cover,
                                                height: 140.h,
                                                width: 142.w,
                                                gaplessPlayback: true,
                                              ),
                                            ),
                                            Positioned(
                                              right: 10,
                                              child: ReusableCloseIcon(
                                                onTap: () {
                                                  cameraImage.value.removeAt(index);
                                                  cameraImage.notifyListeners();
                                                },
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    )
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      height: 140.h,
                                      width: 143.w,
                                      margin: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(16),
                                        ),
                                        border: Border.all(
                                          color: Color(0xffE8E6EA),
                                        ),
                                      ),
                                      child: InkWell(
                                        onTap: () async {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute<Uint8List>(
                                                builder: (context) => DrawingRoomScreen(),
                                              )).then((value) async {
                                            skatechImage.value.add(value!);
                                            skatechImage.notifyListeners();
                                          });
                                        },
                                        child: ReusableSvg(
                                          fit: BoxFit.none,
                                          imageName: SvgImages.drawpencilIcon,
                                        ),
                                      ),
                                    ),
                                    ListView.builder(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: skatechImage.value.length,
                                      itemBuilder: (context, index) {
                                        return Stack(
                                          children: [
                                            Container(
                                              height: 140.h,
                                              width: 140.w,
                                              margin: EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                border: Border.all(
                                                  color: Color(0xffE8E6EA),
                                                ),
                                              ),
                                              child: ReusableImage(
                                                reusableImageType: ReusableImageType.Memory,
                                                memoryImage: skatechImage.value[index],
                                                boxFit: BoxFit.cover,
                                                height: 140.h,
                                                width: 142.w,
                                                gaplessPlayback: true,
                                              ),
                                            ),
                                            Positioned(
                                                left: 112,
                                                child: ReusableCloseIcon(
                                                  onTap: () {
                                                    skatechImage.value.removeAt(index);
                                                    skatechImage.notifyListeners();
                                                  },
                                                ))
                                          ],
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(16),
                                  ),
                                  border: Border.all(
                                    color: Color(0xffE8E6EA),
                                  ),
                                ),
                                child: ReusableTextField(
                                  controller: _notesController,
                                  cursorColor: AppColor.pinkAuthBackground,
                                  maxLine: 5,
                                  onChanged: (value) {
                                    if (value.trim().isNotEmpty) {
                                      isAddingNotes.value = true;
                                    } else {
                                      isAddingNotes.value = false;
                                    }
                                    isAddingNotes.notifyListeners();
                                  },
                                  hintText: 'Add Note',
                                  hintStyle: TextStyle(
                                    fontFamily: AppFont.poppins,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF000000).withValues(alpha: 0.3),
                                  ),
                                  suffixIcon: isAddingNotes.value
                                      ? IconButton(
                                          onPressed: () {
                                            notes.value.add(_notesController.text);
                                            _notesController.clear();
                                            notes.notifyListeners();
                                          },
                                          icon: Icon(Icons.done),
                                          color: AppColor.pinkButton,
                                        )
                                      : SizedBox.shrink(),
                                  enableBorderColor: Colors.transparent,
                                  focusedBorderColor: Colors.transparent,
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  separatorBuilder: (context, index) => SizedBox(
                                    height: 20.h,
                                  ),
                                  itemCount: notes.value.length,
                                  itemBuilder: (context, index) {
                                    return Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        ReusableText(
                                          text: "Note ${index + 1}: ",
                                          fontFamily: AppFont.poppins,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xff000000),
                                        ),
                                        ReusableText(
                                          text: "${notes.value[index]}",
                                          fontFamily: AppFont.poppins,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff8C8C8C),
                                          maxLines: 3,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ReusableText(
                                text: "Add your Voice:",
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.sp,
                                color: Colors.black,
                              ),
                              // _isRunning.value && _isVisible.value
                              //     ? Center(
                              //         child: StreamBuilder<int>(
                              //           stream: _stopWatchTimer.value.rawTime,
                              //           builder: (context, snapshot) {
                              //             // final displayTime = StopWatchTimer.getDisplayTime(
                              //             //   snapshot.data ?? 0,
                              //             //   milliSecond: false,
                              //             // );
                              //             return ReusableText(
                              //               text: '',
                              //               fontSize: 18.sp,
                              //               fontWeight: FontWeight.w500,
                              //               fontFamily: AppFont.poppins,
                              //             );
                              //           },
                              //         ),
                              //       )
                              //     : SizedBox.shrink(),
                              SizedBox(
                                height: 10.h,
                              ),
                              Center(
                                child: Container(
                                  height: 100.h,
                                  child: ModernAudioRecorder(
                                    isUploadPath: false,
                                    onStart: () {
                                      _stopTimer();
                                      _startTimer();
                                    },
                                    onStopRecord: (path) {
                                      _pauseTimer();
                                      _isVoice.value = true;
                                      _isNote.value = false;
                                      _audioPaths.value.add(AudioRecord(path: path, time: "00:00"));
                                      _audioPaths.notifyListeners();
                                    },
                                  ),
                                ),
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
                                itemCount: _audioPaths.value.length,
                                itemBuilder: (context, index) {
                                  return HookBuilder(builder: (context) {
                                    var _audioPlayer = useAudio();
                                    var formattedDuration = useState<String>(_audioPaths.value[index].time);
                                    var isPlaying = useState<bool>(false);
                                    var _duration = useState<Duration>(Duration.zero);
                                    var _current = useState<Duration>(Duration.zero);

                                    _audioPlayer.setUrl(_audioPaths.value[index].path);

                                    Future<void> playRecord() async {
                                      try {
                                        if (!isPlaying.value) {
                                          print("Playing Recording");
                                          await _audioPlayer.play();
                                          Duration? audioDuration = await _audioPlayer.duration;
                                          _duration.value = audioDuration ?? Duration.zero;
                                          _duration.notifyListeners();
                                          if (audioDuration != null) {
                                            formattedDuration.value = formatDuration(audioDuration);
                                            formattedDuration.notifyListeners();
                                          }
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
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              flex: 8,
                                              child: ProgressBar(
                                                baseBarColor: Colors.grey.withValues(alpha: 0.5),
                                                progressBarColor: AppColor.pinkButton,
                                                thumbColor: Colors.transparent,
                                                thumbGlowColor: Colors.transparent,
                                                timeLabelTextStyle: TextStyle(color: Colors.transparent),
                                                barHeight: 15.h,
                                                progress: _current.value,
                                                total: _duration.value,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 25.w,
                                            ),
                                            SizedBox(
                                              child: ReusableSvg(
                                                imageName: SvgImages.deleteIcon,
                                                onTap: () {
                                                  deleteRecording(index);
                                                },
                                              ),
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
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 215.w),
                      child: ReusableButton(
                        onPressed: () {},
                        text: "Save",
                        textColor: AppColor.pinkText,
                        buttonBackgroundColor: Colors.white,
                        borderSideColor: AppColor.pinkText,
                        hight: 52.h,
                        width: 100.w,
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ReusableButton(
                    onPressed: () {},
                    text: "Incomplete",
                    textColor: AppColor.pinkText,
                    buttonBackgroundColor: Colors.white,
                    borderSideColor: AppColor.pinkText,
                    hight: 52.h,
                    width: 161.w,
                  ),
                  ReusableButton(
                    onPressed: () {},
                    text: "Complete",
                    textColor: Colors.white,
                    buttonBackgroundColor: AppColor.pinkButton,
                    borderSideColor: AppColor.pinkText,
                    hight: 52.h,
                    width: 161.w,
                  ),
                ],
              ),
            ),
          ],
        )));
  }
}

class AudioRecord {
  final String path;
  final String time;

  AudioRecord({required this.path, required this.time});
}
