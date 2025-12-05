import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_refresh_indicator/liquid_refresh_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/skelton_effect/skelton_effect.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/stitiching/bloc/stitching_bloc.dart';
import 'package:lovoj/stitiching/bloc/stitching_state.dart';
import 'package:lovoj/stitiching/model/stitching_alteration_response_model.dart';
import 'package:lovoj/stitiching/widget/stitching_alteration_card.dart';

class StitchingAlterationAvaialbleTask extends HookWidget {
  StitchingAlterationAvaialbleTask(
      {super.key,
      required this.controller,
      required this.offlineNotAssignedProductData,
      required this.onAccept,
      required this.onRefresh});

  final ScrollController controller;
  final List<List<OfflineNotAssignedProductDatum>> offlineNotAssignedProductData;
  final Function(int itemIndex, int productIndex, int orderInfoIndex, bool isOnline) onAccept;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StitchingBloc, StitchingState>(
      listener: (context, state) {},
      builder: (context, state) {
        return LiquidPullToRefresh(
          onRefresh: onRefresh,
          color: AppColor.pinkButton,
          child: SingleChildScrollView(
            controller: controller,
            physics: RangeMaintainingScrollPhysics(),
            child: state is StitchingLoadingState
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
                      offlineNotAssignedProductData.isNotEmpty
                          ? ListView.separated(
                              itemCount: offlineNotAssignedProductData.where((e) {
                                var _inde = e.indexWhere((_item) => _item.orderInfo != null);
                                return _inde != -1 && e[_inde].orderInfo!.mastertailorStatus != null;
                              }).length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              addRepaintBoundaries: false,
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) => SizedBox(
                                height: 0.h,
                              ),
                              itemBuilder: (context, index) {
                                var _item = offlineNotAssignedProductData[index];
                                var _pI = _item.indexWhere(
                                    (e) => e.altreationProductData != null && e.altreationProductData!.id != null);
                                var _mI = _item.indexWhere((e) =>
                                    e.altreationMeasurementData != null &&
                                    e.altreationMeasurementData!.mesurments != null &&
                                    e.altreationMeasurementData!.mesurments!.isNotEmpty);
                                var _sI = _item.indexWhere((e) =>
                                    e.altreationSpecialInstructionData != null &&
                                    e.altreationSpecialInstructionData!.specialInstructions != null &&
                                    e.altreationSpecialInstructionData!.specialInstructions!.isNotEmpty);
                                var _bI = _item.indexWhere((e) => (e.billingData?.length ?? 0) > 0);
                                var _oI = _item.indexWhere((e) => e.orderInfo != null);
                                var _cU = _item.indexWhere((e) => (e.customerData?.length ?? 0) > 0);
                                return _pI != -1 && _item.isNotEmpty && _item[_pI].altreationProductData != null
                                    ? HookBuilder(builder: (context) {
                                        final bloc = useMemoized(() => sl<StitchingBloc>());
                                        return StitchingAlterationCard(
                                          obj: offlineNotAssignedProductData[index],
                                          item: _item[_pI].altreationProductData ?? AltreationProductData(),
                                          billingData: _bI != -1
                                              ? (_item[_bI].billingData?.firstOrNull ?? BillingData())
                                              : BillingData(),
                                          bloc: bloc,
                                          measurement: _mI != -1
                                              ? (_item[_mI].altreationMeasurementData ?? AltreationMeasurementData())
                                              : AltreationMeasurementData(),
                                          speacialInstruction: _sI != -1
                                              ? (_item[_sI].altreationSpecialInstructionData ??
                                                  AltreationSpecialInstructionData())
                                              : AltreationSpecialInstructionData(),
                                          orderInfo: _oI != -1 ? (_item[_oI].orderInfo ?? OrderInfo()) : OrderInfo(),
                                          productId: _item[_pI].altreationProductData!.id ?? '',
                                          isAvailable: true,
                                          isOnProgress: false,
                                          onAccept: () {
                                            onAccept(index, _pI, _oI, false);
                                          },
                                          customerData: _cU != -1
                                              ? (CustomerDatum.fromJson(_item[_cU].customerData!.first.toJson()))
                                              : CustomerDatum(),
                                        );
                                      })
                                    : SizedBox.shrink();
                              },
                            )
                          : SizedBox.shrink(),
                      offlineNotAssignedProductData.isEmpty
                          ? Center(
                              child: ReusableText(text: "No Task Available yet !"),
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
