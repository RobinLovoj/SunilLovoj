// // ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member, must_be_immutable

// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_font_icons/flutter_font_icons.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:lovoj/Cutter/widget/timer.dart';
// import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
// import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
// import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
// import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
// import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
// import 'package:lovoj/app/app_camera/reusable_video_picker.dart';
// import 'package:lovoj/app/app_color/app_color.dart';
// import 'package:lovoj/app/app_font/app_font.dart';
// import 'package:lovoj/app/app_png_images/png_images.dart';
// import 'package:lovoj/app/app_svg_images/svg_images.dart';
// import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
// import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
// import 'package:lovoj/master_tailor/mockdata/master_tailor_mock_data.dart';
// import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
// import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';

// AudioPlayer _audio = AudioPlayer();

// class WokerMasterTailorItemWidget extends HookWidget {
//   WokerMasterTailorItemWidget({
//     required this.item,
//     required this.index,
//   });
//   final MasterTailorProductItem item;
//   final int index;

//   @override
//   Widget build(BuildContext context) {
//     final _timeSave = useState<String>('');
//     final _reasonController = useTextEditingController();
//     final _stopWatchTimer = useState<StopWatchTimer>(StopWatchTimer());
//     final _autoTimer = useState<StopWatchTimer>(StopWatchTimer());

//     var _isRunning = useState(false);
//     var _isPaused = useState(false);
//     var _isFinish = useState(false);
//     var _isTimerActive = useState(false);
//     var _videoStartWork1 = useState<String?>(null);
//     var _imageView = useState<String>('');

//     var _isProblem = useState<bool>(false);

//     void _startTimer() {
//       print("Timer started");
//       _stopWatchTimer.value.onStartTimer();
//       _isRunning.value = true;
//       _isPaused.value = false;
//     }

//     void _pauseTimer() {
//       print("Timer paused");
//       _stopWatchTimer.value.onStopTimer();
//       _isRunning.value = false;
//       _isPaused.value = true;
//     }

//     useEffect(() {
//       if (index == 0) {
//         _autoTimer.value.setPresetTime(mSec: 3600000);
//         _autoTimer.value.onStartTimer();
//       } else if (index == 1) {
//         _autoTimer.value.setPresetTime(mSec: 9000000);
//         _autoTimer.value.onStartTimer();
//       }

//       return () {};
//     }, []);

//     void ProblemDialog() {
//       ReusableDailog(
//           borderRadius: 32.w,
//           barrierDismiss: true,
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: 32.w,
//           ),
//           context: context,
//           child: HookBuilder(builder: (context) {
//             var _isVoiceTime = useState<String>('');
//             var _isVoicePath = useState<String>('');
//             var isPlaying = useState<bool>(false);
//             var _isRecording = useState<bool>(false);
//             var _duration = useState<Duration>(Duration.zero);
//             var _current = useState<Duration>(Duration.zero);

//             Future<void> _playAudio() async {
//               if (isPlaying.value) {
//                 await _audio.pause();
//                 isPlaying.value = false;
//                 isPlaying.notifyListeners();
//               } else {
//                 if (_isVoicePath.value.isNotEmpty) {
//                   await _audio.play(DeviceFileSource(_isVoicePath.value));
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     isPlaying.value = true;
//                     isPlaying.notifyListeners();
//                   });
//                 }
//                 await _audio.getDuration().then((value) {
//                   Duration? audioDuration = value;
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     _duration.value = audioDuration ?? Duration.zero;
//                     _duration.notifyListeners();
//                   });
//                 });
//                 await _audio.onPositionChanged.listen((event) {
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     _current.value = event;
//                     _current.notifyListeners();
//                   });
//                 });
//                 await _audio.onPlayerStateChanged.listen((event) {
//                   if (event == PlayerState.completed) {
//                     WidgetsBinding.instance.addPostFrameCallback((_) {
//                       isPlaying.value = false;
//                       isPlaying.notifyListeners();
//                     });
//                   }
//                 });
//               }
//             }

