import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:lovoj/app/app_confirmation_pop/worker_confirmation_pop.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_rich_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_camera/reusable_video_picker.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_event.dart';
import 'package:lovoj/stitiching/bloc/stitching_state.dart';
import 'package:lovoj/stitiching/mock_data/stitching_mock_data.dart';
import 'package:lovoj/stitiching/model/stitching_available_model.dart';
import 'package:lovoj/stitiching/model/stitiching_toggle_model.dart';

class StitchingItemWidget extends HookWidget {
  const StitchingItemWidget({
    required this.index,
    required this.obj,
    required this.item,
    required this.productId,
    required this.contrastData,
    required this.bloc,
    required this.measurement,
    required this.speacialInstruction,
    required this.billingData,
    required this.orderInfo,
    this.onAccept,
    this.onFinish,
    this.onProblem,
    required this.isAvailable,
    required this.isOnProgress,
    this.customerData,
  });
  final int index;
  final List<IneNotAssignedProductDatum> obj;
  final ProductData item;
  final String productId;
  final ContrastsData contrastData;
  final StitchingBloc bloc;
  final Data measurement;
  final Data speacialInstruction;
  final SBillingData billingData;
  final SOrderInfo orderInfo;
  final VoidCallback? onAccept;
  final VoidCallback? onFinish;
  final VoidCallback? onProblem;
  final bool isAvailable;
  final bool isOnProgress;
  final CustomerDatumT? customerData;

