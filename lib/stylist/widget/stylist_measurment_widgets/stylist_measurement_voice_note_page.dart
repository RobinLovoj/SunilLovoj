import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_audio_player/reusable_audio_player.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_contrast_model.dart';

class StylistMeasurementVoiceNotePage extends HookWidget {
  StylistMeasurementVoiceNotePage({
    super.key,
    required this.index,
    required this.type,
    this.is3DOrder = false,
  });
  final String index;
  final String type;
  final bool is3DOrder;

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final _audioNotes = useState<List<AudioRecord>>([]);
    final isRecording = useState<bool>(false);

    // Animation controllers
    final animationController = useAnimationController(duration: Duration(milliseconds: 500));
    final instructionController = useAnimationController(duration: Duration(milliseconds: 300));
    final recorderPositionController = useAnimationController(duration: Duration(milliseconds: 400));
    final listAppearController = useAnimationController(duration: Duration(milliseconds: 500));

    // Animations
    final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOut),
    );
    final instructionSlide = Tween<Offset>(begin: Offset(0, -0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: instructionController, curve: Curves.easeOutBack));
    final recorderPosition = Tween<double>(begin: 0.4, end: 0.0)
        .animate(CurvedAnimation(parent: recorderPositionController, curve: Curves.easeOut));
    final listSlide = Tween<Offset>(begin: Offset(0, 0.5), end: Offset.zero)
        .animate(CurvedAnimation(parent: listAppearController, curve: Curves.easeOutBack));

    void saveChanges() {
      final List<String> voiceNotes = _audioNotes.value.map((e) => e.path).toList();
      if (type == 'product') {
        final String readyMade =
            QuickOrderFormState().order.value.orderProduct![int.parse(index)].orderProductMeasuremnet?.readymade ?? '';
        final List<StylistProductMeasurement> measurements = QuickOrderFormState()
            .order
            .value
            .orderProduct![int.parse(index)]
            .orderProductMeasuremnet
            ?.custom
            ?.map((e) => StylistProductMeasurement(
          alt1: e.alt1,
          alt2: e.alt2,
          imageUrl: e.mesaurementImage,
          type: e.mesaurementName,
          value: e.size,
        ))
            .toList() ??
            [];
        BlocProvider.of<StylistBloc>(context).add(
          StylistProductAddMeasurementEvent(
            productId: QuickOrderFormState().order.value.orderProduct![int.parse(index)].id!,
            readyMadeMeasurement: readyMade,
            voiceNotes: voiceNotes,
            measurements: measurements,
            onMeasurementAdded: () {
              QuickOrderFormState().order.value.orderProduct![int.parse(index)].orderProductMeasuremnet =
                  OrderProductMeasuremnet(
                      voiceNote: voiceNotes,
                      readymade: readyMade,
                      custom: measurements.map((e) {
                        return Custom(
                          alt1: e.alt1 ?? '',
                          alt2: e.alt2 ?? '',
                          size: e.value ?? '',
                          mesaurementImage: e.imageUrl,
                          mesaurementName: e.type,
                        );
                      }).toList());
              QuickOrderFormState().order.notifyListeners();
              context.pop();
              context.pop();
            },
          ),
        );
      } else {
        final String readyMade = QuickOrderFormState()
            .order
            .value
            .orderAlteration![int.parse(index)]
            .alterProductMeasuremnet
            ?.readymade ??
            '';
        final List<Custom> customs = QuickOrderFormState()
            .order
            .value
            .orderAlteration![int.parse(index)]
            .alterProductMeasuremnet
            ?.custom ??
            [];
        final products = [
          {
            "productId": QuickOrderFormState().order.value.orderAlteration![int.parse(index)].id,
            "name": QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductName,
            if (voiceNotes.isNotEmpty) "MeasurmentVoiceRecording": voiceNotes,
            "MeasurmentSizePreference": readyMade,
            "mesurments": customs
                .map((e) => {
              "mesurmentName": e.mesaurementName,
              "mesurmentNumber": e.mesaurementName, // no explicit number stored; reuse name
              if (e.mesaurementImage != null && e.mesaurementImage!.isNotEmpty)
                "mesurmentImage": e.mesaurementImage,
              if ((e.mesaurementImage == null || e.mesaurementImage!.isEmpty) && (e.alt1 != null))
                "customerOwnMeasurmentImage": e.alt1,
              "size": e.size,
              "alt1": e.alt1,
              "alt2": e.alt2,
            })
                .toList(),
          }
        ];
        BlocProvider.of<StylistBloc>(context).add(
          StylistAlterationMeasurementAddEvent(
            customerId: QuickOrderFormState().order.value.orderCustomer?.id ?? '',
            orderId: QuickOrderFormState().order.value.id ?? '',
            products: List<Map<String, dynamic>>.from(products),
            onSuccess: () {
              // Update local alteration measurement for voice notes
              final m = QuickOrderFormState()
                  .order
                  .value
                  .orderAlteration![int.parse(index)]
                  .alterProductMeasuremnet ??
                  OrderProductMeasuremnet();
              m.voiceNote = voiceNotes;
              m.readymade = readyMade;
              m.custom = customs;
              QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductMeasuremnet = m;
              QuickOrderFormState().order.notifyListeners();
              context.pop();
              context.pop();
            },
          ),
        );
      }
    }

    void deleteRecording(int index) {
      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) => CupertinoAlertDialog(
          title: Text("Remove Voice Note"),
          content: Text('Are you sure you want to remove this voice note?'),
          actions: <CupertinoDialogAction>[
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                final newNotes = List<AudioRecord>.from(_audioNotes.value);
                newNotes.removeAt(index);
                _audioNotes.value = newNotes;
                Navigator.of(context).pop();
              },
              child: Text('Yes'),
            ),
          ],
        ),
      );
    }

    bool isUpdated() {
      bool isChanged = false;
      OrderProductMeasuremnet? m = type == 'product'
          ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].orderProductMeasuremnet
          : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductMeasuremnet;

      final currentNotes = _audioNotes.value.map((e) => e.path).toList();
      final savedNotes = m?.voiceNote ?? [];

      if (currentNotes.length != savedNotes.length) {
        isChanged = true;
      } else {
        for (int i = 0; i < currentNotes.length; i++) {
          if (currentNotes[i] != savedNotes[i]) {
            isChanged = true;
            break;
          }
        }
      }

      return isChanged;
    }

    void discardCallback() {
      bool hasChanges = isUpdated();
      if (hasChanges) {
        showCupertinoDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext ctx) => CupertinoAlertDialog(
            title: Text("Discard"),
            content: Text('Do you want to Save the Changes...'),
            actions: <CupertinoDialogAction>[
              CupertinoDialogAction(
                onPressed: () {
                  context.pop();
                  context.pop();
                },
                child: Text('No'),
              ),
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () {
                  saveChanges();
                  context.pop();
                },
                child: Text('Yes'),
              ),
            ],
          ),
        );
      } else {
        context.pop();
      }
    }

    Future<void> handleAudioSave() async {
      if (_audioNotes.value.isEmpty) return;

      await showDialog(
        context: context,
        builder: (BuildContext ct) {
          return AlertDialog(
            contentPadding: EdgeInsets.zero,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                    height: 60.w,
                    width: MediaQuery.of(context).size.width,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 24.w),
                            child: ReusableText(
                              text: 'Confirm',
                              textStyle: TextStyle(
                                color: Color(0xff0000000),
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                              ),
                              fontFamily: AppFont.poppins,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 24.w),
                            child: ReusableCloseIcon(
                              onTap: () => Navigator.pop(context),
                              iconColor: AppColor.pinkButton,
                              size: 18.sp,
                            ),
                          ),
                        ],
                      ),
                    )),
                Padding(
                  padding: EdgeInsets.only(left: 24.w, right: 79.w, top: 20.w, bottom: 20.w),
                  child: ReusableText(
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                    maxLines: 4,
                    text: 'Do you really want to save Measurement voice notes?',
                    textStyle: TextStyle(color: Color(0xff8C8C8C), fontSize: 14.sp, fontWeight: FontWeight.w400),
                    fontFamily: AppFont.poppins,
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ReusableButton(
                          hight: 52.w,
                          width: 115.w,
                          text: 'Cancel',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          borderSideColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.whiteText,
                          fontFamily: AppFont.poppins,
                          onPressed: () {
                            Navigator.of(context, rootNavigator: true).pop(false);
                          },
                        ),
                        ReusableButton(
                          hight: 52.w,
                          width: 115.w,
                          text: 'Save',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          textColor: AppColor.pinkText,
                          borderSideColor: AppColor.pinkText,
                          buttonBackgroundColor: AppColor.whiteText,
                          fontFamily: AppFont.poppins,
                          onPressed: () {
                            saveChanges();
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ))
              ],
            ),
          );
        },
      );
    }

    // Load initial audio notes
    useEffect(() {
      Future.microtask(() async {
        if (type == 'product') {
          OrderProduct p = QuickOrderFormState().order.value.orderProduct![int.parse(index)];
          if (p.orderProductMeasuremnet != null && p.orderProductMeasuremnet!.voiceNote != null) {
            final notes =
            p.orderProductMeasuremnet!.voiceNote!.map((path) => AudioRecord(path: path, time: "00:00")).toList();
            _audioNotes.value = notes;
          }
        } else {
          OrderAlterationProduct p = QuickOrderFormState().order.value.orderAlteration![int.parse(index)];
          if (p.alterProductMeasuremnet != null && p.alterProductMeasuremnet!.voiceNote != null) {
            final notes =
            p.alterProductMeasuremnet!.voiceNote!.map((path) => AudioRecord(path: path, time: "00:00")).toList();
            _audioNotes.value = notes;
          }
        }

        // Start animations
        animationController.forward();
        if (_audioNotes.value.isEmpty) {
          instructionController.forward();
        } else {
          recorderPositionController.forward();
          listAppearController.forward();
        }
      });

      return () {};
    }, []);

    // Handle changes in recording list
    useEffect(() {
      if (_audioNotes.value.isEmpty) {
        // When list becomes empty
        listAppearController.reverse().then((_) {
          instructionController.forward();
          recorderPositionController.forward();
        });
      } else {
        // When first item is added
        if (_audioNotes.value.length == 1) {
          instructionController.reverse().then((_) {
            recorderPositionController.forward();
            listAppearController.forward();
          });
        }
      }
      return null;
    }, [_audioNotes.value.length]);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: ReusableAppBar(
        centerTitle: false,
        title: ReusableText(
          text: 'Measurement/Voice',
          fontSize: tablet.value ? 20.sp : 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(
          onPress: discardCallback,
        ),
      ),
      persistentFooterAlignment: AlignmentDirectional.bottomCenter,
      persistentFooterButtons: [
        BlocConsumer<StylistBloc, StylistState>(
          listener: (context, state) {
            // if (state is QuickOrderSubSuccessState) {
            //   context.pop();
            // }
          },
          builder: (context, state) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: ReusableButton(
                width: tablet.value ? 220.w : 180.w,
                hight: 47.h,
                text: 'Save',
                isLoading: state is StylistProductMeasurementAddingState,
                buttonBackgroundColor: _audioNotes.value.isNotEmpty ? AppColor.pinkButton : Colors.grey[300],
                loadingColorRightDot: AppColor.white,
                loadingColorLeftDot: AppColor.white,
                fontSize: 16.sp,
                fontFamily: AppFont.poppins,
                onPressed: handleAudioSave,
              ),
            );
          },
        ),
      ],
      body: BlocConsumer<StylistBloc, StylistState>(
        listener: (ctx, state) async {
          if (state is StylistOrderVoiceNodeUploadState && state.imageUrl.isNotEmpty) {
            final newNote = AudioRecord(path: state.imageUrl, time: "00:00");
            _audioNotes.value = [..._audioNotes.value, newNote];
          }
        },
        builder: (ctx, state) {
          return FadeTransition(
            opacity: fadeAnimation,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Colors.grey[50]!,
                  ],
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 30.h),

                      // Instruction card - only shown when empty and not recording
                      AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: _audioNotes.value.isEmpty
                            ? SlideTransition(
                          position: instructionSlide,
                          child: Container(
                            key: ValueKey('instruction'),
                            padding: EdgeInsets.all(24.w),
                            margin: EdgeInsets.only(bottom: 40.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.mic_rounded,
                                  size: tablet.value ? 50.sp : 40.sp,
                                  color: AppColor.pinkButton,
                                ),
                                SizedBox(height: 16.h),
                                ReusableText(
                                  text: "Voice Instructions",
                                  textAlign: TextAlign.center,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20.sp,
                                  color: Colors.black87,
                                ),
                                SizedBox(height: 12.h),
                                ReusableText(
                                  text: "Add measurement instructions by recording your voice notes below",
                                  maxLines: 3,
                                  textAlign: TextAlign.center,
                                  fontFamily: AppFont.poppins,
                                  fontWeight: FontWeight.w400,
                                  fontSize: tablet.value ? 16.sp : 14.sp,
                                  color: Colors.grey[600],
                                ),
                              ],
                            ),
                          ),
                        )
                            : SizedBox.shrink(key: ValueKey('empty')),
                      ),

                      // Recording section - animated position
                      AnimatedBuilder(
                        animation: recorderPositionController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, MediaQuery.of(context).size.height * recorderPosition.value),
                            child: Center(
                              child: Column(
                                children: [
                                  AnimatedContainer(
                                    duration: Duration(milliseconds: 300),
                                    padding: EdgeInsets.all(20.w),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color:
                                      isRecording.value ? AppColor.pinkButton.withValues(alpha: 0.1) : Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: isRecording.value
                                              ? AppColor.pinkButton.withValues(alpha: 0.3)
                                              : Colors.black.withValues(alpha: 0.1),
                                          blurRadius: isRecording.value ? 20 : 10,
                                          spreadRadius: isRecording.value ? 5 : 0,
                                        ),
                                      ],
                                    ),
                                    child: ModernAudioRecorder(
                                      size: 50.sp,
                                      showTimer: true,
                                      startOnTap: true,
                                      onTapStopRecord: (path, time) async {
                                        isRecording.value = false;
                                        BlocProvider.of<StylistBloc>(context).add(
                                            StylistOrderUploadNotesEvent(isNotes: false, isVoice: true, file: path));
                                      },
                                      onStart: () {
                                        isRecording.value = true;
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 20.h),
                                  AnimatedSwitcher(
                                    duration: Duration(milliseconds: 300),
                                    child: Container(
                                      key: ValueKey(isRecording.value),
                                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                      decoration: BoxDecoration(
                                        color: isRecording.value
                                            ? AppColor.pinkButton.withValues(alpha: 0.1)
                                            : Colors.grey[100],
                                        borderRadius: BorderRadius.circular(20.r),
                                      ),
                                      child: ReusableText(
                                        text: isRecording.value
                                            ? "🔴 Recording... Tap to Stop"
                                            : _audioNotes.value.isEmpty
                                            ? "🎤 Tap to Record"
                                            : "🎤 Add More",
                                        fontSize: tablet.value ? 16.sp : 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: isRecording.value ? AppColor.pinkButton : Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: 30.h),

                      // Loading state
                      if (state is QuickOrderVoiceNodeUploading)
                        Center(
                          child: Container(
                            padding: EdgeInsets.all(20.w),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                ReusableCircularProgress.circularProgressIndicator(),
                                SizedBox(height: 12.h),
                                ReusableText(
                                  text: "Uploading voice note...",
                                  fontSize: tablet.value ? 14.sp : 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[600],
                                ),
                              ],
                            ),
                          ),
                        ),

                      // Voice notes list
                      if (_audioNotes.value.isNotEmpty)
                        SlideTransition(
                          position: listSlide,
                          child: FadeTransition(
                            opacity: listAppearController,
                            child: Container(
                              padding: EdgeInsets.all(20.w),
                              margin: EdgeInsets.only(top: 40.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 15,
                                    offset: Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8.w),
                                        decoration: BoxDecoration(
                                          color: AppColor.pinkButton.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),
                                        child: Icon(
                                          Icons.queue_music_rounded,
                                          color: AppColor.pinkButton,
                                          size: 20.sp,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      ReusableText(
                                        text: "Recorded Voice Notes",
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                        fontSize: tablet.value ? 18.sp : 16.sp,
                                        color: Colors.black87,
                                      ),
                                      Spacer(),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                        decoration: BoxDecoration(
                                          color: AppColor.pinkButton.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(15.r),
                                        ),
                                        child: ReusableText(
                                          text: "${_audioNotes.value.length}",
                                          fontSize: tablet.value ? 14.sp : 12.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.pinkButton,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20.h),
                                  AnimatedSwitcher(
                                    duration: Duration(milliseconds: 300),
                                    child: ReusableAudioPlayer(
                                      key: ValueKey(_audioNotes.value.length),
                                      audioPaths: _audioNotes.value.map((a) => a.path).toList(),
                                      onDelete: deleteRecording,
                                      showDeleteButton: true,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                      SizedBox(height: 100.h), // Extra space for footer
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class AudioRecord {
  final String path;
  final String time;

  AudioRecord({required this.path, required this.time});
}