//             return Container(
//               margin: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
//               height: _isVoicePath.value.isEmpty && !_isRecording.value
//                   ? 150.h
//                   : _isRecording.value
//                       ? 190.h
//                       : 420.h,
//               child: Column(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(),
//                         ReusableText(
//                           textAlign: TextAlign.center,
//                           text: "Problem",
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           textStyle: TextStyle(
//                             fontSize: 20.sp,
//                             color: Colors.black,
//                             fontWeight: FontWeight.w700,
//                             fontFamily: AppFont.poppins,
//                           ),
//                         ),
//                         ReusableCloseIcon(
//                           height: 24.h,
//                           width: 24.w,
//                           size: 18.h,
//                           backgroundColor: AppColor.pinkButton,
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       ModernAudioRecorder(
//                         height: 24.h,
//                         width: 24.w,
//                         startOnTap: true,
//                         showTimer: true,
//                         onStart: () {
//                           _isRecording.value = true;
//                           _isRecording.notifyListeners();
//                           _isVoiceTime.value = '';
//                           _isVoicePath.value = '';
//                           _isVoiceTime.notifyListeners();
//                           _isVoicePath.notifyListeners();
//                         },
//                         onTapStopRecord: (path, time) {
//                           _isRecording.value = false;
//                           _isRecording.notifyListeners();
//                           _isVoiceTime.value = time;
//                           _isVoicePath.value = path;
//                           _isVoiceTime.notifyListeners();
//                           _isVoicePath.notifyListeners();
//                         },
//                       ),
//                       SizedBox(
//                         height: 10.h,
//                       ),
//                       ReusableText(
//                         textAlign: TextAlign.center,
//                         text: !_isRecording.value ? "Tap to Record" : "Tap to Stop Recording",
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         textStyle: TextStyle(
//                           fontSize: 22.sp,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontFamily: AppFont.poppins,
//                         ),
//                       ),
//                       _isVoicePath.value.isEmpty
//                           ? SizedBox.shrink()
//                           : Column(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 SizedBox(
//                                   height: 10.h,
//                                 ),
//                                 Container(
//                                   width: MediaQuery.sizeOf(context).width * 0.68,
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       ReusableText(
//                                         text: "Audio",
//                                         fontFamily: AppFont.poppins,
//                                         fontWeight: FontWeight.w700,
//                                         fontSize: 12.sp,
//                                         color: Colors.black,
//                                       ),
//                                       ReusableText(
//                                         text: _isVoiceTime.value,
//                                         fontFamily: AppFont.poppins,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 12.sp,
//                                         color: Colors.black,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Expanded(
//                                       flex: 8,
//                                       child: ProgressBar(
//                                         baseBarColor: Colors.grey.withValues(alpha: 0.5),
//                                         progressBarColor: AppColor.pinkButton,
//                                         thumbColor: Colors.transparent,
//                                         thumbGlowColor: Colors.transparent,
//                                         timeLabelTextStyle: TextStyle(color: Colors.transparent),
//                                         barHeight: 15.w,
//                                         progress: _current.value,
//                                         total: _duration.value,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 Center(
//                                   child: GestureDetector(
//                                     onTap: () {
//                                       _playAudio();
//                                     },
//                                     child: Container(
//                                       padding: EdgeInsets.all(5),
//                                       decoration: BoxDecoration(
//                                         color: Color(0xffFFFFFF),
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color: Color.fromARGB(10, 0, 0, 0),
//                                             blurRadius: 4,
//                                             spreadRadius: 0,
//                                           ),
//                                         ],
//                                         borderRadius: BorderRadiusDirectional.circular(100.w),
//                                       ),
//                                       child: AnimatedSwitcher(
//                                         duration: Duration(milliseconds: 300),
//                                         child: isPlaying.value
//                                             ? Icon(
//                                                 Icons.pause,
//                                                 key: Key('pause_icon_key'),
//                                                 color: AppColor.pinkButton,
//                                               )
//                                             : Icon(
//                                                 Icons.play_arrow_rounded,
//                                                 key: Key('play_icon_key'),
//                                                 color: AppColor.pinkButton,
//                                               ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   height: 10.h,
//                                 ),
//                                 ReusableText(
//                                   textAlign: TextAlign.center,
//                                   text: "Reason",
//                                   maxLines: 1,
//                                   overflow: TextOverflow.ellipsis,
//                                   textStyle: TextStyle(
//                                     fontSize: 18.sp,
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.w400,
//                                     fontFamily: AppFont.poppins,
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   height: 5.h,
//                                 ),
//                                 Container(
//                                   width: 243.w,
//                                   child: ReusableTextField(
//                                     maxLine: 3,
//                                     controller: _reasonController,
//                                     boderRadius: 4.w,
//                                     hintText: '',
//                                     onChanged: (value) {},
//                                     onFieldSubmitted: (value) {},
//                                     focusedBorderColor: AppColor.pinkButton,
//                                     color: Color(0xffe8e6ea),
//                                     enableBorderColor: Color(0xffe8e6ea),
//                                     hintColor: Color(0xff8C8C8C),
//                                     borderWidth: 1.w,
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(4.w),
//                                       borderSide: BorderSide(
//                                         width: 1.w,
//                                         color: Color(0xffe8e6ea),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   height: 10.h,
//                                 ),
//                                 Center(
//                                   child: ReusableButton(
//                                     isBoxDecoration: true,
//                                     width: 135.w,
//                                     hight: 52.h,
//                                     onPressed: () {
//                                       _isProblem.value = true;
//                                       Navigator.pop(context);
//                                     },
//                                     text: 'Save',
//                                     fontSize: 16.sp,
//                                     fontWeight: FontWeight.w600,
//                                     textColor: AppColor.whiteText,
//                                     borderSideColor: AppColor.pinkButtonShadowColor,
//                                     fontFamily: AppFont.poppins,
//                                     borderRadius: 15.w,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                 ],
//               ),
//             );
//           })).simple();
//     }

//     Widget buildFinishUI() {
//       return Visibility(
//         visible: _isFinish.value,
//         child: Center(
//           child: Container(
//             width: double.maxFinite,
//             padding: EdgeInsets.symmetric(horizontal: 60.w),
//             child: Wrap(
//               crossAxisAlignment: WrapCrossAlignment.center,
//               alignment: WrapAlignment.center,
//               direction: Axis.horizontal,
//               children: [
//                 ReusableText(
//                   text: 'The task completed in',
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w500,
//                   color: Color(0xff000000),
//                 ),
//                 ReusableText(
//                   textAlign: TextAlign.center,
//                   maxLines: 2,
//                   text: _timeSave.value,
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w500,
//                   color: AppColor.pinkText,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     Widget buildTimerUI() {
//       return _isProblem.value
//           ? ReusableText(
//               textAlign: TextAlign.center,
//               maxLines: 2,
//               text: 'There is some problem',
//               fontSize: 16.sp,
//               fontWeight: FontWeight.w500,
//               fontFamily: AppFont.poppins,
//               color: AppColor.pinkText,
//             )
//           : Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 ReusableText(
//                   text: 'Timer',
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w500,
//                   fontFamily: AppFont.poppins,
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     print("Tapped on the icon");

//                     _isRunning.value ? _pauseTimer() : _startTimer();
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Color(0xffFFFFFF),
//                       borderRadius: BorderRadiusDirectional.circular(100.w),
//                       boxShadow: [
//                         BoxShadow(
//                           blurRadius: 4,
//                           spreadRadius: 0,
//                           offset: Offset(0, 1),
//                           color: Color.fromARGB(0, 0, 0, 10),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Container(
//                   width: 200.w,
//                   child: ReusableTimerWidget(
//                     startTime: DateTime.now(),
//                     showDay: false,
//                     showSeonds: true,
//                     onChange: (timer) {
//                       _timeSave.value = "${timer.hours} hours ${timer.minutes} minutes ${timer.seconds} seconds";
//                     },
//                     seperator: ReusableText(
//                       text: ":",
//                       fontSize: 36.sp,
//                       fontWeight: FontWeight.w600,
//                       fontFamily: AppFont.poppins,
//                       color: Color(0xff252836),
//                     ),
//                     child: (context, time, title) {
//                       return Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           SizedBox(
//                             width: 5.w,
//                           ),
//                           ReusableText(
//                             textAlign: TextAlign.center,
//                             text: time.padLeft(2, '0'),
//                             fontSize: 36.sp,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: AppFont.poppins,
//                             color: Color(0xff252836),
//                           ),
//                           SizedBox(
//                             width: 5.w,
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 ReusableText(text: 'Upload Work Proof', fontSize: 18.sp, fontWeight: FontWeight.w500, fontFamily: AppFont.poppins, color: AppColor.pinkText),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     ReusableVideoPicker(
//                       width: 117.w,
//                       height: 127.h,
//                       onPick: (path) {
//                         _videoStartWork1.value = path;
//                         _videoStartWork1.notifyListeners();
//                       },
//                     ),
//                     Container(
//                       width: 117.w,
//                       child: _imageView.value.isEmpty
//                           ? Center(
//                               child: GestureDetector(
//                                 onTap: () {
//                                   ReusableImagePicker().imagePicker(context: context)?.then((file) {
//                                     if (file != null) {
//                                       _imageView.value = file;
//                                     }
//                                   });
//                                 },
//                                 child: Container(
//                                   width: 117.w,
//                                   height: 127.h,
//                                   padding: EdgeInsets.symmetric(horizontal: 10.w),
//                                   decoration: BoxDecoration(
//                                     color: Color(0xffEDEDED),
//                                     borderRadius: BorderRadius.circular(10.w),
//                                   ),
//                                   child: Padding(
//                                     padding: EdgeInsets.all(10.w),
//                                     child: ReusableImage(
//                                       assetsImageName: PngImages.cameraIcon,
//                                       reusableImageType: ReusableImageType.Assets,
//                                       width: 24.w,
//                                       height: 24.w,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             )
//                           : Stack(
//                               children: [
//                                 ClipRRect(
//                                   borderRadius: BorderRadius.circular(10.w),
//                                   child: ReusableImage(
//                                     imagePath: _imageView.value,
//                                     reusableImageType: ReusableImageType.File,
//                                     boxFit: BoxFit.cover,
//                                     width: double.maxFinite,
//                                     height: 127.h,
//                                   ),
//                                 ),
//                                 Positioned(
//                                   top: 0,
//                                   right: 0,
//                                   child: ReusableCloseIcon(
//                                     onTap: () {
//                                       _imageView.value = '';
//                                       _imageView.notifyListeners();
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 10.w,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Container(
//                       width: 86.w,
//                       child: ReusableText(
//                         text: 'Work Video',
//                         maxLines: 1,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w500,
//                         fontFamily: AppFont.poppins,
//                         color: AppColor.black,
//                       ),
//                     ),
//                     Container(
//                       width: 86.w,
//                       child: ReusableText(
//                         text: 'Work Photo',
//                         maxLines: 1,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w500,
//                         fontFamily: AppFont.poppins,
//                         color: AppColor.black,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 15.h,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       flex: 5,
//                       child: ReusableButton(
//                         isBoxDecoration: false,
//                         hight: 52.h,
//                         onPressed: () {
//                           _isFinish.value = true;
//                           _pauseTimer();
//                         },
//                         text: 'Finish',
//                         fontSize: 20.sp,
//                         fontWeight: FontWeight.w600,
//                         textColor: AppColor.whiteText,
//                         borderSideColor: AppColor.pinkButtonShadowColor,
//                         fontFamily: AppFont.poppins,
//                       ),
//                     ),
//                     SizedBox(
//                       width: 10.w,
//                     ),
//                     Expanded(
//                       flex: 5,
//                       child: ReusableButton(
//                         isBoxDecoration: false,
//                         hight: 52.h,
//                         onPressed: () {
//                           ProblemDialog();
//                         },
//                         prefixIcon: Icon(
//                           Entypo.cross,
//                           color: AppColor.pinkButton,
//                           size: 24.sp,
//                         ),
//                         text: 'Problem',
//                         fontSize: 20.sp,
//                         fontWeight: FontWeight.w600,
//                         textColor: AppColor.pinkText,
//                         borderSideColor: AppColor.pinkButtonShadowColor,
//                         buttonBackgroundColor: AppColor.white,
//                         fontFamily: AppFont.poppins,
//                       ),
//                     ),
//                   ],
//                 ),
//                 ListView.separated(
//                   physics: NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   separatorBuilder: (context, index) => SizedBox(
//                     height: 0.h,
//                   ),
//                   itemCount: masterTailorExpandedList.length,
//                   itemBuilder: (context, index) {
//                     return HookBuilder(
//                       builder: (context) {
//                         final _animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
//                         var _isStyleCustomerDetails = useState<bool>(false);

//                         return Theme(
//                             data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
//                             child: ExpansionTile(
//                               childrenPadding: EdgeInsets.zero,
//                               onExpansionChanged: (value) {
//                                 _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
//                                 if (_isStyleCustomerDetails.value) {
//                                   _animationController.forward();
//                                 } else {
//                                   _animationController.reverse();
//                                 }
//                               },
//                               title: ReusableText(
//                                 text: masterTailorExpandedList[index].title,
//                                 fontSize: 20.sp,
//                                 fontWeight: FontWeight.w500,
//                                 color: Color(0xff0E0E0E),
//                                 fontFamily: AppFont.poppins,
//                               ),
//                               trailing: AnimatedBuilder(
//                                 animation: _animationController,
//                                 builder: (context, child) => Transform.rotate(
//                                   angle: _animationController.value * 1.6,
//                                   child: Icon(
//                                     Icons.keyboard_arrow_right_outlined,
//                                     color: AppColor.pinkText,
//                                   ),
//                                 ),
//                               ),
//                               expandedCrossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // _childrens[index]
//                                 masterTailorExpandedList[index].child
//                               ],
//                             ));
//                       },
//                     );
//                   },
//                 ),
//               ],
//             );
//     }

//     Widget buildButtonRow() {
//       return Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           ReusableButton(
//             isBoxDecoration: false,
//             hight: 52.h,
//             onPressed: () {
//               _isTimerActive.value = true;
//               _isTimerActive.notifyListeners();
//             },
//             text: 'Accept',
//             fontSize: 20.sp,
//             fontWeight: FontWeight.w600,
//             textColor: AppColor.pinkText,
//             fontFamily: AppFont.poppins,
//             borderSideColor: AppColor.pinkButtonShadowColor,
//             buttonBackgroundColor: AppColor.whiteText,
//           ),
//         ],
//       );
//     }

//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 15.h, vertical: 10.h),
//       margin: EdgeInsets.symmetric(horizontal: 24.w),
//       decoration: BoxDecoration(
//         color: AppColor.white,
//         border: Border.all(
//           color: item.status == 'Not Deliver' ? Color(0xffE93232) : Color(0xff000000).withValues(alpha: 0.20),
//           width: item.status == 'Not Deliver' ? 3.w : 1.w,
//         ),
//         borderRadius: BorderRadius.circular(15.w),
//         boxShadow: [
//           BoxShadow(
//             offset: Offset(0, 4),
//             blurRadius: 20,
//             spreadRadius: 0,
//             color: item.status == 'Not Deliver' ? Color.fromARGB(70, 233, 50, 0) : Color(0xffFFFFFF),
//           ),
//         ],
//       ),
//       width: double.maxFinite,
//       child: Column(
//         children: [
//           Container(
//             width: double.maxFinite,
//             child: Stack(
//               alignment: AlignmentDirectional.topEnd,
//               children: [
//                 Center(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       if (index == 0)
//                         ReusableTimerWidget(
//                           timeHeight: 18.h,
//                           startTime: DateTime(2024, 01, 14, 5, 30),
//                           showSeonds: false,
//                           seperator: ReusableText(
//                             text: ":",
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: AppFont.poppins,
//                             color: Color(0xff252836),
//                           ),
//                           child: (context, time, title) {
//                             return Row(
//                               children: [
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                                 ReusableText(
//                                   text: time,
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w600,
//                                   fontFamily: AppFont.poppins,
//                                   color: Color(0xff252836),
//                                 ),
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                                 ReusableText(
//                                   text: title.toUpperCase(),
//                                   fontWeight: FontWeight.w600,
//                                   fontFamily: AppFont.poppins,
//                                   color: Color(0xff252836),
//                                 ),
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                               ],
//                             );
//                           },
//                         )
//                       else if (index == 1)
//                         ReusableTimerWidget(
//                           timeHeight: 18.h,
//                           startTime: DateTime(2024, 01, 13, 8, 15),
//                           showSeonds: false,
//                           seperator: ReusableText(
//                             text: ":",
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             fontFamily: AppFont.poppins,
//                             color: Color(0xff252836),
//                           ),
//                           child: (context, time, title) {
//                             return Row(
//                               children: [
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                                 ReusableText(
//                                   text: time,
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w600,
//                                   fontFamily: AppFont.poppins,
//                                   color: Color(0xff252836),
//                                 ),
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                                 ReusableText(
//                                   text: title.toUpperCase(),
//                                   fontWeight: FontWeight.w600,
//                                   fontFamily: AppFont.poppins,
//                                   color: Color(0xff252836),
//                                 ),
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                               ],
//                             );
//                           },
//                         )
//                     ],
//                   ),
//                 ),
//                 item.status == 'Not Deliver'
//                     ? Positioned(
//                         right: 0,
//                         top: 0,
//                         child: SvgPicture.asset(
//                           SvgImages.deliverycar,
//                           fit: BoxFit.none,
//                         ),
//                       )
//                     : SizedBox.shrink(),
//               ],
//             ),
//           ),
//           SizedBox(
//             height: 13.h,
//           ),
//           Column(
//             children: [
//               SizedBox(
//                 height: 10.h,
//               ),
//               Container(
//                 width: double.maxFinite,
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Expanded(
//                         flex: 2,
//                         child: Container(
//                           height: 109.h,
//                           width: 109.w,
//                           alignment: Alignment.topRight,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(16.w),
//                             image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(masterTailorProductList[index].imageUrl)),
//                           ),
//                         )),
//                     SizedBox(
//                       width: 14.w,
//                     ),
//                     Expanded(
//                       flex: 3,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             width: 92.w,
//                             decoration: BoxDecoration(color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
//                             padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//                             child: ReusableText(
//                               textAlign: TextAlign.center,
//                               text: masterTailorProductList[index].productName,
//                               fontSize: 16.sp,
//                               color: Colors.white,
//                               fontFamily: AppFont.poppins,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           SizedBox(
//                             height: 10.h,
//                           ),
//                           ReusableRichText(
//                             richData: [
//                               RichTextModel(text: 'P ID: ', textColor: AppColor.black, fontSize: 16.sp, fontWeight: FontWeight.w600, letterSpacing: 1),
//                               RichTextModel(
//                                 text: '${masterTailorProductList[index].pId ?? 'NA'}',
//                                 textColor: AppColor.black,
//                                 fontSize: 16.sp,
//                                 fontWeight: FontWeight.w500,
//                                 letterSpacing: 1,
//                               ),
//                             ],
//                           ),
//                           SizedBox(
//                             height: 8.h,
//                           ),
//                           ReusableText(
//                             text: 'Fabric Name',
//                             // ${masterTailorProductList[index].fabricName ?? 'NA'}
//                             fontSize: 14.sp,
//                             maxLines: 2,
//                             fontFamily: AppFont.poppins,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                           SizedBox(
//                             height: 3.h,
//                           ),
//                           ReusableText(
//                             text: 'Fabric Material',
//                             fontSize: 14.sp,
//                             maxLines: 2,
//                             fontFamily: AppFont.poppins,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                           SizedBox(
//                             height: 3.h,
//                           ),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               ReusableText(
//                                 text: "Fabric Quantity:",
//                                 maxLines: 1,
//                                 fontSize: 14.sp,
//                                 fontFamily: AppFont.poppins,
//                                 fontWeight: FontWeight.w500,
//                                 color: Colors.black,
//                               ),
//                               SizedBox(
//                                 width: 5.w,
//                               ),
//                               ReusableText(
//                                 text: " ${masterTailorProductList[index].fabricQuantity}/Mtr",
//                                 maxLines: 1,
//                                 fontSize: 14.sp,
//                                 fontFamily: AppFont.poppins,
//                                 fontWeight: FontWeight.w500,
//                                 color: AppColor.pinkText,
//                               ),
//                             ],
//                           ),
//                           SizedBox(
//                             height: 3.h,
//                           ),
//                           ReusableText(
//                             text: 'Delivery Date: ${masterTailorProductList[index].deliveryDate ?? 'NA'}',
//                             fontSize: 14.sp,
//                             maxLines: 2,
//                             fontFamily: AppFont.poppins,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                           SizedBox(
//                             height: 3.h,
//                           ),
//                           ReusableText(
//                             text: 'Order Id: ${masterTailorProductList[index].orderId ?? 'NA'}',
//                             fontSize: 14.sp,
//                             maxLines: 2,
//                             fontFamily: AppFont.poppins,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 24.h,
//           ),
//           !_isTimerActive.value
//               ? buildButtonRow()
//               : !_isRunning.value && !_isPaused.value
//                   ? buildTimerUI()
//                   : !_isFinish.value
//                       ? buildTimerUI()
//                       : buildFinishUI(),

//           // !_isTimerActive.value
//           //     ? buildButtonRow()
//           //     : !_isRunning.value && !_isPaused.value
//           //         ? buildScannerUi()
//           //         : !_isFinish.value
//           //             ? buildTimerUI()
//           //             : buildFinishUI(),
//           SizedBox(
//             height: 19.h,
//           ),
//         ],
//       ),
//     );
//   }
// }
