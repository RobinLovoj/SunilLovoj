import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/cutter/model/cutter_toggle_model.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_timer/reusable_timer.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/quality_control/bloc/quality_control_state.dart';
import 'package:lovoj/quality_control/bloc/quality_control_bloc.dart';
import 'package:lovoj/quality_control/bloc/quality_control_event.dart';
import 'package:lovoj/quality_control/mock_data/quality_control_mock_data.dart';
import 'package:lovoj/quality_control/model/qc_alteration_mode.dart';
import 'package:lovoj/quality_control/model/qc_pass_fail_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';

class QualityControlIAlterationitemWidget extends HookWidget {
  const QualityControlIAlterationitemWidget({
    required this.index,
    required this.obj,
    required this.item,
    required this.productId,
    // required this.contrastData,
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
  });
  final int index;
  final List<OfflineNotAssignedProductDatum> obj;
  final AltreationProductData item;
  final String productId;
  // final ContrastsData contrastData;
  final QcBloc bloc;
  final AltreationMeasurementData measurement;
  final AltreationSpecialInstructionData speacialInstruction;
  final QBillingData billingData;
  final QOrderInfo orderInfo;
  final VoidCallback? onAccept;
  final VoidCallback? onFinish;
  final VoidCallback? onProblem;
  final bool isAvailable;
  final bool isOnProgress;

