import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lovoj/my_order_screens/local/stepper_status_cache.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/cutter/bloc/cutter_bloc.dart';
import 'package:lovoj/cutter/bloc/cutter_event.dart';
import 'package:lovoj/cutter/bloc/cutter_state.dart';
import 'package:lovoj/cutter/model/cutter_fabric_Search_model.dart';
import 'package:lovoj/cutter/model/cutter_response_model.dart';
import 'package:lovoj/cutter/model/cutter_toggle_model.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/utils/fixed_qr_code_generator.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/app/events/order_step_bus.dart';

class CutterListCard extends HookWidget {
  const CutterListCard({
    required this.index,
    required this.item,
    required this.productId,
    required this.bloc,
    required this.orderInfo,
    required this.billingData,
    this.onAccept,
    this.onFinish,
    this.onProblem,
    required this.isAvailable,
    required this.isOnProgress,
  });
  final int index;
  final ProductData item;
  final String productId;
  final CutterBloc bloc;
  final OrderInfo orderInfo;
  final BillingData billingData;
  final VoidCallback? onAccept;
  final VoidCallback? onFinish;
  final VoidCallback? onProblem;
  final bool isAvailable;
  final bool isOnProgress;

  @override
  Widget build(BuildContext context) {
    final _timeSave = useState<String>('');
    final _fabricController = useTextEditingController();
    final _availableFab = useTextEditingController();
    var _isAccept = useState<bool>(false);
    var _isFinish = useState<bool>(false);
    var _isButtons = useState<bool>(false);
    var _isProblem = useState<bool>(false);
    var _isProblemString = useState<String>('');
    var _isUrgent = useState<bool>(false);
    var _timer = useState<DateTime>(DateTime.now());
    var _rollInfo = useState<List<RollInfo>>([]);
    var _isScanned = useState<bool>(false);
    var _wareHouse = useState<String?>(null);
    var _rackNumber = useState<String?>(null);
    var _rollNumber = useState<String?>(null);
    var _avalableFabric = useState<double>(0);
    var _qrFired = useState<bool>(false);
    final _login = context.read<GlobalDataCubit>().loginModel;
    final _role = (_login?.worker?.role ?? _login?.user?.role ?? '').toLowerCase();
    final bool _isSimpleRole = _role == 'helper' || _role == 'embroidery' || _role == 'trims' || _role.contains('dye');
    final bool _isSimpleAccept = _isSimpleRole && isAvailable && !isOnProgress;

    List<dynamic>? _statusListFromOrderInfo() {
      if (_role == 'cutter') return orderInfo.cutterStatus;
      if (_role == 'mastertailor') return orderInfo.mastertailorStatus;
      return orderInfo.stitchingStatus; // embroidery/helper/trims fall here
    }

    // removed unused helper _statusListFromUpdated; using role-agnostic check below

    bool _updatedHasStatus(dynamic updatedOrder, String productId, String status) {
      if (updatedOrder == null) return false;
      final Iterable<dynamic>? cutter = updatedOrder.cutterStatus as Iterable<dynamic>?;
      final Iterable<dynamic>? master = updatedOrder.mastertailorStatus as Iterable<dynamic>?;
      final Iterable<dynamic>? stitch = updatedOrder.stitchingStatus as Iterable<dynamic>?;
      final lists = [cutter, master, stitch];
      for (final list in lists) {
        if (list == null) continue;
        final bool matched = list.any((e) => e.productId == productId && e.status == status);
        if (matched) return true;
      }
      return false;
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        bloc.add(
          FabricDashNumberEvent(
            dashNumber: item.fabDashNumber ?? '',
          ),
        );
        if ((billingData.customersSection != null &&
            billingData.customersSection!.isNotEmpty &&
            (billingData.customersSection![0].urgentOrder ?? false))) {
          _isUrgent.value = true;
          _isUrgent.notifyListeners();
        }
        final _list = _statusListFromOrderInfo();
        if (_list != null &&
            (_list
                    .where((element) =>
                        element.status == "InProgress" &&
                        element.workerId == context.read<GlobalDataCubit>().userId &&
                        element.productId == item.id)
                    .firstOrNull
                    ?.problem ??
                false)) {
          _isProblem.value = true;
          _isProblem.notifyListeners();
          _isProblemString.value = "There is Some Problem with Fabric";
          _isProblemString.notifyListeners();
        }
        if (isAvailable && !isOnProgress) {
        } else if (!isAvailable && isOnProgress) {
          _isAccept.value = true;
          _isAccept.notifyListeners();
          // Emit local step update bus for details screen (Cutter -> step 1)
          try {
            final ordNum = orderInfo.orderNumber ?? '';
            final pid = (item.id ?? productId) ?? '';
            if (ordNum.isNotEmpty && pid.isNotEmpty) {
              OrderStepBus.instance.emit(OrderStepUpdate(orderNumber: ordNum, productId: pid, step: 1));
            }
          } catch (_) {}
          final _list2 = _statusListFromOrderInfo() ?? [];
          var _i = _list2.indexWhere((element) =>
              element.status == "InProgress" &&
              element.workerId == context.read<GlobalDataCubit>().userId &&
              element.productId == item.id);
          _timer.value = _i != -1 ? (_list2[_i].timmer ?? DateTime.now()) : DateTime.now();
          _timer.notifyListeners();
        } else {
          bloc.add(FabricDashNumberEvent(
            dashNumber: item.fabDashNumber ?? '',
          ));
          _isAccept.value = true;
          _isAccept.notifyListeners();
          _isFinish.value = true;
          _isFinish.notifyListeners();
          // Emit local completion for Cutter step as well
          try {
            final ordNum = orderInfo.orderNumber ?? '';
            final pid = (item.id ?? productId) ?? '';
            if (ordNum.isNotEmpty && pid.isNotEmpty) {
              OrderStepBus.instance.emit(OrderStepUpdate(orderNumber: ordNum, productId: pid, step: 1));
            }
          } catch (_) {}
          final _list3 = _statusListFromOrderInfo() ?? [];
          var _i = _list3.indexWhere((element) =>
              element.status == "Completed" &&
              element.workerId == context.read<GlobalDataCubit>().userId &&
              element.productId == item.id &&
              element.timmer != null);
          // timmer1 may not exist for some roles; fallback to now if missing
          if (_i != -1 && _list3[_i].timmer != null && (_list3[_i].timmer1 != null)) {
            _timeSave.value = DateFormat('mm:ss').format(DateTime(0001, 1, 1)
                .add(_list3[_i].timmer1!.difference(_list3[_i].timmer!)));
          } else {
            _timeSave.value = DateFormat('mm:ss').format(DateTime.now());
          }
        }
      });

