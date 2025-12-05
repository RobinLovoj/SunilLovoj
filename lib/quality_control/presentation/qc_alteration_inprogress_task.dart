import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quality_control/bloc/quality_control_state.dart';
import 'package:lovoj/quality_control/bloc/quality_control_bloc.dart';
import 'package:lovoj/quality_control/model/qc_alteration_mode.dart';
import 'package:lovoj/quality_control/model/qc_ongoing_model.dart';
import 'package:lovoj/quality_control/model/quality_control_task_model.dart';
import 'package:lovoj/quality_control/widget/qc_alteration_item_widget.dart';

class QcAlterationInProgressTasks extends HookWidget {
  QcAlterationInProgressTasks({
    required this.controller,
    required this.oflineTasks,
    required this.onProblem,
    required this.onFinish,
    required this.onRefresh,
  });

  final ScrollController controller;
  final List<QCMyOrder> oflineTasks;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onProblem;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onFinish;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QcBloc, QcState>(
      listener: (context, state) {},
      builder: (context, state) {
        return LiquidPullToRefresh(
          color: AppColor.pinkButton,
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            controller: controller,
            physics: RangeMaintainingScrollPhysics(),
            child: state is QcLoadingState
                ? ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return MasterCardSkeltonLoading();
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      height: 20.h,
                    ),
                    itemCount: 5,
                  )
                : Column(
                    children: [
                      oflineTasks.any((e) =>
                              (e.productData?.length ?? 0) > 0 &&
                              e.productData!
                                      .where(
                                          (p) => p.altreationProductData != null && p.altreationProductData!.id != null)
                                      .length >
                                  0)
                          ? ListView.separated(
                              itemCount: oflineTasks.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              addRepaintBoundaries: false,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => SizedBox(
                                height: 0.h,
                              ),
                              itemBuilder: (context, index) {
                                var _item = oflineTasks[index];
                                var _pI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere(
                                        (e) => e.altreationProductData != null && e.altreationProductData!.id != null)
                                    : -1;
                                var _mI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) =>
                                        e.altreationMeasurementData != null &&
                                        ((e.altreationMeasurementData!.mesurments != null &&
                                                e.altreationMeasurementData!.mesurments!.isNotEmpty) ||
                                            e.altreationMeasurementData!.measurmentVoiceRecording != null ||
                                            e.altreationMeasurementData!.measurmentSizePreference != null))
                                    : -1;
                                var _sI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) =>
                                        e.altreationSpecialInstructionData != null &&
                                        e.altreationSpecialInstructionData!.specialInstructions != null &&
                                        e.altreationSpecialInstructionData!.specialInstructions!.isNotEmpty)
                                    : -1;
                                var _bI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) => (e.billingData?.length ?? 0) > 0)
                                    : -1;
                                var _oI = _item.productData != null && _item.productData!.isNotEmpty
                                    ? _item.productData!.indexWhere((e) => e.orderInfo != null)
                                    : -1;
                                // var _cuI = _item.productData != null && _item.productData!.isNotEmpty
                                //     ? _item.productData!
                                //         .indexWhere((e) => e.customerData != null && e.customerData!.isNotEmpty)
                                //     : -1;

                                return _pI != -1 &&
                                        _item.productData != null &&
                                        _item.productData!.isNotEmpty &&
                                        _item.productData![_pI].altreationProductData != null &&
                                        _item.productData![_pI].altreationProductData!.id != null
                                    ? HookBuilder(builder: (context) {
                                        final bloc = useMemoized(() => sl<QcBloc>());
                                        return Container(
                                          width: double.maxFinite,
                                          child: QualityControlIAlterationitemWidget(
                                            index: index,
                                            obj: oflineTasks[index]
                                                .productData!
                                                .map((e) => OfflineNotAssignedProductDatum(
                                                      altreationProductData: AltreationProductData.fromJson(
                                                          e.altreationProductData?.toJson() ?? {}),
                                                      billingData: e.billingData
                                                              ?.map((b) => BillingData.fromJson(b.toJson()))
                                                              .toList() ??
                                                          [],
                                                      // customerData: e.customerData
                                                      //         ?.map((c) => CustomerDatum.fromJson(c.toJson()))
                                                      //         .toList() ??
                                                      //     [],
                                                      altreationMeasurementData: AltreationMeasurementData.fromJson(
                                                          e.altreationMeasurementData?.toJson() ?? {}),
                                                      altreationSpecialInstructionData:
                                                          AltreationSpecialInstructionData.fromJson(
                                                              e.altreationSpecialInstructionData?.toJson() ?? {}),
                                                      orderInfo: OrderInfo.fromJson(e.orderInfo?.toJson() ?? {}),
                                                    ))
                                                .toList(),
                                            // customerData: _cuI != -1
                                            //     ? CustomerDatum.fromJson(
                                            //         _item.productData![_cuI].customerData!.first.toJson())
                                            //     : null,
                                            item: _pI != -1 && _item.productData![_pI].altreationProductData != null
                                                ? AltreationProductData.fromJson(
                                                    _item.productData![_pI].altreationProductData!.toJson())
                                                : AltreationProductData(),
                                            billingData: QBillingData.fromJson(_bI != -1
                                                ? _item.productData![_bI].billingData!.firstOrNull?.toJson() ?? {}
                                                : {}),
                                            bloc: bloc,
                                            measurement:
                                                _mI != -1 && _item.productData![_mI].altreationMeasurementData != null
                                                    ? AltreationMeasurementData.fromJson(
                                                        _item.productData![_mI].altreationMeasurementData!.toJson())
                                                    : AltreationMeasurementData(),
                                            speacialInstruction: _sI != -1 &&
                                                    _item.productData![_sI].altreationSpecialInstructionData != null
                                                ? AltreationSpecialInstructionData.fromJson(
                                                    _item.productData![_sI].altreationSpecialInstructionData!.toJson())
                                                : AltreationSpecialInstructionData(),
                                            orderInfo: _oI != -1
                                                ? QOrderInfo.fromJson(_item.productData![_oI].orderInfo!.toJson())
                                                : QOrderInfo(),
                                            productId: _item.productData![_pI].altreationProductData?.id ?? '',
                                            isAvailable: false,
                                            isOnProgress: true,
                                            onFinish: () {
                                              onFinish(index, _pI, _oI, false);
                                            },
                                            onProblem: () {
                                              onProblem(index, _pI, _oI, false);
                                            },
                                          ),
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      oflineTasks.isEmpty ||
                              !oflineTasks.every((e) =>
                                  (e.productData?.length ?? 0) > 0 &&
                                  e.productData!
                                          .where((p) =>
                                              p.altreationProductData != null && p.altreationProductData!.id != null)
                                          .length >
                                      0)
                          ? Center(
                              child: ReusableText(
                                text: "You haven't Accepted any Task Yet!",
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        height: 40.h,
                      ),
                      state is QcLoadingMoreState
                          ? Center(
                              child: ReusableCircularProgress.loadMoreIndicator(),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
          ),
        );
      },
    );
  }
}