  @override
  Widget build(BuildContext context) {
    final _timeSave = useState<String>('');
    var _isFinish = useState(false);
    var _isAccept = useState<bool>(false);
    var _isUrgent = useState<bool>(false);
    var _timer = useState<DateTime>(DateTime.now());
    var _reqPassFail = useState<QcPassFailModel>(
      QcPassFailModel(
        customerId: orderInfo.customerId,
        orderId: orderInfo.id,
        productId: productId,
        productNumber: index.toString(),
        qcLog: QcLog(
          styles: [],
          contrastStyles: [],
          mesurments: [],
        ),
      ),
    );

    var isFailed = useCallback(() {
      bool isFailed = false;
      isFailed = _reqPassFail.value.qcLog?.styles?.any((element) {
            return (element.qcCheck == false);
          }) ??
          false;
      if (!isFailed) {
        isFailed = _reqPassFail.value.qcLog?.contrastStyles?.any((element) {
              return (element.qcCheck == false);
            }) ??
            false;
      }
      if (!isFailed) {
        isFailed = _reqPassFail.value.qcLog?.mesurments?.any((element) {
              return (element.qcCheck == false);
            }) ??
            false;
      }
      return isFailed;
    }, [_reqPassFail.value]);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if ((billingData.customersSection != null &&
            billingData.customersSection!.isNotEmpty &&
            (billingData.customersSection![0].urgentOrder ?? false))) {
          _isUrgent.value = true;
          _isUrgent.notifyListeners();
        }
        if (isAvailable && !isOnProgress) {
        } else if (!isAvailable && isOnProgress) {
          _isAccept.value = true;
          _isAccept.notifyListeners();
          var _i = orderInfo.QCStatus!.indexWhere(
            (element) =>
                element.status == "InProgress" &&
                element.workerId == context.read<GlobalDataCubit>().userId &&
                element.productId == item.id,
          );
          if (_i != -1) {
            _timer.value = orderInfo.QCStatus![_i].timmer ?? DateTime.now();
            _timer.notifyListeners();
          }
        } else {
          _isAccept.value = true;
          _isAccept.notifyListeners();
          _isFinish.value = true;
          _isFinish.notifyListeners();
          var _i = orderInfo.QCStatus!.indexWhere(
            (element) =>
                element.status == "Completed" &&
                element.workerId == context.read<GlobalDataCubit>().userId &&
                element.productId == item.id &&
                element.timmer != null &&
                element.timmer1 != null,
          );
          _timeSave.value = _i != -1
              ? DateFormat('mm:ss').format(DateTime(0001, 1, 1)
                  .add(orderInfo.QCStatus![_i].timmer1!.difference(orderInfo.QCStatus![_i].timmer!)))
              : DateFormat('mm:ss').format(DateTime.now());

          _timeSave.notifyListeners();
        }
      });

      return () {};
    }, [item, orderInfo.status]);

    Widget buildFinishUI() {
      return Visibility(
        visible: _isFinish.value,
        child: Center(
          child: Column(
            children: [
              Container(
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
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      text: _timeSave.value,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.pinkText,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
            ],
          ),
        ),
      );
    }

    Widget buildTimerUI(bool isLoading) {
      return Builder(builder: (context) {
        return Column(
          children: [
            ReusableText(
              text: 'Timer',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              fontFamily: AppFont.poppins,
            ),
            SizedBox(
              height: 14.h,
            ),
            !_isFinish.value
                ? Container(
                    width: 200.w,
                    child: ReusableTimerWidget(
                      startTime: _timer.value,
                      showDay: false,
                      showSeonds: true,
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
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: 20.h,
            ),
            ListView.separated(
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) => SizedBox(
                height: 0.h,
              ),
              itemCount: qcAlterationExpandedList.length,
              itemBuilder: (context, index) {
                return HookBuilder(
                  builder: (context) {
                    final _animationController =
                        useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
                    var _isStyleCustomerDetails = useState<bool>(false);

                    return Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        childrenPadding: EdgeInsets.zero,
                        onExpansionChanged: (value) {
                          _isStyleCustomerDetails.value = !_isStyleCustomerDetails.value;
                          if (_isStyleCustomerDetails.value) {
                            _animationController.forward();
                          } else {
                            _animationController.reverse();
                          }
                        },
                        title: ReusableText(
                          text: qcAlterationExpandedList[index].title,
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
                          qcAlterationExpandedList[index].child(measurement, speacialInstruction, _reqPassFail)
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        );
      });
    }

    Widget buildButtonRow(bool isLoading) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ReusableButton(
            isBoxDecoration: false,
            hight: 52.h,
            onPressed: () {
              bloc.add(
                QCGetToggleEvent(
                  id: orderInfo.id ?? '',
                  productId: productId,
                  toggle: CutterToggleModel(
                    status: 'InProgress',
                  ),
                ),
              );
            },
            text: 'Accept',
            isLoading: isLoading,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            textColor: AppColor.pinkText,
            fontFamily: AppFont.poppins,
            borderSideColor: AppColor.pinkButtonShadowColor,
            buttonBackgroundColor: AppColor.whiteText,
          ),
        ],
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 10.h),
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
      child: BlocConsumer<QcBloc, QcState>(
        bloc: bloc,
        listener: (context, state) {
          if (state is QCToggledState &&
              state.res.updatedOrder != null &&
              state.res.updatedOrder!.QCStatus != null &&
              state.res.updatedOrder!.QCStatus!.where((e) => e.productId == item.id).firstOrNull?.status ==
                  'InProgress') {
            if (onAccept != null) {
              onAccept!();
            }
            _isAccept.value = true;
            _isAccept.notifyListeners();
          }
          if (state is QCToggledState &&
              state.res.updatedOrder != null &&
              state.res.updatedOrder!.QCStatus != null &&
              state.res.updatedOrder!.QCStatus!.where((e) => e.productId == item.id).firstOrNull?.status ==
                  'Completed') {
            if (onFinish != null) {
              onFinish!();
            }
            _isFinish.value = true;
            _isFinish.notifyListeners();
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Container(
                width: double.maxFinite,
                child: Stack(
                  alignment: AlignmentDirectional.topEnd,
                  children: [
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ReusableTimerWidget(
                            timeHeight: 15.h,
                            startTime: billingData.createdAt ?? DateTime.now(),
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
                                children: [
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  ReusableText(
                                    text: time,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: AppFont.poppins,
                                    color: Color(0xff252836),
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  ReusableText(
                                    text: title.toUpperCase(),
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
                    _isUrgent.value
                        ? Positioned(
                            right: 0,
                            top: 0,
                            child: ReusableSvg(
                              imageName: SvgImages.deliverycar,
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
                  Container(
                    width: (item.name?.length ?? 0) > 10 ? 160.w : 310.w,
                    decoration: BoxDecoration(color: Color(0xffffab07), borderRadius: BorderRadius.circular(10.w)),
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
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
                    height: 20.h,
                  ),
                  Container(
                    width: double.maxFinite,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        item.categories != null &&
                                item.categories!.first.alteration != null &&
                                (item.categories!.first.alteration!.first.alterationFrontImage?.length ?? 0) > 0
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: 'Front',
                                        fontSize: 16.sp,
                                        textAlign: TextAlign.start,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                        maxLines: 1,
                                      ),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      ReusableImage(
                                        imageUrl: item.categories!.first.alteration!.first.alterationFrontImage![0],
                                        boxFit: BoxFit.cover,
                                        height: 97.h,
                                        width: 97.w,
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  if (item.categories!.first.alteration!.first.alterationFrontImage!.length > 1)
                                    Row(
                                      children: [
                                        ReusableImage(
                                          imageUrl: item.categories!.first.alteration!.first.alterationFrontImage![1],
                                          boxFit: BoxFit.cover,
                                          height: 46.h,
                                          width: 47.w,
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        if (item.categories!.first.alteration!.first.alterationFrontImage!.length > 2)
                                          Stack(
                                            children: [
                                              ReusableImage(
                                                imageUrl:
                                                    item.categories!.first.alteration!.first.alterationFrontImage![2],
                                                boxFit: BoxFit.cover,
                                                height: 46.h,
                                                width: 47.w,
                                                borderRadius: BorderRadius.circular(10.r),
                                              ),
                                              if (item.categories!.first.alteration!.first.alterationFrontImage!
                                                      .length >
                                                  3)
                                                Container(
                                                  height: 46.h,
                                                  width: 47.w,
                                                  decoration: BoxDecoration(
                                                    color: Colors.black.withValues(alpha: 0.5),
                                                    borderRadius: BorderRadius.circular(10.r),
                                                  ),
                                                  child: Center(
                                                    child: ReusableText(
                                                      text:
                                                          '+${item.categories!.first.alteration!.first.alterationFrontImage!.length - 3}',
                                                      color: AppColor.white,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16.sp,
                                                    ),
                                                  ),
                                                )
                                            ],
                                          ),
                                      ],
                                    ),
                                ],
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          width: item.categories != null &&
                                  item.categories!.first.alteration != null &&
                                  (item.categories!.first.alteration!.first.alterationBackImage?.length ?? 0) > 0
                              ? 10.w
                              : 0,
                        ),
                        item.categories != null &&
                                item.categories!.first.alteration != null &&
                                (item.categories!.first.alteration!.first.alterationBackImage?.length ?? 0) > 0
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ReusableText(
                                        text: 'Back',
                                        fontSize: 16.sp,
                                        textAlign: TextAlign.start,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w600,
                                        maxLines: 1,
                                      ),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      ReusableImage(
                                        imageUrl: item.categories!.first.alteration!.first.alterationBackImage![0],
                                        boxFit: BoxFit.cover,
                                        height: 97.h,
                                        width: 97.w,
                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  if (item.categories!.first.alteration!.first.alterationBackImage!.length > 1)
                                    Row(
                                      children: [
                                        SizedBox(
                                          height: 27.h,
                                        ),
                                        ReusableImage(
                                          imageUrl: item.categories!.first.alteration!.first.alterationBackImage![1],
                                          boxFit: BoxFit.cover,
                                          height: 46.h,
                                          width: 47.w,
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        if (item.categories!.first.alteration!.first.alterationBackImage!.length > 2)
                                          Stack(
                                            children: [
                                              ReusableImage(
                                                imageUrl:
                                                    item.categories!.first.alteration!.first.alterationBackImage![2],
                                                boxFit: BoxFit.cover,
                                                height: 46.h,
                                                width: 47.w,
                                                borderRadius: BorderRadius.circular(10.r),
                                              ),
                                              if (item.categories!.first.alteration!.first.alterationBackImage!.length >
                                                  3)
                                                Container(
                                                  height: 46.h,
                                                  width: 47.w,
                                                  decoration: BoxDecoration(
                                                    color: Colors.black.withValues(alpha: 0.5),
                                                    borderRadius: BorderRadius.circular(10.r),
                                                  ),
                                                  child: Center(
                                                    child: ReusableText(
                                                      text:
                                                          '+${item.categories!.first.alteration!.first.alterationBackImage!.length - 3}',
                                                      color: AppColor.white,
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 16.sp,
                                                    ),
                                                  ),
                                                )
                                            ],
                                          ),
                                      ],
                                    ),
                                ],
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              !_isAccept.value
                  ? buildButtonRow(state is QcToggleLoadingingState)
                  : !_isFinish.value
                      ? buildTimerUI(state is QcToggleLoadingingState)
                      : buildFinishUI(),
              SizedBox(
                height: 20.h,
              ),
              _isAccept.value && !_isFinish.value
                  ? ReusableButton(
                      isBoxDecoration: false,
                      width: 161.w,
                      hight: 52.h,
                      onPressed: () {
                        bloc.add(QCPassFailEvent(
                          req: _reqPassFail.value,
                          onSucess: () {
                            bloc.add(
                              QCGetToggleEvent(
                                id: orderInfo.id ?? '',
                                productId: productId,
                                toggle: CutterToggleModel(
                                  status: 'Completed',
                                  problem: false,
                                ),
                              ),
                            );
                          },
                        ));
                      },
                      isLoading: state is QcToggleLoadingingState,
                      text: isFailed() ? 'Fail & Finish' : 'Finish',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      textColor: AppColor.whiteText,
                      borderSideColor: AppColor.pinkButtonShadowColor,
                      fontFamily: AppFont.poppins,
                    )
                  : SizedBox.shrink(),
              SizedBox(
                height: 10.h,
              ),
            ],
          );
        },
      ),
    );
  }
}