      return () {};
    }, [item, orderInfo]);

    void _fireQrIfNeeded() {
      if (_qrFired.value) return;
      try {
        context.read<QuickOrderBloc>().add(QuickOrderProductQrEvent(
              orderNumber: orderInfo.orderNumber ?? '',
              orderId: orderInfo.id ?? '',
              productId: productId,
              fromCutter: true,
              productName: item.name,
              quantity: item.fabricQuantity?.toString(),
              fabricImage: item.fabricImage ?? item.customerOwnFabricImage,
              qrflag: 'admin',
              createdTime: DateTime.now(),
              fabricName: item.fabricName,
              fabricMaterial: item.fabricMaterial,
              unit: item.quantityType,
              pId: '${orderInfo.orderNumber}/${index + 1}',
              deliveryDate: DateTime.tryParse(billingData.coastSection?.firstOrNull?.deliveryDate ?? ''),
            ));
        _qrFired.value = true;
        _qrFired.notifyListeners();
      } catch (_) {}
    }

    void _otherPop(Function(String value) callback) {
      ReusableDailog(
          borderRadius: 32.w,
          barrierDismiss: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 32.w,
          ),
          context: context,
          child: HookBuilder(builder: (context) {
            var _audio = useAudio();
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
                      : 280.h,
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
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            child: Icon(
                              MaterialIcons.cancel,
                              color: AppColor.pinkButton,
                              size: 24.w,
                            ),
                          ),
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
                                Center(
                                  child: ReusableButton(
                                    isBoxDecoration: true,
                                    width: 135.w,
                                    hight: 52.h,
                                    onPressed: () {
                                      callback('There is Some Problem');
                                      bloc.add(CutterGetToggleEvent(
                                          id: orderInfo.id ?? '',
                                          productId: productId,
                                          toggle: CutterToggleModel(
                                              status: 'InProgress',
                                              problem: true,
                                              problemStatements: [
                                                ProblemStatement(
                                                  notEnough: true,
                                                )
                                              ])));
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

    void _enoughFabricPop(Function(String value) callback) {
      ReusableDailog(
          borderRadius: 32.w,
          barrierDismiss: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 32.w,
          ),
          context: context,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
            height: 170.h,
            child: Column(
              children: [
                Row(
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
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        child: ClipRRect(
                          child: Icon(
                            MaterialIcons.cancel,
                            color: AppColor.pinkButton,
                            size: 24.w,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 30.h,
                ),
                ReusableText(
                  textAlign: TextAlign.center,
                  text: "Available Fabric",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textStyle: TextStyle(
                    fontSize: 22.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                  ),
                ),
                SizedBox(
                  height: 22.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 116.w,
                      child: ReusableTextField(
                        controller: _availableFab,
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
                      width: 10.w,
                    ),
                    ReusableButton(
                      isBoxDecoration: true,
                      width: 40.w,
                      hight: 40.h,
                      onPressed: () {
                        if (_fabricController.text.isNotEmpty) {
                          callback('There is not enough fabric. Available fabric ${_fabricController.text}');
                          _isProblem.value = true;
                          bloc.add(CutterGetToggleEvent(
                              id: orderInfo.id ?? '',
                              productId: productId,
                              toggle: CutterToggleModel(status: 'InProgress', problem: true, problemStatements: [
                                ProblemStatement(
                                  notEnough: true,
                                  quantity: _fabricController.text,
                                )
                              ])));
                          Navigator.pop(context);
                        }
                      },
                      text: 'Ok',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColor.whiteText,
                      borderSideColor: AppColor.pinkButtonShadowColor,
                      fontFamily: AppFont.poppins,
                      borderRadius: 4.w,
                    ),
                  ],
                ),
              ],
            ),
          )).simple();
    }

    void ProblemDialog() {
      ReusableDailog(
          borderRadius: 32.w,
          barrierDismiss: true,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 32.w,
          ),
          context: context,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 28.w, vertical: 24.h),
            height: 220.h,
            child: Column(
              children: [
                Row(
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
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        child: ClipRRect(
                          child: Icon(
                            MaterialIcons.cancel,
                            color: AppColor.pinkButton,
                            size: 24.w,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 40.h,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration:
                            BoxDecoration(color: AppColor.pinkButton, border: Border.all(color: Color(0xffADAFBB))),
                        child: Icon(
                          Entypo.cross,
                          color: AppColor.whiteText,
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      GestureDetector(
                        onTap: () {
                          _isProblemString.value = 'Fabric Not Found';
                          _isProblem.value = true;
                          bloc.add(CutterGetToggleEvent(
                              id: orderInfo.id ?? '',
                              productId: productId,
                              toggle: CutterToggleModel(status: 'InProgress', problem: true, problemStatements: [
                                ProblemStatement(
                                  notFound: true,
                                )
                              ])));
                          Navigator.pop(context);
                        },
                        child: ReusableText(
                          textAlign: TextAlign.center,
                          text: "Fabric not found",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textStyle: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontFamily: AppFont.poppins,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 22.h,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    bloc.add(CutterGetToggleEvent(
                        id: orderInfo.id ?? '',
                        productId: productId,
                        toggle: CutterToggleModel(status: 'InProgress', problem: true, problemStatements: [
                          ProblemStatement(
                            notEnough: true,
                          )
                        ])));
                    _enoughFabricPop(
                      (value) {
                        _isProblemString.value = value;
                      },
                    );
                  },
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xffADAFBB)),
                        ),
                        child: ReusableImage(
                          height: 24.h,
                          width: 24.w,
                          assetsImageName: PngImages.enoughFabricIcon,
                          reusableImageType: ReusableImageType.Assets,
                          boxFit: BoxFit.fitHeight,
                        ),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      ReusableText(
                        textAlign: TextAlign.center,
                        text: "Not enough fabric",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 22.h,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    bloc.add(CutterGetToggleEvent(
                        id: orderInfo.id ?? '',
                        productId: productId,
                        toggle: CutterToggleModel(status: 'InProgress', problem: true, problemStatements: [
                          ProblemStatement(
                            notEnough: true,
                          )
                        ])));
                    _otherPop(
                      (value) {
                        _isProblemString.value = value;
                        _isProblem.value = true;
                      },
                    );
                  },
                  child: Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                            border: Border.all(
                          color: Color(0xffADAFBB),
                        )),
                        child: Icon(
                          AntDesign.question,
                          color: AppColor.greyBackground,
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      ReusableText(
                        textAlign: TextAlign.center,
                        text: "Others",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textStyle: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )).simple();
    }

    Widget buildFinishUI() {
      return Visibility(
        visible: _isFinish.value,
        child: Center(
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(horizontal: 50.w),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.center,
              direction: Axis.horizontal,
              children: [
                ReusableText(
                  text: 'The task is completed in',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
                ReusableText(
                  text: _timeSave.value,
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

    Widget buildTimerUI(bool isLoading) {
      return Builder(builder: (context) {
        return _isProblem.value
            ? ReusableText(
                textAlign: TextAlign.center,
                maxLines: 2,
                text: _isProblemString.value,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                fontFamily: AppFont.poppins,
                color: AppColor.pinkText,
              )
            : Column(
                children: [
                  ReusableText(
                    text: 'Timer',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppFont.poppins,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 20.w),
                    width: 150.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ReusableTimerWidget(
                          enableAlert: true,
                          // Resume from server-provided start time when available
                          countDownStartAt: () {
                            const total = Duration(minutes: 30);
                            final list = orderInfo.cutterStatus ?? [];
                            final int idx = list.indexWhere((element) =>
                                element.status == "InProgress" &&
                                element.workerId == context.read<GlobalDataCubit>().userId &&
                                element.productId == item.id);
                            final DateTime? start = idx != -1 ? list[idx].timmer : null;
                            if (start == null) return total;
                            final elapsed = DateTime.now().toUtc().difference(start.toUtc());
                            final remain = total - elapsed;
                            return remain.isNegative ? Duration.zero : remain;
                          }(),
                          onAlert: (time) async {
                            _timeSave.value = "${time.minutes} minutes ${time.seconds} seconds";
                            if (time.minutes == 20 && time.seconds == 0) {
                              AudioPlayer player = AudioPlayer();
                              await player.setAsset('sounds/alert_beep.mp3');
                              player.play();
                            } else if (time.minutes == 10 && time.seconds == 0) {
                              AudioPlayer player = AudioPlayer();
                              await player.setAsset('sounds/alert_beep.mp3');

                              player.play();
                            } else if (time.minutes == 5 && time.seconds == 0) {
                              AudioPlayer player = AudioPlayer();
                              await player.setAsset('sounds/alert_beep.mp3');
                              player.play();
                            }
                          },
                          onChange: (timer) {},
                          countDown: true,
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
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  _isButtons.value
                      ? SizedBox.shrink()
                      : Column(
                          children: [
                            Container(
                              width: 243,
                              child: ReusableTextField(
                                contentPadding: EdgeInsets.only(left: 12.w),
                                controller: _fabricController,
                                boderRadius: 15.w,
                                hintText: 'Fabric Dash Number',
                                onChanged: (value) {},
                                onFieldSubmitted: (value) {
                                  if (item.fabricImage != null && item.customerOwnFabricImage == null) {
                                    if (value.isNotEmpty) {
                                      if (item.fabDashNumber == value) {
                                        _isButtons.value = true;
                                        _isButtons.notifyListeners();
                                      } else {
                                        ReusableSnackbar(
                                                message: "Fabric Doesn't Match with Product Fabric",
                                                isDefault: false,
                                                isError: true)
                                            .showSnackMessage();
                                      }
                                    }
                                  } else if (item.fabricImage == null && item.customerOwnFabricImage != null) {
                                    if (value.isNotEmpty &&
                                        item.fabDashNumber != null &&
                                        item.fabDashNumber!.isNotEmpty) {
                                      if (item.fabDashNumber == value) {
                                        _isButtons.value = true;
                                        _isButtons.notifyListeners();
                                      } else {
                                        ReusableSnackbar(
                                                message: "Fabric Doesn't Match with Product Fabric",
                                                isDefault: false,
                                                isError: true)
                                            .showSnackMessage();
                                      }
                                    } else {
                                      _isButtons.value = true;
                                      _isButtons.notifyListeners();
                                    }
                                  }
                                },
                                focusedBorderColor: AppColor.pinkButton,
                                color: Color(0xffe8e6ea),
                                enableBorderColor: Color(0xffe8e6ea),
                                hintColor: Color(0xff8C8C8C),
                                borderWidth: 1.w,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.w),
                                  borderSide: BorderSide(
                                    width: 1.w,
                                    color: Color(0xffe8e6ea),
                                  ),
                                ),
                                suffixIcon: ReusableButton(
                                  isBoxDecoration: true,
                                  width: 50.w,
                                  hight: 50.h,
                                  onPressed: () {
                                    if (item.fabricImage != null && item.customerOwnFabricImage == null) {
                                      if (_fabricController.text.isNotEmpty) {
                                        if (item.fabDashNumber == _fabricController.text) {
                                          _isButtons.value = true;
                                          _isButtons.notifyListeners();
                                          bloc.add(
                                            FabricDashNumberEvent(
                                              dashNumber: item.fabDashNumber ?? '',
                                            ),
                                          );
                                        } else {
                                          ReusableSnackbar(
                                                  message: "Fabric Doesn't Match with Product Fabric",
                                                  isDefault: false,
                                                  isError: true)
                                              .showSnackMessage();
                                        }
                                      }
                                    } else if (item.fabricImage == null && item.customerOwnFabricImage != null) {
                                      if (_fabricController.text.isNotEmpty &&
                                          item.fabDashNumber != null &&
                                          item.fabDashNumber!.isNotEmpty) {
                                        if (item.fabDashNumber == _fabricController.text) {
                                          _isButtons.value = true;
                                          _isButtons.notifyListeners();
                                          _isScanned.value = true;
                                          _isScanned.notifyListeners();
                                        } else {
                                          ReusableSnackbar(
                                                  message: "Fabric Doesn't Match with Product Fabric",
                                                  isDefault: false,
                                                  isError: true)
                                              .showSnackMessage();
                                        }
                                      } else {
                                        _isButtons.value = true;
                                        _isButtons.notifyListeners();
                                      }
                                    }
                                  },
                                  text: 'Ok',
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  textColor: AppColor.whiteText,
                                  borderSideColor: AppColor.pinkButtonShadowColor,
                                  fontFamily: AppFont.poppins,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            _isSimpleAccept
                                ? SizedBox.shrink()
                                : ReusableText(
                                    text: 'OR',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: AppFont.poppins,
                                    color: Color(0xff000000),
                                  ),
                            _isSimpleAccept
                                ? SizedBox.shrink()
                                : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 84.h,
                                  width: 84.w,
                                  child: IconButton(
                                    onPressed: () async {
                                      Barcode? scanedData =
                                          await GoRouter.maybeOf(context)?.push(AppRouteName.qRCodePage);
                                      if (scanedData != null &&
                                          scanedData.rawValue != null &&
                                          scanedData.rawValue!.isNotEmpty) {
                                        Dio dio = new Dio();
                                        await dio
                                            .get(
                                                "${ApiUrls.baseUrl}/fabric/getFabricById/${scanedData.rawValue?.split('/').last}")
                                            .then((res) {
                                          if (res.data != null &&
                                              res.data['fabric'] != null &&
                                              res.data['fabric']['fabDashNumber'] == item.fabDashNumber) {
                                            _isButtons.value = true;
                                            _isButtons.notifyListeners();
                                            _isScanned.value = true;
                                            _isScanned.notifyListeners();
                                            bloc.add(
                                              FabricDashNumberEvent(
                                                dashNumber: item.fabDashNumber ?? '',
                                              ),
                                            );
                                          } else {
                                            ReusableSnackbar(
                                                    message: "Fabric Doesn't Match with Product Fabric",
                                                    isDefault: false,
                                                    isError: true)
                                                .showSnackMessage();
                                          }
                                        });
                                      }
                                    },
                                    icon: Icon(
                                      Icons.qr_code,
                                      size: 84.sp,
                                    ),
                                    color: AppColor.pinkText,
                                  ),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                ReusableText(
                                  text: 'Scan QR Code',
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: AppFont.poppins,
                                  color: AppColor.pinkText,
                                ),
                              ],
                            ),
                          ],
                        ),
                  SizedBox(
                    height: 10.h,
                  ),
                  (isOnProgress || (_isButtons.value && !_isSimpleAccept))
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 5,
                              child: ReusableButton(
                                isBoxDecoration: false,
                                hight: 52.h,
                                isLoading: isLoading,
                                onPressed: () {
                                  if (item.customerOwnFabricImage == null && item.fabricImage != null) {
                                    if (_wareHouse.value != null &&
                                        _rackNumber.value != null &&
                                        _rollNumber.value != null) {
                                      bloc.add(CutterUpdateFabricEvent(
                                        dashNumber: item.fabDashNumber ?? '',
                                        roll: _rollNumber.value ?? '',
                                        rollLength: "${item.fabricQuantity ?? ''}",
                                        onSuccess: () {
                                          bloc.add(CutterGetToggleEvent(
                                              id: orderInfo.id ?? '',
                                              productId: productId,
                                              toggle: CutterToggleModel(
                                                status: 'Completed',
                                              )));
                                          // Fire QR on button click
                                          _fireQrIfNeeded();
                                        },
                                      ));
                                    } else {
                                      ReusableSnackbar(
                                              message: "Please Select Fabric Roll Location",
                                              isDefault: false,
                                              isError: true)
                                          .showSnackMessage();
                                    }
                                  } else {
                                    bloc.add(CutterGetToggleEvent(
                                        id: orderInfo.id ?? '',
                                        productId: productId,
                                        toggle: CutterToggleModel(
                                          status: 'Completed',
                                        )));
                                    // Fire QR on button click
                                    _fireQrIfNeeded();
                                  }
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
                        )
                      : SizedBox.shrink(),
                ],
              );
      });
    }

    Widget buildButtonRow({bool isLoading = false}) {
      if (_isButtons.value) return SizedBox.shrink();
      if (_isSimpleAccept) {
        return SizedBox(
          width: double.maxFinite,
          child: ReusableButton(
            isBoxDecoration: false,
            hight: 52.h,
            width: double.maxFinite,
            onPressed: () {
              bloc.add(CutterGetToggleEvent(
                  id: orderInfo.id ?? '',
                  productId: productId,
                  toggle: CutterToggleModel(
                    status: 'InProgress',
                  )));
            },
            text: 'Accept',
            isLoading: isLoading,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            textColor: AppColor.pinkText,
            fontFamily: AppFont.poppins,
            borderSideColor: AppColor.pinkButtonShadowColor,
            buttonBackgroundColor: AppColor.whiteText,
          ),
        );
      }
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ReusableButton(
            isBoxDecoration: false,
            hight: 52.h,
            width: 200.w,
            onPressed: () {
              bloc.add(CutterGetToggleEvent(
                  id: orderInfo.id ?? '',
                  productId: productId,
                  toggle: CutterToggleModel(
                    status: 'InProgress',
                  )));
            },
            text: 'Accept',
            isLoading: isLoading,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            textColor: AppColor.pinkText,
            fontFamily: AppFont.poppins,
            borderSideColor: AppColor.pinkButtonShadowColor,
            buttonBackgroundColor: AppColor.whiteText,
          ),
          if (!(_role == 'helper' || _role == 'embroidery' || _role == 'trims' || _role.contains('dye')))
            Container(
              height: 52.h,
              width: 52.h,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.blue, width: 1),
              ),
              child: IconButton(
                onPressed: () {
                  FixedQRCodeGenerator.showFixedOrderQRDialog(
                    context: context,
                    orderNumber: orderInfo.orderNumber ?? '',
                    productId: productId,
                    orderId: orderInfo.id ?? '',
                    customerName: 'Customer',
                  );
                },
                icon: Icon(
                  Icons.qr_code,
                  color: Colors.white,
                  size: 24.sp,
                ),
              ),
            ),
        ],
      );
    }

    return BlocConsumer<CutterBloc, CutterState>(
      bloc: bloc,
      listener: (context, state) {
        if (state is CutterToggledState &&
            (
              // For helper/embroidery/trims/dyeing, navigate immediately on success ONLY on available->accept
              _isSimpleAccept
            ? true
            : (state.res.updatedOrder != null &&
                _updatedHasStatus(state.res.updatedOrder, item.id ?? productId, 'InProgress')))) {
          if (onAccept != null) {
            onAccept!();
          }
          _isButtons.value = false;
          _isAccept.value = true;
          _isAccept.notifyListeners();
          // Cache step index locally for details screen (Cutter step = 1)
          try {
            final login = context.read<GlobalDataCubit>().loginModel;
            final sId = (login?.user?.storeId ?? login?.worker?.storeId)?.toString() ?? '';
            final ordNum = orderInfo.orderNumber ?? '';
            final pid = (item.id ?? productId) ?? '';
            if (sId.isNotEmpty && ordNum.isNotEmpty && pid.isNotEmpty) {
              StepperStatusCache.saveStep(storeId: sId, orderNumber: ordNum, productId: pid, step: 1);
            }
          } catch (_) {}
          // Emit local step bus for instant details update
          try {
            final ordNum = orderInfo.orderNumber ?? '';
            final oId = orderInfo.id ?? '';
            final pid = (item.id ?? productId) ?? '';
            if (ordNum.isNotEmpty && pid.isNotEmpty) {
              OrderStepBus.instance.emit(OrderStepUpdate(orderId: oId, orderNumber: ordNum, productId: pid, step: 1));
              try { debugPrint('[BUS][emit] accept orderId='+oId+' order='+ordNum+' productId='+pid+' step=1'); } catch (_) {}
            }
          } catch (_) {}
          // For roles like Helper/Embroidery, show Finish UI immediately after accept
          try {
            if (_role == 'helper' || _role == 'embroidery') {
              _isFinish.value = true;
              _isFinish.notifyListeners();
            }
          } catch (_) {}
        }
        if (state is CutterToggledState &&
            state.res.updatedOrder != null &&
            _updatedHasStatus(state.res.updatedOrder, item.id ?? productId, 'Completed')) {
          if (onFinish != null) {
            onFinish!();
          }
          _isFinish.value = true;
          _isFinish.notifyListeners();
          // Cache completion for Cutter step as well (still step index = 1)
          try {
            final login = context.read<GlobalDataCubit>().loginModel;
            final sId = (login?.user?.storeId ?? login?.worker?.storeId)?.toString() ?? '';
            final ordNum = orderInfo.orderNumber ?? '';
            final pid = (item.id ?? productId) ?? '';
            if (sId.isNotEmpty && ordNum.isNotEmpty && pid.isNotEmpty) {
              StepperStatusCache.saveStep(storeId: sId, orderNumber: ordNum, productId: pid, step: 1);
            }
          } catch (_) {}
          // Emit local step bus for completion as well
          try {
            final ordNum = orderInfo.orderNumber ?? '';
            final oId = orderInfo.id ?? '';
            final pid = (item.id ?? productId) ?? '';
            if (ordNum.isNotEmpty && pid.isNotEmpty) {
              OrderStepBus.instance.emit(OrderStepUpdate(orderId: oId, orderNumber: ordNum, productId: pid, step: 1));
              try { debugPrint('[BUS][emit] complete orderId='+oId+' order='+ordNum+' productId='+pid+' step=1'); } catch (_) {}
            }
          } catch (_) {}

          // Fire-and-forget QR API after cutter completion
          try {
            context.read<QuickOrderBloc>().add(QuickOrderProductQrEvent(
                  orderNumber: orderInfo.orderNumber ?? '',
                  orderId: orderInfo.id ?? '',
                  productId: productId,
                  productName: item.name,
                  quantity: item.fabricQuantity?.toString(),
                  fabricImage: item.fabricImage ?? item.customerOwnFabricImage,
                  qrflag: 'admin',
                  createdTime: DateTime.now(),
                  fabricName: item.fabricName,
                  fabricMaterial: item.fabricMaterial,
                  unit: item.quantityType,
                  pId: '${orderInfo.orderNumber}/${index + 1}',
                  deliveryDate: DateTime.tryParse(billingData.coastSection?.firstOrNull?.deliveryDate ?? ''),
                ));
          } catch (_) {}
        }
        if (state is FabricDashNumState &&
            state.findFabricSearchProductModel != null &&
            state.findFabricSearchProductModel!.fabrics != null) {
          debugPrint("Searched Fabric --> ${state.findFabricSearchProductModel!.fabrics?.length}");
          if (state.findFabricSearchProductModel!.fabrics!.isNotEmpty) {
            _rollInfo.value = state.findFabricSearchProductModel!.fabrics![0].rollInfo ?? [];
            _rollInfo.notifyListeners();

            RollInfo? roll = _rollInfo.value.where((e) {
              return (e.rollLength ?? 0) >= (item.fabricQuantity ?? 0);
            }).firstOrNull;

            if (roll != null) {
              _wareHouse.value = roll.stockLocation ?? 'In Shop';
              _rackNumber.value = roll.rackNumber ?? 'R1';
              _rollNumber.value = roll.rollIdentity ?? 'R1';
            } else {
              _wareHouse.value = "NA";
              _rackNumber.value = "NA";
              _rollNumber.value = "NA";
            }
            for (RollInfo _roll in _rollInfo.value) {
              if (_roll.rollLength != null) {
                _avalableFabric.value += _roll.rollLength ?? 0;
                _avalableFabric.notifyListeners();
              }
            }
          }
        }
      },
      builder: (context, state) {
        if (_isSimpleAccept) {
          // Simplified card UI for Embroidery/Dyeing(Helper)/Trims
          final String _deliveryDateStr = (() {
            final raw = (billingData.coastSection != null &&
                    billingData.coastSection!.isNotEmpty)
                ? billingData.coastSection![0].deliveryDate
                : null;
            if (raw == null || raw.isEmpty) return '';
            final dt = DateTime.tryParse(raw);
            return dt != null ? DateFormat('dd-MM-yyyy').format(dt) : raw;
          })();

          return Container(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            width: double.maxFinite,
            child: Container(
              width: double.maxFinite,
              color: AppColor.white,
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 96.w,
                        height: 96.w,
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(6),
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: const Color(0xffE7E7F6), width: 1),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: ReusableImage(
                            reusableImageType: ReusableImageType.Network,
                            imageUrl: item.fabricImage ?? item.customerOwnFabricImage,
                            height: 96.w,
                            width: 96.w,
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                              decoration: BoxDecoration(
                                color: const Color(0xffFFC136),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: ReusableText(
                                text: (item.name ?? 'Item').toTitleCase(),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColor.white,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Row(children: [
                              ReusableText(
                                text: 'P ID:',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff000000),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: ReusableText(
                                  text: "${orderInfo.orderNumber ?? ''}/${index + 1}",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xff0E0E0E),
                                  textAlign: TextAlign.left,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ]),
                            SizedBox(height: 6.h),
                            Row(children: [
                              ReusableText(
                                text: 'Fabric Name:',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff636363),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: ReusableText(
                                  text: (item.fabricName ?? 'NA'),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff0E0E0E),
                                  textAlign: TextAlign.left,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ]),
                            SizedBox(height: 6.h),
                            Row(children: [
                              ReusableText(
                                text: 'Fabric Material:',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff636363),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: ReusableText(
                                  text: (item.fabricMaterial ?? 'NA'),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff0E0E0E),
                                  textAlign: TextAlign.left,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ]),
                            SizedBox(height: 6.h),
                            Row(children: [
                              ReusableText(
                                text: 'Quantity:',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff636363),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: ReusableText(
                                  text: "${item.fabricQuantity ?? 0}",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xffEE03C9),
                                  textAlign: TextAlign.left,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ]),
                            SizedBox(height: 6.h),
                            Row(children: [
                              ReusableText(
                                text: 'Delivery Date:',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff636363),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: ReusableText(
                                  text: _deliveryDateStr,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff0E0E0E),
                                  textAlign: TextAlign.left,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ]),
                            SizedBox(height: 6.h),
                            Row(children: [
                              ReusableText(
                                text: 'Order Id:',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff636363),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: ReusableText(
                                  text: "${orderInfo.orderNumber ?? ''}",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff0E0E0E),
                                  textAlign: TextAlign.left,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ]),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: ReusableButton(
                      isBoxDecoration: false,
                      hight: 48.h,
                      width: double.maxFinite,
                      onPressed: () {
                        bloc.add(CutterGetToggleEvent(
                            id: orderInfo.id ?? '',
                            productId: productId,
                            toggle: CutterToggleModel(status: 'InProgress')));
                      },
                      text: 'Accept',
                      textColor: AppColor.pinkText,
                      borderSideColor: AppColor.pinkButton,
                      buttonBackgroundColor: AppColor.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
              decoration: BoxDecoration(
                  color: AppColor.white,
                  border: Border.all(
                    color: _isUrgent.value ? Color(0xffE93232) : Color(0xff000000).withValues(alpha: 0.20),
                    width: _isUrgent.value ? 3.w : 1.w,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: _isUrgent.value
                      ? [
                          BoxShadow(
                            offset: Offset(0, 4),
                            blurRadius: 30,
                            spreadRadius: 0,
                            color: Color.fromARGB(40, 233, 50, 50),
                          )
                        ]
                      : null),
              width: double.maxFinite,
              child: Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    child: Stack(
                      alignment: AlignmentDirectional.topEnd,
                      children: [
                        _isSimpleAccept
                            ? SizedBox.shrink()
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ReusableTimerWidget(
                              timeHeight: 20.h,
                              startTime: billingData.createdAt,
                              // startTime: DateTime(2024, 01, 14),
                              showSeonds: false,
                              seperator: ReusableText(
                                text: ":",
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFont.poppins,
                                color: Color(0xff252836),
                              ),
                              child: (context, time, title) {
                                return Row(
                                  children: [
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    ReusableText(
                                      text: time,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppFont.poppins,
                                      color: Color(0xff252836),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    ReusableText(
                                      text: title.toUpperCase(),
                                      fontSize: 12.sp,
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
                            )
                          ],
                        ),
                        _isUrgent.value
                            ? Positioned(
                                right: 0,
                                top: 5,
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
                  Container(
                    height: 130.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        width: 0.8.w,
                        color: Color(0xffE7E7F6),
                      ),
                      color: Colors.black.withAlpha(2),
                    ),
                    child: ReusableImage(
                      reusableImageType: ReusableImageType.Network,
                      imageUrl: item.fabricImage ?? item.customerOwnFabricImage,
                      height: 130.h,
                      width: double.maxFinite,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  if (_isSimpleAccept)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: Color(0xffFFB01C),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: ReusableText(
                          text: (item.name ?? '').toTitleCase(),
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.poppins,
                        ),
                      ),
                    ),
                  if (_isSimpleAccept)
                    SizedBox(
                      height: 12.h,
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: 'P ID:',
                        color: Color(0xff000000),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.poppins,
                      ),
                      ReusableText(
                        text: "${orderInfo.orderNumber != null ? orderInfo.orderNumber : 0}/${(index) + 1}",
                        // text: item.productNumber,
                        color: Color(0xff000000),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: AppFont.poppins,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: 'Order Id:',
                        color: Color(0xff636363),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      ReusableText(
                        text: "${orderInfo.orderNumber ?? 0}",
                        color: Color(0xff0E0E0E),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFont.poppins,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  if (!_isSimpleRole)
                    SizedBox(
                      width: double.maxFinite,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: 'Fabric Dash No.',
                            color: Color(0xff636363),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: AppFont.poppins,
                          ),
                          Container(
                            alignment: Alignment.centerRight,
                            width: 120.w,
                            child: ReusableText(
                              text: item.fabDashNumber ?? 'NA',
                              color: Color(0xff0E0E0E),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (_isSimpleRole) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: 'Fabric Name:',
                          color: Color(0xff636363),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        ReusableText(
                          text: item.fabricName ?? 'NA',
                          color: Color(0xff0E0E0E),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: 'Fabric Material:',
                          color: Color(0xff636363),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        ReusableText(
                          text: item.fabricMaterial ?? 'NA',
                          color: Color(0xff0E0E0E),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: 'Quantity:',
                          color: Color(0xff636363),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        ReusableText(
                          text: "${item.fabricQuantity ?? 0}",
                          color: Color(0xffEE03C9),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                  ],
                  SizedBox(
                    height: 8.h,
                  ),
                  if (!_isSimpleAccept)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: 'Fabric Cutting',
                          color: Color(0xff636363),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        ReusableText(
                          text: "${item.fabricQuantity ?? 0} ${item.quantityType}",
                          color: Color(0xffEE03C9),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                  SizedBox(
                    height: _isAccept.value && item.fabDashNumber != null ? 8.h : 0,
                  ),
                  !_isSimpleAccept && _isAccept.value && item.fabDashNumber != null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ReusableText(
                              text: 'Fabric Available',
                              color: Color(0xff636363),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppFont.poppins,
                            ),
                            ReusableText(
                              text: '${_avalableFabric.value} Mtr',
                              color: Color(0xffEE03C9),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            ),
                          ],
                        )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: 8.h,
                  ),
                  if (!_isSimpleAccept)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ReusableText(
                          text: 'Product',
                          color: Color(0xff636363),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: AppFont.poppins,
                        ),
                        ReusableText(
                          text: (item.name ?? 'NA').toTitleCase(),
                          color: Color(0xff0E0E0E),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: AppFont.poppins,
                        ),
                      ],
                    ),
                  SizedBox(
                    height: 8.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ReusableText(
                        text: 'Delivery Date',
                        color: Color(0xff636363),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: AppFont.poppins,
                      ),
                      billingData.coastSection != null && billingData.coastSection!.isNotEmpty
                          ? ReusableText(
                              text:
                                  "${billingData.coastSection != null && billingData.coastSection?[0].deliveryDate != null ? DateFormat('dd-MM-yyyy').format(DateTime.parse(billingData.coastSection?[0].deliveryDate ?? DateTime.now().toIso8601String())) : ''}",
                              color: Color(0xff0E0E0E),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: AppFont.poppins,
                            )
                          : SizedBox.shrink(),
                    ],
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  !_isSimpleAccept && item.fabricImage != null && item.customerOwnFabricImage == null && _isAccept.value
                      ? state is CutterFabricSearchState
                          ? Center(
                              child: ReusableCircularProgress.dotProgressIndicator(),
                            )
                          : _rollInfo.value.isNotEmpty
                              ? Column(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: ReusableText(
                                        text: 'Locations',
                                        color: Color(0xff000000),
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: AppFont.poppins,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: ReusableText(
                                            text: 'Warehouse',
                                            color: Color(0xff636363),
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: AppFont.poppins,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            width: 105.w,
                                            height: 30.h,
                                            alignment: Alignment.centerRight,
                                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(12.r),
                                                border: Border.all(
                                                  color: AppColor.pinkButton,
                                                )),
                                            child: ReusableText(
                                              text: _wareHouse.value,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              textAlign: TextAlign.right,
                                            ),
                                            // PopOverDropDown(

                                            //   height: 30.h,
                                            //   itemMenuWidth: 105.w,
                                            //   itemHeight: 30.h,
                                            //   itemBorderRadius: 6.r,
                                            //   borderRadius: 6.r,
                                            //   borderDecoration: BoxDecoration(
                                            //     borderRadius: BorderRadius.circular(6.r),
                                            //     border: Border.all(
                                            //       width: 1.w,
                                            //       color: AppColor.pinkButton,
                                            //     ),
                                            //   ),
                                            //   suffixIcon: Icon(
                                            //     Icons.arrow_forward_ios,
                                            //     size: 16.sp,
                                            //     color: Color(0xffEE03C9),
                                            //   ),
                                            //   items: _rollInfo.value
                                            //       .where((e) {
                                            //         return (e.rollLength ?? 0) >=
                                            //             int.parse("${item.fabricQuantity?.toStringAsFixed(0) ?? '0'}");
                                            //       })
                                            //       .map((e) => PopOverMenuItem(
                                            //             value: e.stockLocation ?? 'In Shop',
                                            //             title: e.stockLocation ?? 'In Shop',
                                            //           ))
                                            //       .toList(),
                                            //   selectedColor: AppColor.pinkButton,
                                            //   selectedTextColor: Colors.white,
                                            //   hintText: 'Location',
                                            //   value: _wareHouse.value ?? '',
                                            //   hintTextStyle: TextStyle(
                                            //       color: Color(0xff747474),
                                            //       fontFamily: AppFont.poppins,
                                            //       fontSize: 14.sp,
                                            //       fontWeight: FontWeight.w400),
                                            //   onChange: (value) {
                                            //     _wareHouse.value = value;
                                            //     _wareHouse.notifyListeners();
                                            //   },
                                            // ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    _wareHouse.value != null
                                        ? Row(
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: ReusableText(
                                                  text: 'Rack Number',
                                                  color: Color(0xff636363),
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: AppFont.poppins,
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child: Container(
                                                  width: 105.w,
                                                  height: 30.h,
                                                  alignment: Alignment.centerRight,
                                                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(12.r),
                                                      border: Border.all(
                                                        color: AppColor.pinkButton,
                                                      )),
                                                  child: ReusableText(
                                                    text: _rackNumber.value,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                    textAlign: TextAlign.right,
                                                  ),
                                                  // PopOverDropDown(
                                                  //   height: 30.h,
                                                  //   itemMenuWidth: 105.w,
                                                  //   itemHeight: 30.h,
                                                  //   itemBorderRadius: 6.r,
                                                  //   borderRadius: 6.r,
                                                  //   borderDecoration: BoxDecoration(
                                                  //     borderRadius: BorderRadius.circular(6.r),
                                                  //     border: Border.all(
                                                  //       width: 1.w,
                                                  //       color: AppColor.pinkButton,
                                                  //     ),
                                                  //   ),
                                                  //   suffixIcon: Icon(
                                                  //     Icons.arrow_forward_ios,
                                                  //     size: 16.sp,
                                                  //     color: Color(0xffEE03C9),
                                                  //   ),
                                                  //   items: _rollInfo.value
                                                  //       .where((e) =>
                                                  //           (e.stockLocation ?? 'In Shop') == _wareHouse.value &&
                                                  //           (e.rollLength ?? 0) >
                                                  //               int.parse(
                                                  //                   "${item.fabricQuantity?.toStringAsFixed(0) ?? '0'}"))
                                                  //       .map((e) => PopOverMenuItem(
                                                  //             value: e.rackNumber ?? '1',
                                                  //             title: e.rackNumber ?? '1',
                                                  //           ))
                                                  //       .toList(),
                                                  //   selectedColor: AppColor.pinkButton,
                                                  //   selectedTextColor: Colors.white,
                                                  //   hintText: 'Rack No.',
                                                  //   value: _rackNumber.value ?? '',
                                                  //   hintTextStyle: TextStyle(
                                                  //       color: Color(0xff747474),
                                                  //       fontFamily: AppFont.poppins,
                                                  //       fontSize: 14.sp,
                                                  //       fontWeight: FontWeight.w400),
                                                  //   onChange: (value) {
                                                  //     _rackNumber.value = value;
                                                  //     _rackNumber.notifyListeners();
                                                  //   },
                                                  // ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : SizedBox.shrink(),
                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    _rackNumber.value != null
                                        ? Row(
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: ReusableText(
                                                  text: 'Roll Number',
                                                  color: Color(0xff636363),
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: AppFont.poppins,
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child: Container(
                                                  width: 105.w,
                                                  height: 30.h,
                                                  alignment: Alignment.centerRight,
                                                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(12.r),
                                                      border: Border.all(
                                                        color: AppColor.pinkButton,
                                                      )),
                                                  child: ReusableText(
                                                    text: _rollNumber.value,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                    textAlign: TextAlign.right,
                                                  ),
                                                  // PopOverDropDown(
                                                  //   itemMenuWidth: 105.w,
                                                  //   itemHeight: 30.h,
                                                  //   height: 30.h,
                                                  //   itemBorderRadius: 6.r,
                                                  //   borderRadius: 6.r,
                                                  //   borderDecoration: BoxDecoration(
                                                  //     borderRadius: BorderRadius.circular(6.r),
                                                  //     border: Border.all(
                                                  //       width: 1.w,
                                                  //       color: AppColor.pinkButton,
                                                  //     ),
                                                  //   ),
                                                  //   suffixIcon: Icon(
                                                  //     Icons.arrow_forward_ios,
                                                  //     size: 16.sp,
                                                  //     color: Color(0xffEE03C9),
                                                  //   ),
                                                  //   items: _rollInfo.value
                                                  //       .where((e) =>
                                                  //           (e.rackNumber ?? '1') == _rackNumber.value &&
                                                  //           (e.rollLength ?? 0) >
                                                  //               int.parse(
                                                  //                   "${item.fabricQuantity?.toStringAsFixed(0) ?? '0'}"))
                                                  //       .map((e) => PopOverMenuItem(
                                                  //             title: e.rollIdentity
                                                  //                     ?.replaceAll(item.fabDashNumber ?? '', '') ??
                                                  //                 'R1',
                                                  //             value: e.rollIdentity ?? 'R1',
                                                  //           ))
                                                  //       .toList(),
                                                  //   selectedColor: AppColor.pinkButton,
                                                  //   selectedTextColor: Colors.white,
                                                  //   hintText: 'Roll No.',
                                                  //   value:
                                                  //       _rollNumber.value?.replaceAll(item.fabDashNumber ?? '', '') ??
                                                  //           '',
                                                  //   hintTextStyle: TextStyle(
                                                  //       color: Color(0xff747474),
                                                  //       fontFamily: AppFont.poppins,
                                                  //       fontSize: 14.sp,
                                                  //       fontWeight: FontWeight.w400),
                                                  //   onChange: (value) {
                                                  //     _rollNumber.value = value;
                                                  //     _rollNumber.notifyListeners();
                                                  //   },
                                                  // ),
                                                ),
                                              ),
                                            ],
                                          )
                                        : SizedBox.shrink(),
                                  ],
                                )
                              : SizedBox.shrink()
                      // Padding(
                      //     padding: EdgeInsets.only(top: 12.h),
                      //     child: ReusableText(
                      //       text: "Oops! There is No Fabric Rolls Found with this Dash-Number",
                      //       fontSize: 14.sp,
                      //       textAlign: TextAlign.center,
                      //       maxLines: 2,
                      //       fontWeight: FontWeight.w400,
                      //       color: AppColor.black,
                      //     ),
                      //   )
                      : SizedBox.shrink(),
                  SizedBox(
                    height: 30.h,
                  ),
                  !_isAccept.value
                      ? buildButtonRow(isLoading: state is CutterTogglingState)
                      : !_isFinish.value
                          ? buildTimerUI(state is CutterTogglingState)
                          : buildFinishUI(),
                  SizedBox(
                    height: 19.h,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
          ],
        );
      },
    );
  }
}