  @override
  Widget build(BuildContext context) {
    var _audio = useAudio();
    final _timeSave = useState<String>('');
    final _reasonController = useTextEditingController();
    var _isFinish = useState(false);
    var _isAccept = useState<bool>(false);
    var _isButtons = useState(false);
    var _videoStartWork1 = useState<List<String>>([]);
    var _imageView = useState<List<String>>([]);
    var _isProblem = useState<bool>(false);
    var _isUrgent = useState<bool>(false);
    var _timer = useState<DateTime>(DateTime.now());
    final tablet = useListenable(isTablet);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if ((billingData.customersSection != null &&
            billingData.customersSection!.isNotEmpty &&
            (billingData.customersSection![0].urgentOrder ?? false))) {
          _isUrgent.value = true;
          _isUrgent.notifyListeners();
        }
        if (isAvailable && !isOnProgress) {
          print("Available Task");
        } else if (!isAvailable && isOnProgress) {
          print("InProgress Task");
          _isAccept.value = true;
          _isAccept.notifyListeners();
          var _i = orderInfo.stitchingStatus!.indexWhere(
            (element) =>
                element.status == "InProgress" &&
                element.workerId == context.read<GlobalDataCubit>().userId &&
                element.productId == productId,
          );
          _timer.value = _i != -1 ? orderInfo.stitchingStatus![_i].timmer ?? DateTime.now() : DateTime.now();
          _timer.notifyListeners();
        } else {
          print("Completed Task");
          _isAccept.value = true;
          _isAccept.notifyListeners();
          _isFinish.value = true;
          _isFinish.notifyListeners();
          var _i = orderInfo.stitchingStatus!.indexWhere(
            (element) =>
                element.status == "Completed" &&
                element.workerId == context.read<GlobalDataCubit>().userId &&
                element.productId == item.id &&
                element.timmer != null &&
                element.timmer1 != null,
          );

          _timeSave.value = _i != -1
              ? DateFormat('mm:ss').format(DateTime(0001, 1, 1)
                  .add(orderInfo.stitchingStatus![_i].timmer1!.difference(orderInfo.stitchingStatus![_i].timmer!)))
              : DateFormat('mm:ss').format(DateTime.now());
          if (_i != -1) {
            debugPrint(
                "time: ${_i} ${orderInfo.stitchingStatus![_i].timmer1!.difference(orderInfo.stitchingStatus![_i].timmer!)}");
          }

          _timeSave.notifyListeners();
        }
      });

      return () {};
    }, [item, orderInfo.status]);

    void ProblemDialog() {
      ReusableDailog(
          borderRadius: 32.w,
          barrierDismiss: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 32.w,
          ),
          context: context,
          child: HookBuilder(builder: (context) {
            var _isVoiceTime = useState<String>('');
            var _isVoicePath = useState<String>('');
            var isPlaying = useState<bool>(false);
            var _isRecording = useState<bool>(false);
            var _duration = useState<Duration>(Duration.zero);
            var _current = useState<Duration>(Duration.zero);

            Future<void> _playAudio() async {
              if (isPlaying.value) {
                await _audio.pause();
                isPlaying.value = false;
                isPlaying.notifyListeners();
              } else {
                if (_isVoicePath.value.isNotEmpty) {
                  _audio.setFilePath(_isVoicePath.value);
                  await _audio.play();
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    isPlaying.value = true;
                    isPlaying.notifyListeners();
                  });
                }
                Duration? audioDuration = await _audio.duration;

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _duration.value = audioDuration ?? Duration.zero;
                  _duration.notifyListeners();
                });
                await _audio.positionStream.listen((event) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _current.value = event;
                    _current.notifyListeners();
                  });
                });
                await _audio.playerStateStream.listen((event) {
                  if (!event.playing) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      isPlaying.value = false;
                      isPlaying.notifyListeners();
                    });
                  }
                });
              }
            }

            return Container(
              margin: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
              height: _isVoicePath.value.isEmpty && !_isRecording.value
                  ? 150.h
                  : _isRecording.value
                      ? 190.h
                      : 420.h,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(),
                        ReusableText(
                          textAlign: TextAlign.center,
                          text: "Problem",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textStyle: TextStyle(
                            fontSize: 20.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                        ReusableCloseIcon(
                          size: 18.h,
                          iconColor: AppColor.pinkButton,
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ModernAudioRecorder(
                        height: 24.h,
                        width: 24.w,
                        startOnTap: true,
                        showTimer: true,
                        onStart: () {
                          _isRecording.value = true;
                          _isRecording.notifyListeners();
                          _isVoiceTime.value = '';
                          _isVoicePath.value = '';
                          _isVoiceTime.notifyListeners();
                          _isVoicePath.notifyListeners();
                        },
                        onTapStopRecord: (path, time) {
                          _isRecording.value = false;
                          _isRecording.notifyListeners();
                          _isVoiceTime.value = time;
                          _isVoicePath.value = path;
                          _isVoiceTime.notifyListeners();
                          _isVoicePath.notifyListeners();
                        },
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      ReusableText(
                        textAlign: TextAlign.center,
                        text: !_isRecording.value ? "Tap to Record" : "Tap to Stop Recording",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 22.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                      _isVoicePath.value.isEmpty
                          ? SizedBox.shrink()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  width: MediaQuery.sizeOf(context).width * 0.68,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      ReusableText(
                                        text: "Audio",
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12.sp,
                                        color: Colors.black,
                                      ),
                                      ReusableText(
                                        text: _isVoiceTime.value,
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
                                  ],
                                ),
                                Center(
                                  child: GestureDetector(
                                    onTap: () {
                                      _playAudio();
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
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                ReusableText(
                                  textAlign: TextAlign.center,
                                  text: "Reason",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textStyle: TextStyle(
                                    fontSize: 18.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppFont.poppins,
                                  ),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Container(
                                  width: 243.w,
                                  child: ReusableTextField(
                                    maxLine: 3,
                                    controller: _reasonController,
                                    boderRadius: 4.w,
                                    hintText: '',
                                    onChanged: (value) {},
                                    onFieldSubmitted: (value) {},
                                    focusedBorderColor: AppColor.pinkButton,
                                    color: Color(0xffe8e6ea),
                                    enableBorderColor: Color(0xffe8e6ea),
                                    hintColor: Color(0xff8C8C8C),
                                    borderWidth: 1.w,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4.w),
                                      borderSide: BorderSide(
                                        width: 1.w,
                                        color: Color(0xffe8e6ea),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Center(
                                  child: ReusableButton(
                                    isBoxDecoration: true,
                                    width: 135.w,
                                    hight: 52.h,
                                    onPressed: () {
                                      bloc.add(
                                        StitchingToggleEvent(
                                          id: orderInfo.id ?? '',
                                          productId: productId,
                                          toggle: StitchingToggleModel(
                                            status: 'InProgress',
                                            problem: true,
                                            workerPhoto: _imageView.value,
                                            workerVideo: _videoStartWork1.value,
                                          ),
                                        ),
                                      );
                                      _isProblem.value = true;
                                      Navigator.pop(context);
                                    },
                                    text: 'Save',
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    textColor: AppColor.whiteText,
                                    borderSideColor: AppColor.pinkButtonShadowColor,
                                    fontFamily: AppFont.poppins,
                                    borderRadius: 15.w,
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
          })).simple();
    }

    Widget buildFinishUI() {
      return Visibility(
        visible: _isFinish.value,
        child: Center(
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 60.w),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.center,
              direction: Axis.horizontal,
              children: [
                ReusableText(
                  text: 'The task completed in',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                ReusableText(
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  text: "${_timeSave.value}",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.pinkText,
                ),
              ],
            ),
          ),
        ),
      );
    }

    Widget buildWorkProofSection() {
      // For tablet view - use Grid layout
      if (tablet.value) {
        return GridView.count(
          crossAxisCount: 2, // Two columns side by side
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          childAspectRatio: 1.9, // Adjust aspect ratio as needed
          children: [
            // Work Video Column
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 86.w,
                  child: ReusableText(
                    text: 'Work Video',
                    maxLines: 1,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                    color: AppColor.black,
                  ),
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _videoStartWork1.value.length + 1,
                    separatorBuilder: (context, index) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      if (index < _videoStartWork1.value.length) {
                        return ReusableVideoPicker(
                          onRemove: () {
                            _videoStartWork1.value.removeAt(index);
                            _videoStartWork1.notifyListeners();
                          },
                          enablePreview: true,
                          width: 117.w,
                          height: 127.h,
                          onPick: (path) {},
                        );
                      } else {
                        return ReusableVideoPicker(
                          width: 117.w,
                          height: 127.h,
                          onPick: (path) async {
                            if (path.isEmpty) {
                              return;
                            }
                            try {
                              DioClient dio = sl<DioClient>();
                              final videoBody = FormData.fromMap({
                                "adminFabricsImage": await MultipartFile.fromFile(
                                  path,
                                  contentType: MediaType('video', path.split('.').last),
                                ),
                              });

                              final videores = await dio.post(
                                ApiUrls.universalImageUpload,
                                bodyData: videoBody,
                              );
                              final videoUrl = videores.data['Images'][0]['adminFabricsImage'][0][0];
                              _videoStartWork1.value.add(videoUrl);
                              _videoStartWork1.notifyListeners();
                            } catch (e) {
                              debugPrint('Video upload failed: $e');
                            }
                          },
                        );
                      }
                    },
                  ),
                ),
              ],
            ),

            // Work Photo Column
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 86.w,
                  child: ReusableText(
                    text: 'Work Photo',
                    maxLines: 1,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                    color: AppColor.black,
                  ),
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _imageView.value.length + 1,
                    separatorBuilder: (context, index) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      if (index < _imageView.value.length) {
                        return Stack(
                          children: [
                            Container(
                              width: 117.w,
                              height: 127.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.w),
                                color: Colors.grey[200],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.w),
                                child: ReusableImage(
                                  imageUrl: _imageView.value[index],
                                  reusableImageType: ReusableImageType.Network,
                                  boxFit: BoxFit.cover,
                                  width: double.maxFinite,
                                  height: 127.h,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 5.w,
                              right: 5.w,
                              child: GestureDetector(
                                onTap: () {
                                  _imageView.value.removeAt(index);
                                  _imageView.notifyListeners();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(4.w),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    size: 16.w,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return GestureDetector(
                          onTap: () {
                            ReusableImagePicker().imagePicker(context: context).then((path) async {
                              if (path?.isEmpty ?? false) {
                                return;
                              }
                              try {
                                DioClient dio = sl<DioClient>();
                                final imageBody = FormData.fromMap({
                                  "adminFabricsImage": await MultipartFile.fromFile(
                                    path!,
                                    contentType: MediaType('image', path.split('.').last),
                                  ),
                                });

                                final imageres = await dio.post(
                                  ApiUrls.universalImageUpload,
                                  bodyData: imageBody,
                                );
                                final imageUrl = imageres.data['Images'][0]['adminFabricsImage'][0][0];
                                _imageView.value.add(imageUrl);
                                _imageView.notifyListeners();
                              } catch (e) {
                                debugPrint('Image upload failed: $e');
                              }
                            });
                          },
                          child: Container(
                            width: 117.w,
                            height: 127.h,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            decoration: BoxDecoration(
                              color: Color(0xffEDEDED),
                              borderRadius: BorderRadius.circular(10.w),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(10.w),
                              child: ReusableImage(
                                assetsImageName: PngImages.cameraIcon,
                                reusableImageType: ReusableImageType.Assets,
                                width: 24.w,
                                height: 24.w,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      } else {
        // For mobile view - use Row layout
        return Column(
          children: [
            // Work Video Row
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 86.w,
                  child: ReusableText(
                    text: 'Work Video',
                    maxLines: 1,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                    color: AppColor.black,
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 127.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _videoStartWork1.value.length + 1,
                    separatorBuilder: (context, index) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      if (index < _videoStartWork1.value.length) {
                        return ReusableVideoPicker(
                          onRemove: () {
                            _videoStartWork1.value.removeAt(index);
                            _videoStartWork1.notifyListeners();
                          },
                          enablePreview: true,
                          width: 117.w,
                          height: 127.h,
                          onPick: (path) {},
                        );
                      } else {
                        return ReusableVideoPicker(
                          width: 117.w,
                          height: 127.h,
                          onPick: (path) async {
                            if (path.isEmpty) {
                              return;
                            }
                            try {
                              DioClient dio = sl<DioClient>();
                              final videoBody = FormData.fromMap({
                                "adminFabricsImage": await MultipartFile.fromFile(
                                  path,
                                  contentType: MediaType('video', path.split('.').last),
                                ),
                              });

                              final videores = await dio.post(
                                ApiUrls.universalImageUpload,
                                bodyData: videoBody,
                              );
                              final videoUrl = videores.data['Images'][0]['adminFabricsImage'][0][0];
                              _videoStartWork1.value.add(videoUrl);
                              _videoStartWork1.notifyListeners();
                            } catch (e) {
                              debugPrint('Video upload failed: $e');
                            }
                          },
                        );
                      }
                    },
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            // Work Photo Row
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 86.w,
                  child: ReusableText(
                    text: 'Work Photo',
                    maxLines: 1,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                    color: AppColor.black,
                  ),
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 127.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _imageView.value.length + 1,
                    separatorBuilder: (context, index) => SizedBox(width: 12.w),
                    itemBuilder: (context, index) {
                      if (index < _imageView.value.length) {
                        return Stack(
                          children: [
                            Container(
                              width: 117.w,
                              height: 127.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.w),
                                color: Colors.grey[200],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.w),
                                child: ReusableImage(
                                  imageUrl: _imageView.value[index],
                                  reusableImageType: ReusableImageType.Network,
                                  boxFit: BoxFit.cover,
                                  width: double.maxFinite,
                                  height: 127.h,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 5.w,
                              right: 5.w,
                              child: GestureDetector(
                                onTap: () {
                                  _imageView.value.removeAt(index);
                                  _imageView.notifyListeners();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(4.w),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.close,
                                    size: 16.w,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return GestureDetector(
                          onTap: () {
                            ReusableImagePicker().imagePicker(context: context).then((path) async {
                              if (path?.isEmpty ?? false) {
                                return;
                              }
                              try {
                                DioClient dio = sl<DioClient>();
                                final imageBody = FormData.fromMap({
                                  "adminFabricsImage": await MultipartFile.fromFile(
                                    path!,
                                    contentType: MediaType('image', path.split('.').last),
                                  ),
                                });

                                final imageres = await dio.post(
                                  ApiUrls.universalImageUpload,
                                  bodyData: imageBody,
                                );
                                final imageUrl = imageres.data['Images'][0]['adminFabricsImage'][0][0];
                                _imageView.value.add(imageUrl);
                                _imageView.notifyListeners();
                              } catch (e) {
                                debugPrint('Image upload failed: $e');
                              }
                            });
                          },
                          child: Container(
                            width: 117.w,
                            height: 127.h,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            decoration: BoxDecoration(
                              color: Color(0xffEDEDED),
                              borderRadius: BorderRadius.circular(10.w),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(10.w),
                              child: ReusableImage(
                                assetsImageName: PngImages.cameraIcon,
                                reusableImageType: ReusableImageType.Assets,
                                width: 24.w,
                                height: 24.w,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      }
    }

    Widget buildTimerUI(bool isLoading) {
      return _isProblem.value
          ? ReusableText(
              textAlign: TextAlign.center,
              maxLines: 2,
              text: 'There is some problem',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: AppFont.poppins,
              color: AppColor.pinkText,
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    ReusableText(
                      text: 'Timer',
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFont.poppins,
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        print("Tapped on the icon");
                        // _isRunning.value ? _pauseTimer() : _startTimer();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadiusDirectional.circular(100.w),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 4,
                              spreadRadius: 0,
                              offset: Offset(0, 1),
                              color: Color.fromARGB(0, 0, 0, 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: 200.w,
                      child: ReusableTimerWidget(
                        startTime: _timer.value,
                        showDay: false,
                        showSeonds: true,
                        // onChange: (timer) {
                        //   _timeSave.value = "${timer.hours} hours ${timer.minutes} minutes ${timer.seconds} seconds";
                        // },
                        seperator: ReusableText(
                          text: ":",
                          fontSize: 36.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                          color: Color(0xff252836),
                        ),
                        child: (context, time, title) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 5.w,
                              ),
                              ReusableText(
                                textAlign: TextAlign.center,
                                text: time.padLeft(2, '0'),
                                fontSize: 36.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff252836),
                              ),
                              SizedBox(
                                width: 5.w,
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
                ReusableText(
                    text: 'Upload Work Proof',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                    color: AppColor.pinkText),
                SizedBox(
                  height: 10.h,
                ),
                buildWorkProofSection(),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 5,
                      child: ReusableButton(
                        isBoxDecoration: false,
                        hight: 52.h,
                        isLoading: isLoading,
                        onPressed: () {
                          showConfirmationDialog(
                            context: context,
                            title: "Finish Confirmation",
                            description: "Are you sure you want to finish this task?",
                            yesText: "Yes",
                            noText: "No",
                            onYes: () {
                              bloc.add(StitchingToggleEvent(
                                  id: orderInfo.id ?? '',
                                  productId: productId,
                                  toggle: StitchingToggleModel(
                                      status: 'Completed',
                                      workerVideo: _videoStartWork1.value,
                                      workerPhoto: _imageView.value)));
                            },
                            onNo: () {
                              context.pop();
                            },
                          );
                        },
                        text: 'Finish',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        textColor: AppColor.whiteText,
                        borderSideColor: AppColor.pinkButtonShadowColor,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      flex: 5,
                      child: ReusableButton(
                        isBoxDecoration: false,
                        hight: 52.h,
                        onPressed: () {
                          ProblemDialog();
                        },
                        prefixIcon: Icon(
                          Entypo.cross,
                          color: AppColor.pinkButton,
                          size: 24.sp,
                        ),
                        text: 'Problem',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        textColor: AppColor.pinkText,
                        borderSideColor: AppColor.pinkButtonShadowColor,
                        buttonBackgroundColor: AppColor.white,
                        fontFamily: AppFont.poppins,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Column(
                  children: List.generate(
                    stitchingExpandedList.length,
                    (index) {
                      return HookBuilder(
                        builder: (context) {
                          final _animationController =
                              useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
                          var _isStyleCustomerDetails = useState<bool>(false);

                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Theme(
                                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                child: ExpansionTile(
                                  childrenPadding: EdgeInsets.symmetric(
                                    vertical: 10.h,
                                  ),
                                  tilePadding: EdgeInsets.zero,
                                  onExpansionChanged: (value) {
                                    _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
                                    if (_isStyleCustomerDetails.value) {
                                      _animationController.forward();
                                    } else {
                                      _animationController.reverse();
                                    }
                                  },
                                  title: ReusableText(
                                    text: stitchingExpandedList[index].title,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff0E0E0E),
                                    fontFamily: AppFont.poppins,
                                  ),
                                  trailing: AnimatedBuilder(
                                    animation: _animationController,
                                    builder: (context, child) => Transform.rotate(
                                      angle: _animationController.value * 1.6,
                                      child: Icon(
                                        Icons.keyboard_arrow_right_outlined,
                                        color: AppColor.pinkText,
                                      ),
                                    ),
                                  ),
                                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    stitchingExpandedList[index]
                                        .child(customerData, item, measurement, speacialInstruction, contrastData)
                                  ],
                                )),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            );
    }

    Widget buildButtonRow({bool isLoading = false}) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ReusableButton(
            isBoxDecoration: false,
            hight: 52.h,
            onPressed: () {
              bloc.add(StitchingToggleEvent(
                  id: orderInfo.id ?? '',
                  productId: productId,
                  toggle: StitchingToggleModel(
                    status: 'InProgress',
                  )));
            },
            text: 'Accept',
            fontSize: 20.sp,
            isLoading: isLoading,
            fontWeight: FontWeight.w600,
            textColor: AppColor.pinkText,
            fontFamily: AppFont.poppins,
            borderSideColor: AppColor.pinkButtonShadowColor,
            buttonBackgroundColor: AppColor.whiteText,
          ),
        ],
      );
    }

    return BlocConsumer<StitchingBloc, StitchingState>(
      bloc: bloc,
      listener: (context, state) {
        if (state is StitchingToggleState &&
            state.res.updatedOrder != null &&
            state.res.updatedOrder!.stitchingStatus != null &&
            state.res.updatedOrder!.stitchingStatus!.where((e) => e.productId == item.id).firstOrNull?.status ==
                'InProgress') {
          if (onAccept != null) {
            onAccept!();
          }
          _isButtons.value = false;
          _isAccept.value = true;
          _isAccept.notifyListeners();
        }
        if (state is StitchingToggleState &&
            state.res.updatedOrder != null &&
            state.res.updatedOrder!.stitchingStatus != null &&
            state.res.updatedOrder!.stitchingStatus!.where((e) => e.productId == item.id).firstOrNull?.status ==
                'Completed') {
          if (onFinish != null) {
            onFinish!();
          }
          _isFinish.value = true;
          _isFinish.notifyListeners();
        }
      },
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          margin: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
              color: AppColor.white,
              border: Border.all(
                color: _isUrgent.value ? Color(0xffE93232) : Color(0xff000000).withValues(alpha: 0.20),
                width: _isUrgent.value ? 3.w : 1.w,
              ),
              borderRadius: BorderRadius.circular(15.w),
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 4),
                  blurRadius: 20,
                  spreadRadius: 0,
                  color: _isUrgent.value ? Color.fromARGB(70, 233, 50, 0) : Color(0xffFFFFFF),
                ),
              ]),
          width: double.maxFinite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: double.maxFinite,
                child: Stack(
                  alignment: AlignmentDirectional.topEnd,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              ReusableTimerWidget(
                                timeHeight: 17.h,
                                startTime: billingData.createdAt,
                                showSeonds: false,
                                seperator: ReusableText(
                                  text: ":",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: Color(0xff252836),
                                ),
                                child: (context, time, title) {
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(width: 5.w),
                                      ReusableText(
                                        text: time,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                        color: Color(0xff252836),
                                      ),
                                      SizedBox(width: 5.w),
                                      ReusableText(
                                        text: title.toUpperCase(),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                        color: Color(0xff252836),
                                      ),
                                      SizedBox(width: 5.w),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              ReusableText(
                                text: "Master Tailor : ",
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFont.poppins,
                                color: AppColor.black,
                                fontSize: 16.sp,
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: ReusableText(
                                  text: orderInfo.mastertailorStatus?.isNotEmpty == true
                                      ? orderInfo.mastertailorStatus!.first.workerName ?? ""
                                      : "",
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFont.poppins,
                                  color: AppColor.pinkText,
                                  fontSize: 18.sp,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    _isUrgent.value
                        ? Positioned(
                            right: 0,
                            top: 0,
                            child: SvgPicture.asset(
                              SvgImages.deliverycar,
                              fit: BoxFit.none,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
              SizedBox(
                height: 13.h,
              ),
              Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    width: double.maxFinite,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                            flex: 2,
                            child: ReusableImage(
                              imageUrl: item.fabricImage ?? item.customerOwnFabricImage,
                              reusableImageType: ReusableImageType.Network,
                              height: 109.h,
                              width: 109.w,
                              borderRadius: BorderRadius.circular(16.r),
                              boxFit: BoxFit.cover,
                            )),
                        SizedBox(
                          width: 25.w,
                        ),
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: (item.name?.length ?? 0) > 10 ? 160.w : 92.w,
                                decoration:
                                    BoxDecoration(color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                child: ReusableText(
                                  textAlign: TextAlign.center,
                                  text: (item.name ?? 'NA').toTitleCase(),
                                  fontSize: 16.sp,
                                  color: Colors.white,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                              ReusableRichText(
                                richData: [
                                  RichTextModel(
                                      text: 'P ID: ',
                                      textColor: AppColor.black,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1),
                                  RichTextModel(
                                    text: '${orderInfo.orderNumber ?? 0}/${index + 1}',
                                    textColor: AppColor.black,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                              ReusableText(
                                text: 'Name: ${item.fabricName ?? ''}',
                                fontSize: 14.sp,
                                maxLines: 2,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              SizedBox(
                                height: 3.h,
                              ),
                              ReusableText(
                                text: 'Material: ${item.fabricMaterial ?? ''}',
                                fontSize: 14.sp,
                                maxLines: 2,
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
                                    text: "Quantity:",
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
                                    text: " ${item.fabricQuantity ?? ''}/${item.quantityType ?? 'Mtr'}",
                                    maxLines: 1,
                                    fontSize: 14.sp,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.pinkText,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 3.h,
                              ),
                              ReusableText(
                                text:
                                    "Delivery Date: ${billingData.customersSection != null && billingData.customersSection!.isNotEmpty ? DateFormat('dd-MM-yyyy').format(DateTime.parse(billingData.coastSection![0].deliveryDate!)) : 'NA'}",
                                fontSize: 12.sp,
                                maxLines: 2,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              SizedBox(
                                height: 3.h,
                              ),
                              ReusableText(
                                text: 'Order Id: ${orderInfo.orderNumber ?? 'NA'}',
                                fontSize: 12.sp,
                                maxLines: 2,
                                fontFamily: AppFont.poppins,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 24.h,
              ),
              !_isAccept.value
                  ? buildButtonRow(isLoading: state is StitchingToggleLoadingState)
                  : !_isFinish.value
                      ? buildTimerUI(state is StitchingToggleLoadingState)
                      : buildFinishUI(),
              SizedBox(
                height: 19.h,
              ),
            ],
          ),
        );
      },
    );
  }
}
